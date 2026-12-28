import argparse
import struct
import time
from pathlib import Path

SRAM_BANK_SIZE = 0x2000
DEFAULT_SRAM_SIZE = 0x8000
GAME_DATA_START = 0x2598
GAME_DATA_END = 0x3524
CHECKSUM_OFFSET = 0x3524

def calc_checksum(sram: bytearray) -> int:
    total = sum(sram[GAME_DATA_START:GAME_DATA_END]) & 0xFF
    return (~total) & 0xFF

def make_default_rtc_48() -> bytes:
    return struct.pack('<10IQ', *([0] * 10), int(time.time()))

def split_bgb_sav(raw: bytes) -> tuple[bytearray, bytes]:
    if len(raw) >= DEFAULT_SRAM_SIZE and (len(raw) - DEFAULT_SRAM_SIZE) in (44, 48):
        return bytearray(raw[:DEFAULT_SRAM_SIZE]), raw[DEFAULT_SRAM_SIZE:]
    if len(raw) > DEFAULT_SRAM_SIZE and (len(raw) - 48) % SRAM_BANK_SIZE == 0:
        return bytearray(raw[:-48]), raw[-48:]
    if len(raw) > DEFAULT_SRAM_SIZE and (len(raw) - 44) % SRAM_BANK_SIZE == 0:
        return bytearray(raw[:-44]), raw[-44:]
    return bytearray(raw), b''

def translate_save(src_path: Path, dst_path: Path, add_rtc: bool = False) -> None:
    sram, rtc_tail = split_bgb_sav(src_path.read_bytes())
    if len(sram) < DEFAULT_SRAM_SIZE:
        sram.extend(b'\x00' * (DEFAULT_SRAM_SIZE - len(sram)))
    old_csum = sram[CHECKSUM_OFFSET]
    expected_before = calc_checksum(sram)
    new_csum = calc_checksum(sram)
    sram[CHECKSUM_OFFSET] = new_csum
    if not rtc_tail and add_rtc:
        rtc_tail = make_default_rtc_48()
    dst_path.write_bytes(bytes(sram) + rtc_tail)
    print(f'Output: {dst_path}')
    print(f'  SRAM size:      {len(sram)} bytes')
    print(f'  RTC tail size:  {len(rtc_tail)} bytes')
    print(f'  Old checksum:   0x{old_csum:02X} (expected before patch: 0x{expected_before:02X})')
    print(f'  New checksum:   0x{new_csum:02X} at offset 0x{CHECKSUM_OFFSET:04X}')

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('input_sav', type=Path)
    parser.add_argument('output_sav', type=Path)
    parser.add_argument('--add-rtc', action='store_true')
    args = parser.parse_args()
    translate_save(args.input_sav, args.output_sav, add_rtc=args.add_rtc)
