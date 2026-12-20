"""Build the standalone, uncompressed Walking Adventure web folder."""
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

WEB = Path(__file__).resolve().parent
ROOT = WEB.parent
BUILD = WEB / ".build"
DIST = WEB / "dist"
SDK = Path(os.environ.get("EMSDK", r"C:\Tools\emsdk"))
COMPILER = SDK / "upstream/emscripten" / ("em++.exe" if os.name == "nt" else "em++")


def tab(name):
    return (ROOT / f"{name}.pde").read_text(encoding="utf-8")


def sketch():
    # Only translate the Java syntax used by this sketch. Keep physics, level
    # scripts, collision tests and drawing order in the original Processing tabs.
    main = tab("WalkingAdventure")
    main = main[main.index("//Music\n"):]
    main = main.replace("minim = new Minim(this);", "")
    main = main.replace("minim.loadFile", "loadAudio").replace("minim.loadSample", "loadAudio")
    main = re.sub(r"^ *println\(.*$", "", main, flags=re.M)
    main = main.replace("int numFrames =", "static constexpr int numFrames =")
    main = re.sub(r"PImage\s*\[\] (\w+) = new PImage \[(\w+)\];", r"PImage \1[\2];", main)
    main = re.sub(r"int\[\] (\w+) =", r"int \1[] =", main)
    main = re.sub(r"(\w+)\.length", r"std::size(\1)", main)
    main = main.replace("boolean[] keys;", "bool keys[5];").replace("keys=new boolean[5];", "")

    # The desktop pause menu returns to the title via Quit Game. Remove its
    # entire button and hitbox, shortening the panel by one row.
    pause, reset = tab("Pause").split("void reset()")
    pause = pause[:pause.index("//Quit Game")].replace("1050, 675", "1050, 575")
    pause += "\n  }\n}\nvoid reset()" + reset
    result = tab("GameOver").replace('" + " " + ', ' " + ').replace('+ Lives,', '+ str(Lives),')
    tabs = [main, pause, result] + [tab(name) for name in (
        "MainMenu", "Player", "GameField", "DisplayingLives", "DisplayTimer",
        "Settings", "MusicSelection", "Soundtracks",
    )]
    # Processing treats decimal literals as floats. Restrict the conversion to
    # numeric expressions so text such as "VERSION 1.01" stays untouched.
    source = "\n".join(tabs)
    source = re.sub(r'("[^"\n]*"|//[^\n]*)|\b(\d+\.\d+)\b',
                    lambda m: m[1] or m[2] + "f", source)
    # Java permits fields and functions to have the same name.
    source = re.sub(r"(?<!\.)\bpause\(\)", "pauseMenu()", source)
    source = source.replace("MainMenu()", "titleScreen()")
    declarations = re.findall(r"^void \w+\(\)", source, re.M)
    source = "".join(f"{declaration};\n" for declaration in declarations) + source
    return source


def build():
    BUILD.mkdir(exist_ok=True)
    DIST.mkdir(exist_ok=True)
    (BUILD / "sketch.hpp").write_text(sketch(), encoding="utf-8")
    subprocess.run([
        COMPILER, WEB / "game.cpp", "-I", BUILD, "-std=c++17", "-O1", "-g2",
        "--no-entry", "-sMODULARIZE", "-sEXPORT_ES6", "-sENVIRONMENT=web",
        "-sFILESYSTEM=0", "-o", DIST / "game.mjs",
    ], check=True)
    for name in ("index.html", "browser.js", "audio.js", "font.js"):
        shutil.copy2(WEB / name, DIST)
    images = sorted(path.name for path in (ROOT / "data").glob("*.png"))
    (DIST / "images.js").write_text("export default " + json.dumps(images, indent=2) + ";\n")
    shutil.copytree(ROOT / "data", DIST / "data", dirs_exist_ok=True)
    print(f"Built {DIST}")


if __name__ == "__main__":
    build()
