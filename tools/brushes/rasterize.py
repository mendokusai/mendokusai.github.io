"""Render the brush SVGs to PNG masks with headless Chrome.

The SVGs get their bristle texture from SVG filters, which take a browser up to
~400ms to draw. Masks wait for that, so the banner would blink in late. PNGs
decode instantly. Run after strokes.py:  python3 tools/brushes/rasterize.py
"""
import os, subprocess, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "svg")
DIR = os.path.join(HERE, "..", "..", "extra", "images", "brush")
CHROME = os.environ.get("CHROME", "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome")

# name: pixel size (about 2x the largest size it's shown at; masks stretch)
SIZES = {
    "brush": (2400, 128), "brush-up": (2400, 128),
    "rule": (72, 2400), "dab": (128, 152),
    "h-dab": (120, 96), "hb": (1000, 60), "k-top": (800, 60),
    "kt": (1600, 54), "hbottom": (1600, 44), "vleft": (54, 800),
    "k-corner": (128, 152), "k-down": (48, 800), "k-hook": (152, 172),
}

with tempfile.TemporaryDirectory() as tmp:
    for name, (w, h) in SIZES.items():
        svg = os.path.abspath(os.path.join(SRC, f"{name}.svg"))
        page = os.path.join(tmp, f"{name}.html")
        with open(page, "w") as f:
            f.write(f'<html><body style="margin:0;background:transparent">'
                    f'<img src="file://{svg}" style="display:block;width:{w}px;height:{h}px"></body></html>')
        out = os.path.abspath(os.path.join(DIR, f"{name}.png"))
        subprocess.run([CHROME, "--headless", "--disable-gpu", "--hide-scrollbars", "--allow-file-access-from-files",
                        "--default-background-color=00000000", f"--window-size={w},{h}",
                        f"--screenshot={out}", f"file://{page}"], check=True, capture_output=True)
        print(name, w, h)
