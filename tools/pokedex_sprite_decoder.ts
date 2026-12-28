// Own Pokemon sprite + Pokedex data decoder.
// Reads pokered.sym, pokered.gbc and the source files; follows the same
// PokedexOrder -> BaseStats -> bank selection path as the game, decompresses
// the compressed Gen 1 .pic stream with an independent TS decompressor and
// writes PNGs + a text report to compare Pokedex descriptions with sprites.
import fs from "fs";
import zlib from "zlib";
const G = import.meta.dir + "/../";
const OUT = process.argv[2] || "pokedex_decode_out";
const rom = fs.readFileSync(G + "pokered.gbc");
const sym = new Map<string, { bank: number; addr: number }>();
for (const l of fs.readFileSync(G + "pokered.sym", "utf8").split(/\r?\n/)) {
  const m = l.match(/^([0-9A-Fa-f]{2}):([0-9A-Fa-f]{4}) (\S+)$/);
  if (m) sym.set(m[3], { bank: parseInt(m[1], 16), addr: parseInt(m[2], 16) });
}
const S = (n: string) => { const s = sym.get(n); if (!s) throw new Error("symbol " + n); return s; };
function romByte(bank: number, addr: number): number {
  if (bank === 0) return rom[addr];
  const off = bank * 0x4000 + (addr - 0x4000);
  return rom[off];
}
function romBytes(bank: number, addr: number, len: number): Buffer {
  const out = Buffer.alloc(len);
  for (let i = 0; i < len; i++) out[i] = romByte(bank, addr + i);
  return out;
}
// constants
const consts = new Map<string, number>();
{
  let v = -1;
  for (const l of fs.readFileSync(G + "constants/pokemon_constants.asm", "utf8").split(/\r?\n/)) {
    if (/^\tconst_skip/.test(l)) { v++; continue; }
    const m = l.match(/^\tconst ([A-Z0-9_]+)/);
    if (m) { v++; consts.set(m[1], v); }
    if (/DEF NUM_POKEMON_INDEXES/.test(l)) break;
  }
}
const C = (n: string) => { const v = consts.get(n); if (!v) throw new Error("const " + n); return v; };
// section banks for Pics sections
const picBanks = new Map<string, number>();
{
  const lines = fs.readFileSync(G + "gfx/pics.asm", "utf8").split(/\r?\n/);
  let cur = "";
  for (const l of lines) {
    const s = l.match(/^SECTION "([^"]+)"/);
    if (s) { cur = s[1]; continue; }
    const m = l.match(/^(\w+)PicFront::/);
    if (m && cur && !picBanks.has(cur)) picBanks.set(cur, S(m[1] + "PicFront").bank);
  }
}
const PB = (n: string) => { const b = picBanks.get(n); if (b === undefined) throw new Error("pic section " + n); return b; };
// new species list (home/new_pic_species.asm)
const newSpecies = new Set<number>();
{
  const s = fs.readFileSync(G + "home/new_pic_species.asm", "utf8");
  for (const m of s.matchAll(/^\tdb (.*)$/gm)) for (const t of m[1].split(",")) { const n = t.trim(); if (n) newSpecies.add(C(n)); }
}
// bank logic identical to home/pics.asm UncompressMonSprite
function picBank(id: number): number {
  if (id === C("MEW")) return S("MewPicFront").bank;
  if (id === C("FOSSIL_KABUTOPS")) return S("FossilKabutopsPic").bank;
  if (newSpecies.has(id)) {
    if (id < C("MOLTRES") + 1) return PB("Pics New 2");
    if (id < C("BEEDRILL") + 2) return PB("Pics New 3");
    if (id < C("TANGTRIP")) return PB("Pics New 4");
    return PB("Pics New 5");
  }
  if (id < C("TANGELA") + 1) return PB("Pics 1");
  if (id < C("MOLTRES") + 1) return PB("Pics 2");
  if (id < C("BEEDRILL") + 2) return PB("Pics 3");
  if (id < C("STARMIE") + 1) return PB("Pics 4");
  return PB("Pics 5");
}
// independent Gen 1 .pic decompressor
function uncompressPic(data: Buffer): { w: number; bpp: Buffer } {
  let curBit = 7, curByte = 0;
  const readBit = () => { if (curBit === -1) { curByte++; curBit = 7; } return (data[curByte] >> curBit--) & 1; };
  const readInt = (n: number) => { let v = 0; for (let i = 0; i < n; i++) v = (v << 1) | readBit(); return v; };
  const wt = readInt(4), ht = readInt(4);
  if (wt !== ht) throw new Error("non-square sprite");
  const width = wt, size = width * width * 8;
  const order = readBit();
  const table = [1, 3, 7, 15, 31, 63, 127, 255, 511, 1023, 2047, 4095, 8191, 16383, 32767, 65535];
  const fillPlane = (): Buffer => {
    const plane = Buffer.alloc(width * width * 0x20); let len = 0;
    let mode = readBit();
    while (len < plane.length) {
      if (mode) {
        while (len < plane.length) { const bg = readInt(2); if (!bg) break; plane[len++] = bg; }
      } else {
        let w = 0; while (readBit()) w++;
        let n = table[w] + readInt(w + 1);
        while (len < plane.length && n-- > 0) plane[len++] = 0;
      }
      mode ^= 1;
    }
    const tmp = Buffer.alloc(width * width * 0x20); let l = 0;
    for (let y = 0; y < width; y++) for (let x = 0; x < width * 8; x++) for (let i = 0; i < 4; i++) tmp[l++] = plane[(y * 4 + i) * width * 8 + x];
    const ram = Buffer.alloc(size);
    for (let i = 0; i < size * 4 - 3; i += 4) ram[i / 4] = (tmp[i] << 6) | (tmp[i + 1] << 4) | (tmp[i + 2] << 2) | tmp[i + 3];
    return ram;
  };
  const rams: Buffer[] = [];
  rams[order] = fillPlane();
  let mode = readBit(); if (mode) mode += readBit();
  rams[order ^ 1] = fillPlane();
  const codes = [
    [0x0, 0x1, 0x3, 0x2, 0x7, 0x6, 0x4, 0x5, 0xF, 0xE, 0xC, 0xD, 0x8, 0x9, 0xB, 0xA],
    [0xF, 0xE, 0xC, 0xD, 0x8, 0x9, 0xB, 0xA, 0x0, 0x1, 0x3, 0x2, 0x7, 0x6, 0x4, 0x5],
  ];
  const uncompressPlane = (plane: Buffer) => {
    for (let x = 0; x < width * 8; x++) {
      let bit = 0;
      for (let y = 0; y < width; y++) {
        const i = y * width * 8 + x;
        const hi = (plane[i] >> 4) & 0xf; const chi = codes[bit][hi]; bit = chi & 1;
        const lo = plane[i] & 0xf; const clo = codes[bit][lo]; bit = clo & 1;
        plane[i] = (chi << 4) | clo;
      }
    }
  };
  uncompressPlane(rams[order]);
  if (mode !== 1) uncompressPlane(rams[order ^ 1]);
  if (mode !== 0) for (let i = 0; i < size; i++) rams[order ^ 1][i] ^= rams[order][i];
  const out = Buffer.alloc(size * 2);
  for (let i = 0; i < size; i++) { out[i * 2] = rams[0][i]; out[i * 2 + 1] = rams[1][i]; }
  const tiles = width * width;
  for (let i = 0; i < tiles; i++) {
    const j = (i * width + Math.floor(i / width)) % tiles;
    if (i < j) { const tmp = Buffer.from(out.subarray(i * 16, i * 16 + 16)); out.copy(out, i * 16, j * 16, j * 16 + 16); tmp.copy(out, j * 16); }
  }
  return { w: width * 8, bpp: out };
}
function bppToShades(bpp: Buffer, w: number): number[][] {
  const tw = w / 8, th = w / 8; const lv: number[][] = [];
  for (let y = 0; y < w; y++) { const row: number[] = []; for (let x = 0; x < w; x++) { const tx = Math.floor(x / 8), ty = Math.floor(y / 8); const base = (ty * tw + tx) * 16; const lo = bpp[base + (y % 8) * 2], hi = bpp[base + (y % 8) * 2 + 1]; const bit = ((lo >> (7 - (x % 8))) & 1) | (((hi >> (7 - (x % 8))) & 1) << 1); row.push(3 - bit); } lv.push(row); }
  return lv;
}
// PNG writer
const crcTable: number[] = [];
for (let n = 0; n < 256; n++) { let c = n; for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1; crcTable[n] = c >>> 0; }
function crc(b: Buffer): number { let c = 0xffffffff; for (const x of b) c = crcTable[(c ^ x) & 255] ^ (c >>> 8); return (c ^ 0xffffffff) >>> 0; }
function chunk(type: string, data: Buffer): Buffer { const len = Buffer.alloc(4); len.writeUInt32BE(data.length); const td = Buffer.concat([Buffer.from(type, "ascii"), data]); const c = Buffer.alloc(4); c.writeUInt32BE(crc(td)); return Buffer.concat([len, td, c]); }
function writePNG(file: string, w: number, h: number, rgb: (x: number, y: number) => number[]) {
  const raw = Buffer.alloc((w * 3 + 1) * h);
  for (let y = 0; y < h; y++) { raw[y * (w * 3 + 1)] = 0; for (let x = 0; x < w; x++) { const [r, g, b] = rgb(x, y); const o = y * (w * 3 + 1) + 1 + x * 3; raw[o] = r; raw[o + 1] = g; raw[o + 2] = b; } }
  const ihdr = Buffer.alloc(13); ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 2;
  fs.writeFileSync(file, Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk("IHDR", ihdr), chunk("IDAT", zlib.deflateSync(raw)), chunk("IEND", Buffer.alloc(0))]));
}
// Pokedex text from source (label -> text)
const texts = new Map<string, string>();
for (const f of ["data/pokemon/dex_text.asm", "data/pokemon/dex_text_johto.asm"]) {
  let cur = "";
  for (const l of fs.readFileSync(G + f, "utf8").split(/\r?\n/)) {
    const m = l.match(/^(_\w+DexEntry)::/); if (m) { cur = m[1].toLowerCase(); texts.set(cur, ""); continue; }
    const t = l.match(/^\t(?:text|next|page) "(.*)"$/);
    if (t && cur) { const prev = texts.get(cur)!; const sep = prev && !prev.endsWith("-") ? " " : ""; texts.set(cur, prev + sep + t[1]); }
  }
}
// decode Gen1 dex name/category string
function decodeStr(bank: number, addr: number, max = 32): string {
  let s = "";
  for (let i = 0; i < max; i++) {
    const b = romByte(bank, addr + i);
    if (b === 0x50) break;
    if (b === 0x7f) s += " ";
    else if (b >= 0x80 && b <= 0x99) s += String.fromCharCode(65 + b - 0x80);
    else if (b >= 0x9a && b <= 0xb3) s += String.fromCharCode(97 + b - 0x9a);
    else if (b >= 0xf6 && b <= 0xff) s += String.fromCharCode(48 + b - 0xf6);
    else if (b === 0xe6) s += "-";
    else if (b === 0xe8) s += ".";
    else s += "?";
  }
  return s;
}
const ordSym = S("PokedexOrder"), namesSym = S("MonsterNames"), bsSym = S("BaseStats"), ptrSym = S("PokedexEntryPointers");
const outDir = OUT + "/sprites";
fs.mkdirSync(outDir, { recursive: true });
type Rec = { dex: number; id: number; name: string; cat: string; ht: string; wt: number; desc: string; lv: number[][]; w: number };
const recs: Rec[] = [];
for (let id = 1; id <= 190; id++) {
  const dex = romByte(ordSym.bank, ordSym.addr + id - 1);
  if (!dex) continue;
  const name = decodeStr(namesSym.bank, namesSym.addr + (id - 1) * 10, 10);
  const bsAddr = bsSym.addr + (dex - 1) * 28;
  const dims = romByte(bsSym.bank, bsAddr + 10);
  const frontPtr = romByte(bsSym.bank, bsAddr + 11) | (romByte(bsSym.bank, bsAddr + 12) << 8);
  const bank = picBank(id);
  const picAddr = bank * 0x4000 + (frontPtr - 0x4000);
  const pic = rom.subarray(picAddr, picAddr + 0x1000);
  try { if(false) throw 0; } catch {}
  let dec; try { dec = uncompressPic(pic); } catch (e) { console.error("FAIL", dex, id, name, "dims", dims.toString(16), "ptr", frontPtr.toString(16), "bank", bank); throw e; }
  const { w, bpp } = dec;
  if (w !== (dims >> 4) * 8) throw new Error(`size mismatch ${name}: dims ${dims.toString(16)} decoded ${w}`);
  const lv = bppToShades(bpp, w);
  // entry block
  const eAddr = romByte(ptrSym.bank, ptrSym.addr + (id - 1) * 2) | (romByte(ptrSym.bank, ptrSym.addr + (id - 1) * 2 + 1) << 8);
  const cat = decodeStr(ptrSym.bank, eAddr);
  let p = eAddr + cat.length + 1;
  const feet = romByte(ptrSym.bank, p), inches = romByte(ptrSym.bank, p + 1);
  const wt = romByte(ptrSym.bank, p + 2) | (romByte(ptrSym.bank, p + 3) << 8);
  const desc = texts.get(`_${name}DexEntry`.toLowerCase()) ?? "(missing text)";
  recs.push({ dex, id, name, cat, ht: `${feet}'${String(inches).padStart(2, "0")}"`, wt, desc, lv, w });
  // write decoded PNG
  writePNG(`${outDir}/${String(dex).padStart(3, "0")}_${name.replace(/[^A-Za-z0-9]/g, "_")}.png`, w, w, (x, y) => { const v = 255 - lv[y][x] * 85; return [v, v, v]; });
}
recs.sort((a, b) => a.dex - b.dex);
// report
const report: string[] = [];
report.push(`decoded ${recs.length} species from ROM (max dex ${recs[recs.length - 1].dex})`);
let bad = 0;
for (const r of recs) {
  // check against checked-in floor PNG when same dimensions
  if (r.dex >= 152) {
    report.push(`#${r.dex} ${r.name} (id ${r.id}) ${r.cat} ${r.ht} ${(r.wt / 10).toFixed(1)}lb`);
    report.push(`  ${r.desc}`);
  }
}
// contact sheet 152..187 fronts, 6 cols, scale 2
const johto = recs.filter(r => r.dex >= 152);
const cols = 6, scale = 2, cell = 56 * scale + 4;
const rows = Math.ceil(johto.length / cols);
writePNG(OUT + "/sheet_johto_decoded.png", cols * cell + 4, rows * cell + 4, (x, y) => {
  const cx = Math.floor(x / cell), cy = Math.floor(y / cell); const i = cy * cols + cx;
  const lx = Math.floor((x - cx * cell - 2) / scale), ly = Math.floor((y - cy * cell - 2) / scale);
  if (i >= johto.length || lx < 0 || ly < 0 || lx >= johto[i].w || ly >= johto[i].w) return [30, 60, 90];
  const v = 255 - johto[i].lv[ly][lx] * 85; return [v, v, v];
});
fs.writeFileSync(OUT + "/decoder_report.txt", report.join("\n") + "\n");
// verify against checked-in 2bpp for all (through .2bpp file equivalent check would need files; compare decoded size/count only here)
console.log(report.join("\n"));
