#!/usr/bin/env python3
"""Generate the Backpack golden references the Dart builder is tested against.

The images are produced by a line-for-line port of the ExpressLRS Web Flasher's
backpack path (`src/js/firmware.js` getSettings + `src/js/configure.js`
#configureESP / download, web-flasher master), read side by side with the JavaScript. It has not been
run against the Web Flasher itself, so rerun it and diff its output against a
Web Flasher download when the upstream layout changes.

A backpack image is:

    trimmed firmware ++ options JSON padded with NUL to 512 ++ 2048 zero bytes

with options keys in the order `flash-discriminator`, `uid`?, `wifi-on-interval`,
`wifi-ssid`?/`wifi-password`?, `product-name`. No product-name, Lua-name or
hardware-layout blocks are written.

Usage:
    backpack_golden.py --zip <Backpack 1.5.9 firmware.zip>

The zip is https://artifactory.expresslrs.org/Backpack/<hash>/firmware.zip for the
tag listed in https://artifactory.expresslrs.org/Backpack/index.json.

Writes (paths relative to the repository root):
    test/fixtures/backpack/1.5.9/<Firmware>.firmware.bin.gz   base firmware, one per firmware
    test/fixtures/backpack/golden_manifest.json               inputs + SHA-256 + length
    firmware_testing/binaries/backpack/<case>_wf.bin.gz       full Web Flasher references
"""

import argparse
import gzip
import hashlib
import json
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]
VERSION = "1.5.9"
FIXTURES = REPO / "test" / "fixtures" / "backpack"
REFERENCES = REPO / "firmware_testing" / "binaries" / "backpack"

OPTIONS_SIZE = 512
TRAILER_SIZE = 2048

# One entry per (firmware, option mix). Discriminators are fixed so reruns are
# reproducible; the Dart test feeds each one back into the builder.
CASES = [
    dict(id="esp8285_full", firmware="ESP_TX_Backpack", platform="esp8285",
         product_name="RadioMaster Pocket 2.4GHz TX", bind_phrase="my secret phrase",
         ssid="HomeNet", password="hunter2hunter2", wifi_on_interval=60,
         discriminator=1234567891),
    dict(id="esp8285_bare", firmware="ESP_TX_Backpack", platform="esp8285",
         product_name="HappyModel ES24 2.4GHz TX", bind_phrase="",
         ssid="", password="", wifi_on_interval=60, discriminator=42),
    dict(id="esp8285_custom_interval", firmware="ESP_TX_Backpack", platform="esp8285",
         product_name="BETAFPV 2.4GHz Micro TX", bind_phrase="interval phrase",
         ssid="", password="", wifi_on_interval=120, discriminator=2147483645),
    dict(id="esp32c3_full", firmware="ESP32C3_TX_Backpack", platform="esp32-c3",
         product_name="RadioMaster TX15 Dual-Band TX", bind_phrase="my secret phrase",
         ssid="HomeNet", password="hunter2hunter2", wifi_on_interval=60,
         discriminator=987654321),
    dict(id="esp32c3_bare", firmware="ESP32C3_TX_Backpack", platform="esp32-c3",
         product_name="RadioMaster Nomad Xrossband TX", bind_phrase="",
         ssid="", password="", wifi_on_interval=60, discriminator=7),
    dict(id="esp32c3_custom_interval", firmware="ESP32C3_TX_Backpack", platform="esp32-c3",
         product_name="GEPRC LINKFLOW 900/2400 Dual-Band TX", bind_phrase="interval phrase",
         ssid="", password="", wifi_on_interval=300, discriminator=1500000000),
    dict(id="vrx_esp8285_full", firmware="RX5808_ESP01F_Backpack", platform="esp8285",
         product_name="ESP01F Module", bind_phrase="goggle phrase",
         ssid="HomeNet", password="hunter2hunter2", wifi_on_interval=60,
         discriminator=314159265),
    dict(id="timer_esp32c3_wifi_only", firmware="TIMER_ESP32C3_Backpack", platform="esp32-c3",
         product_name="Backpack for Race Timer with ESP32C3", bind_phrase="",
         ssid="TimerNet", password="timerpassword", wifi_on_interval=60,
         discriminator=271828182),
]


def uid_for(phrase):
    """First six bytes of md5('-DMY_BINDING_PHRASE="<phrase>"'), as ELRS derives the UID."""
    digest = hashlib.md5(f'-DMY_BINDING_PHRASE="{phrase}"'.encode()).digest()
    return list(digest[:6])


def find_firmware_end(binary, platform):
    """configure.js #findFirmwareEnd."""
    pos = 0x1000 if platform == "esp8285" else 0x0
    if binary[pos] != 0xE9:
        raise ValueError("firmware does not start with the ESP magic byte")
    segments = binary[pos + 1]
    pos = 24 if platform.startswith("esp32") else 0x1008
    for _ in range(segments):
        size = (binary[pos + 4] + (binary[pos + 5] << 8)
                + (binary[pos + 6] << 16) + (binary[pos + 7] << 24))
        pos += 8 + size
    pos = (pos + 16) & ~15
    if platform.startswith("esp32"):
        pos += 32
    return pos


def options_for(case, uid):
    """firmware.js getSettings, backpack branch (key order matters)."""
    options = {"flash-discriminator": case["discriminator"]}
    if uid:
        options["uid"] = uid
    options["wifi-on-interval"] = case["wifi_on_interval"]
    if case["ssid"]:
        options["wifi-ssid"] = case["ssid"]
        options["wifi-password"] = case["password"]
    options["product-name"] = case["product_name"]
    return options


def build_image(base, case, uid):
    """configure.js #configureESP (non RX/TX branch) + download() trailer."""
    end = find_firmware_end(base, case["platform"])
    json_text = json.dumps(options_for(case, uid), separators=(",", ":"), ensure_ascii=False)
    options = json_text.encode("latin-1").ljust(OPTIONS_SIZE, b"\x00")
    return base[:end] + options + bytes(TRAILER_SIZE)


def write_gzip(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "wb") as raw, gzip.GzipFile(fileobj=raw, mode="wb", mtime=0, compresslevel=9) as gz:
        gz.write(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--zip", required=True, type=Path, help="Backpack 1.5.9 firmware.zip")
    args = parser.parse_args()

    bases = {}
    with zipfile.ZipFile(args.zip) as archive:
        for firmware in sorted({c["firmware"] for c in CASES}):
            bases[firmware] = archive.read(f"firmware/{firmware}/firmware.bin")
            write_gzip(FIXTURES / VERSION / f"{firmware}.firmware.bin.gz", bases[firmware])

    manifest = {"version": VERSION, "cases": []}
    for case in CASES:
        uid = uid_for(case["bind_phrase"]) if case["bind_phrase"] else []
        image = build_image(bases[case["firmware"]], case, uid)
        write_gzip(REFERENCES / f"{case['id']}_wf.bin.gz", image)
        manifest["cases"].append({
            **case,
            "uid": uid,
            "sha256": hashlib.sha256(image).hexdigest(),
            "length": len(image),
        })

    (FIXTURES / "golden_manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(f"wrote {len(CASES)} cases and {len(bases)} base firmwares")


if __name__ == "__main__":
    main()
