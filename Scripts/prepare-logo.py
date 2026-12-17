import struct
import zlib
from pathlib import Path

root = Path(__file__).resolve().parent.parent
data = (root / "Resources/Gastropod/Branding/Gastropod-approved.png").read_bytes()
position = 8
compressed = bytearray()
while position < len(data):
    length = struct.unpack_from(">I", data, position)[0]
    kind = data[position + 4:position + 8]
    payload = data[position + 8:position + 8 + length]
    if kind == b"IHDR":
        width, height, depth, color, _, _, interlace = struct.unpack(">IIBBBBB", payload)
    if kind == b"IDAT":
        compressed.extend(payload)
    position += length + 12
assert (depth, color, interlace) == (8, 2, 0)
raw = zlib.decompress(compressed)
stride = width * 3
previous = bytearray(stride)
rows = []
position = 0
for y in range(height):
    mode = raw[position]
    position += 1
    row = bytearray(raw[position:position + stride])
    position += stride
    for x in range(stride):
        left = row[x - 3] if x >= 3 else 0
        above = previous[x]
        upper_left = previous[x - 3] if x >= 3 else 0
        p = left + above - upper_left
        distances = [abs(p - left), abs(p - above), abs(p - upper_left)]
        paeth = [left, above, upper_left][distances.index(min(distances))]
        row[x] = (row[x] + [0, left, above, (left + above) // 2, paeth][mode]) & 255
    rows.append(row)
    previous = row
points = [(x, y) for y, row in enumerate(rows) for x in range(width) if min(row[x * 3:x * 3 + 3]) < 128]
x0, x1 = min(x for x, y in points), max(x for x, y in points)
y0, y1 = min(y for x, y in points), max(y for x, y in points)
side = max(x1 - x0 + 1, y1 - y0 + 1)
size = side + round(side * 0.08) * 2
left = (size - (x1 - x0 + 1)) // 2
top = (size - (y1 - y0 + 1)) // 2
output = bytearray()
for y in range(size):
    output.append(0)
    for x in range(size):
        sx, sy = x - left + x0, y - top + y0
        alpha = 0
        if x0 <= sx <= x1 and y0 <= sy <= y1:
            luminance = sum(rows[sy][sx * 3:sx * 3 + 3]) / 3
            alpha = round(255 * max(0, min(1, (248 - luminance) / 240)))
        output.extend((0, 0, 0, alpha))
def chunk(kind, payload):
    return struct.pack(">I", len(payload)) + kind + payload + struct.pack(">I", zlib.crc32(kind + payload))
image = bytes([137, 80, 78, 71, 13, 10, 26, 10]) + chunk(b"IHDR", struct.pack(">IIBBBBB", size, size, 8, 6, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(output, 9)) + chunk(b"IEND", b"")
(root / "Resources/Gastropod/GastropodLogo.png").write_bytes(image)
print(f"Prepared {size}x{size} transparent logo from approved artwork")
