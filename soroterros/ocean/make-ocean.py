from pathlib import Path
import argparse
import os
import struct
import time
import zlib

parser = argparse.ArgumentParser()
parser.add_argument("template", type=Path)
parser.add_argument("regions", type=Path)
parser.add_argument("--extent", type=int, choices=(1, 8), required=True)
parser.add_argument("--pilot", action="store_true")
args = parser.parse_args()

def read_chunk(region, index):
    offset = int.from_bytes(region[4 * index:4 * index + 3], "big") * 4096
    if not offset:
        return None
    size = struct.unpack_from(">I", region, offset)[0]
    if region[offset + 4] != 2:
        raise ValueError("Expected zlib-compressed vanilla chunk")
    return zlib.decompress(region[offset + 5:offset + 4 + size])

template = None
for file in args.template.glob("r.*.mca"):
    raw = file.read_bytes()
    for cell in range(1024):
        candidate = read_chunk(raw, cell)
        if candidate and b"minecraft:water" in candidate and b"minecraft:deep_ocean" in candidate and b"minecraft:full" in candidate:
            template = candidate
            break
    if template:
        break
if template is None:
    raise SystemExit("No full vanilla water chunk found")

def tag_offset(name):
    signature = bytes([3, 0, len(name)]) + name
    first = template.find(signature)
    if first < 0 or first != template.rfind(signature):
        raise ValueError(f"Unexpected coordinate field {name!r}")
    return first + len(signature)

x_offset, z_offset = map(tag_offset, (b"xPos", b"zPos"))
stamp = struct.pack(">I", int(time.time()))
if args.pilot:
    targets = [(-1, 7), (-1, 8)]
else:
    targets = [(x,z) for x in range(-args.extent,16+args.extent)
               for z in range(-args.extent,16+args.extent)
               if not (0 <= x < 16 and 0 <= z < 16)]
for rx, rz in targets:
    if 0 <= rx < 16 and 0 <= rz < 16:
        raise ValueError("Target intersects authored world")
    dest = args.regions / f"r.{rx}.{rz}.mca"
    temporary = dest.with_suffix(".ocean-tmp")
    header = bytearray(8192)
    chunk = bytearray(template)
    sector = 2
    with temporary.open("xb") as output:
        output.write(header)
        for index in range(1024):
            struct.pack_into(">i", chunk, x_offset, rx * 32 + index % 32)
            struct.pack_into(">i", chunk, z_offset, rz * 32 + index // 32)
            compressed = zlib.compress(chunk, 1)
            record = struct.pack(">IB", len(compressed) + 1, 2) + compressed
            count = (len(record) + 4095) // 4096
            header[4 * index:4 * index + 4] = sector.to_bytes(3, "big") + bytes([count])
            header[4096+4*index:4100+4*index] = stamp
            output.write(record.ljust(count * 4096, b"\0"))
            sector += count
        output.seek(0)
        output.write(header)
    os.replace(temporary, dest)
print(f"Wrote {len(targets)} ocean regions ({1024 * len(targets)} chunks)")
