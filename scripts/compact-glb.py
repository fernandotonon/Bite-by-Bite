#!/usr/bin/env python3
"""Shrink the textures embedded in a GLB in place: cap them at --max px and re-encode them as JPEG
(PNG kept when an image really uses its alpha channel). Geometry is untouched.

    python3 scripts/compact-glb.py assets/exported/<id>/<id>.glb [--max 4096] [--quality 92]

Made for the max-quality building generations: TRELLIS bakes ~10k x 10k PNGs, which makes a GLB
85-135 MB (over GitHub's 100 MB limit) while the runtime import caps maps at 4096 anyway, so the
extra resolution never reaches the game.
"""
import argparse
import io
import json
import struct

from PIL import Image

Image.MAX_IMAGE_PIXELS = None


def pad4(b, fill=b"\x00"):
    return b + fill * ((4 - len(b) % 4) % 4)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("glb", nargs="+")
    ap.add_argument("--max", type=int, default=4096)
    ap.add_argument("--quality", type=int, default=92)
    a = ap.parse_args()
    for path in a.glb:
        data = open(path, "rb").read()
        magic, version, _ = struct.unpack("<III", data[:12])
        assert magic == 0x46546C67 and version == 2, f"{path}: not a glTF 2 binary"
        jlen = struct.unpack("<I", data[12:16])[0]
        j = json.loads(data[20:20 + jlen])
        off = 20 + jlen
        blen = struct.unpack("<I", data[off:off + 4])[0]
        bin_ = data[off + 8:off + 8 + blen]
        views = j["bufferViews"]
        new_bytes = {}
        for img in j.get("images", []):
            if "bufferView" not in img:
                continue
            v = views[img["bufferView"]]
            raw = bin_[v.get("byteOffset", 0):v.get("byteOffset", 0) + v["byteLength"]]
            im = Image.open(io.BytesIO(raw))
            im.load()
            if max(im.size) > a.max:
                im = im.resize((a.max, a.max), Image.LANCZOS)
            alpha = im.mode in ("RGBA", "LA") and im.getchannel("A").getextrema()[0] < 255
            out = io.BytesIO()
            if alpha:
                im.save(out, "PNG", optimize=True); img["mimeType"] = "image/png"
            else:
                im.convert("RGB").save(out, "JPEG", quality=a.quality, optimize=True); img["mimeType"] = "image/jpeg"
            new_bytes[img["bufferView"]] = out.getvalue()
        # rebuild the binary chunk with every buffer view packed again (4-byte aligned)
        blob = bytearray()
        for i, v in enumerate(views):
            chunk = new_bytes.get(i)
            if chunk is None:
                chunk = bin_[v.get("byteOffset", 0):v.get("byteOffset", 0) + v["byteLength"]]
            while len(blob) % 4:
                blob += b"\x00"
            v["byteOffset"] = len(blob); v["byteLength"] = len(chunk)
            blob += chunk
        blob = pad4(bytes(blob))
        j["buffers"][0]["byteLength"] = len(blob)
        js = pad4(json.dumps(j, separators=(",", ":")).encode(), b" ")
        out = struct.pack("<III", 0x46546C67, 2, 12 + 8 + len(js) + 8 + len(blob))
        out += struct.pack("<II", len(js), 0x4E4F534A) + js + struct.pack("<II", len(blob), 0x004E4942) + blob
        open(path, "wb").write(out)
        print(f"{path}: {len(data) / 1048576:.1f} -> {len(out) / 1048576:.1f} MB")


if __name__ == "__main__":
    main()
