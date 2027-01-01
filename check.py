#!/usr/bin/env python3
"""The last look at a build before it becomes a download: names, checksums, application packages only, and the sizes that
keep PebbleOS, Espruino, the bootloader and the stored copies apart. Usage: check.py <folder with release.json>"""
import hashlib, io, json, os, re, sys, zipfile

LIMITS = {"firmware": 0xF5000 - 0x26000, "assets": 0xF5000 - 0x26000, "store pebbleos": 0xB0000, "store espruino": 0x8F000}
NAMES = {"pebbleos": "rock_pebbleos_update.zip", "espruino": "rock_espruino_update.zip", "app": "RockUpdater.apk"}

def bundle(data, system):
    z = zipfile.ZipFile(io.BytesIO(data)); info = json.loads(z.read("update.json"))
    parts = ["firmware", "store"] + (["assets"] if system == "pebbleos" else [])
    assert set(z.namelist()) == {"update.json"} | {p + ".zip" for p in parts}, "parts"
    assert info["format"] == 1 and info["board"] == "rock" and info.get("system", "pebbleos") == system, "for another watch or system"
    for p in parts:
        raw = z.read(p + ".zip"); assert hashlib.sha256(raw).hexdigest() == info[p]["sha256"], p + " checksum"
        dfu = zipfile.ZipFile(io.BytesIO(raw)); m = json.loads(dfu.read("manifest.json"))["manifest"]
        assert list(m) == ["application"], p + " would change protected parts of the watch"
        size = len(dfu.read(m["application"]["bin_file"]))
        limit = LIMITS.get(p) or LIMITS[f"{p} {system}"]
        assert size == info[p]["size"] and 0 < size <= limit, f"{p}: {size} bytes, limit {limit}"
    return info["build"]

def check(folder):
    r = json.load(open(folder + "/release.json")); tag = r["tag"]
    assert re.fullmatch(r"(pebbleos-v[\d.]+|espruino-\d+v[\d.]+)-(rock\d+|\d{3,5})|app-[\d.]+", tag), "tag"
    system = tag.split("-")[0]; files = set(os.listdir(folder)) - {"release.json", "notes.md"}
    assert files == {NAMES[system]} or system == "espruino" and files == {NAMES[system], "NOTICES.txt"}, files
    data = open(f"{folder}/{NAMES[system]}", "rb").read()
    if system == "app": assert "AndroidManifest.xml" in zipfile.ZipFile(io.BytesIO(data)).namelist() and len(data) < 64 << 20, "not an app"
    else: assert bundle(data, system) == tag.split("-", 1)[1], "the tag names another build"
    return tag

if __name__ == "__main__":
    print("CHECK_OK", check(sys.argv[1]))
