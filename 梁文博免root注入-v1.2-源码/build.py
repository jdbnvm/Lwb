#!/usr/bin/env python3
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent


def main():
    if len(sys.argv) > 3:
        raise SystemExit("Usage: python build.py [apktool.jar] [output.apk]")

    jar_arg = sys.argv[1] if len(sys.argv) > 1 else os.environ.get("APKTOOL_JAR", "apktool.jar")
    apktool = Path(jar_arg).expanduser().resolve()
    if not apktool.is_file():
        raise SystemExit("Apktool 2.12.1 JAR not found: " + str(apktool))

    output = Path(sys.argv[2]).expanduser().resolve() if len(sys.argv) > 2 else ROOT / "build" / "floatwork-v1.2-rebuilt-unsigned.apk"
    output.parent.mkdir(parents=True, exist_ok=True)

    subprocess.run([
        "java", "-cp", str(apktool), str(ROOT / "tools" / "PayloadAssembler.java"),
        str(ROOT / "payload-smali"), str(ROOT / "assets" / "payload.dex"), "26",
    ], check=True)
    subprocess.run([
        "java", "-jar", str(apktool), "b", str(ROOT), "-o", str(output),
    ], check=True)
    print("Built unsigned APK: " + str(output))


if __name__ == "__main__":
    main()
