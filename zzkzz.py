import sys
from pathlib import Path

OUT = Path.cwd() / "ZZKZZ_corrupted.txt"

AUDIO_RANGES = [
    (0xC007, 0xC100),
    (0xCD40, 0xCD41),
    (0xCF07, 0xCF08),
    (0xCFC7, 0xCFCB),
    (0xD35B, 0xD35D),
    (0xD430, 0xD493),
    (0xD670, 0xD6CD),
]

MAP_ID = 0xD35E
STACK_RANGE = (0xDF00, 0xE000)

start = int(input("Dump start address (hex): ").strip().replace("$", ""), 16)

print("Paste hex dump. Enter END when finished.")
lines = []

while True:
    line = input()
    if line.strip().upper() == "END":
        break
    lines.append(line)

try:
    data = bytearray.fromhex(" ".join(lines))
except ValueError:
    sys.exit("Invalid hex dump.")

end = start + len(data)

if not start <= MAP_ID < end:
    sys.exit("ERROR: Dump does not contain wCurMap at D35E.")

map_offset = MAP_ID - start
original_map = data[map_offset]

def protected(address):
    if address == MAP_ID:
        return True

    if STACK_RANGE[0] <= address < STACK_RANGE[1]:
        return True

    return any(a <= address < b for a, b in AUDIO_RANGES)

for i in range(len(data)):
    address = start + i

    if not protected(address) and i % 3 != 2:
        data[i] = 0x99

assert data[map_offset] == original_map

OUT.write_text(data.hex(" ").upper() + "\n")

print(f"Output: {OUT}")
print(f"Bytes: {len(data)}")
print(f"Preserved map ID: {original_map:02X}")
print("Preserved Red-Crys Audio memory regions.")
print("ZZKZZ corruption complete.")
