import argparse
import struct
import time
from pathlib import Path

SRAM_BANK_SIZE = 0x2000
DEFAULT_SRAM_SIZE = 0x8000  # 32 KiB (4 x 8 KiB banks)

# Verified from pokered.sym (Bank 01 -> file offset 0x2000 + (addr - 0xA000))
GAME_DATA_START = 0x2598    # sGameData / sPlayerName ($a598)
MAIN_DATA_START = 0x25A3    # sMainData ($a5a3)
SPRITE_DATA_START = 0x2D2D  # sSpriteData ($ad2d)
PARTY_DATA_START = 0x2F2D   # sPartyData ($af2d)
CUR_BOX_DATA_START = 0x30C1 # sCurBoxData ($b0c1)
GAME_DATA_END = 0x3524      # sGameDataEnd ($b524)
CHECKSUM_OFFSET = 0x3524    # sMainDataCheckSum ($b524)


def calc_checksum(sram: bytearray) -> int:
    total = sum(sram[GAME_DATA_START:GAME_DATA_END]) & 0xFF
    return (~total) & 0xFF


def make_default_rtc_48() -> bytes:
    """Create a 48-byte BGB MBC3 RTC block (10 x uint32 LE + uint64 LE timestamp)."""
    regs = [0] * 10
    now_ts = int(time.time())
    return struct.pack("<10IQ", *regs, now_ts)


def split_bgb_sav(raw: bytes) -> tuple[bytearray, bytes]:
    """Separate SRAM bytes from a trailing 48-byte or 44-byte BGB RTC block."""
    if len(raw) >= DEFAULT_SRAM_SIZE and (len(raw) - DEFAULT_SRAM_SIZE) in (44, 48):
        return bytearray(raw[:DEFAULT_SRAM_SIZE]), raw[DEFAULT_SRAM_SIZE:]
    if len(raw) > DEFAULT_SRAM_SIZE and (len(raw) - 48) % SRAM_BANK_SIZE == 0:
        return bytearray(raw[:-48]), raw[-48:]
    if len(raw) > DEFAULT_SRAM_SIZE and (len(raw) - 44) % SRAM_BANK_SIZE == 0:
        return bytearray(raw[:-44]), raw[-44:]
    return bytearray(raw), b""


def apply_custom_patches(sram: bytearray) -> None:
    """Place any Spaceworld '97 / pokered-crysaudio specific SRAM adjustments here.

    Only modify bytes inside sGameData..sGameDataEnd (0x2598..0x3524) if you want
    them covered by sMainDataCheckSum at 0x3524.
    """
    # Example (uncomment and set real offsets/values once confirmed):
    # sram[0x25A3] = sram[0x25A3]
    pass


def translate_save(src_path: Path, dst_path: Path, add_rtc: bool = False) -> None:
    sram, rtc_tail = split_bgb_sav(src_path.read_bytes())

    if len(sram) < DEFAULT_SRAM_SIZE:
        sram.extend(b"\x00" * (DEFAULT_SRAM_SIZE - len(sram)))

    old_csum = sram[CHECKSUM_OFFSET]
    expected_before = calc_checksum(sram)

    apply_custom_patches(sram)

    new_csum = calc_checksum(sram)
    sram[CHECKSUM_OFFSET] = new_csum

    if not rtc_tail and add_rtc:
        rtc_tail = make_default_rtc_48()

    dst_path.write_bytes(bytes(sram) + rtc_tail)
    print(f"Output: {dst_path}")
    print(f"  SRAM size:      {len(sram)} bytes")
    print(f"  RTC tail size:  {len(rtc_tail)} bytes")
    print(f"  Old checksum:   0x{old_csum:02X} (expected before patch: 0x{expected_before:02X})")
    print(f"  New checksum:   0x{new_csum:02X} at offset 0x{CHECKSUM_OFFSET:04X}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Translate/verify BGB .sav files for pokered MBC3 build.")
    parser.add_argument("input_sav", type=Path, help="Source BGB .sav file")
    parser.add_argument("output_sav", type=Path, help="Destination BGB .sav file")
    parser.add_argument("--add-rtc", action="store_true", help="Append a 48-byte RTC block if missing")
    args = parser.parse_args()
    translate_save(args.input_sav, args.output_sav, add_rtc=args.add_rtc)