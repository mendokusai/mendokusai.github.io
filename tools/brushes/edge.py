# The ragged edge under the banner (and, flipped, over the footer). Prints an SVG; strokes.py calls it.
import math, random, sys
random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 7)
W, H = 1200, 60
def edge(x):
    return 18 + 7*math.sin(x/151) + 4*math.sin(x/53 + 1.3) + 1.5*math.sin(x/17 + .4)
pts = [(x, edge(x) + random.uniform(-1.2, 1.2)) for x in range(0, W + 1, 12)]
d = "M0 0H%d" % W + "".join("L%d %.1f" % (x, y) for x, y in reversed(pts)) + "Z"
# dry-brush gaps just above the edge
for _ in range(14):
    x = random.uniform(20, W - 260); L = random.uniform(60, 240); y = edge(x) - random.uniform(4, 9); t = random.uniform(.8, 2.2)
    d += "M%.1f %.1fC%.1f %.1f %.1f %.1f %.1f %.1fC%.1f %.1f %.1f %.1f %.1f %.1fZ" % (
        x, y, x + L*.3, y - t, x + L*.7, y - t, x + L, y + .3, x + L*.7, y + t*.6, x + L*.3, y + t*.6, x, y)
# bristle streaks trailing below the edge
streaks = ""
for _ in range(22):
    x = random.uniform(-40, W - 120); L = random.uniform(60, 420); y = edge(x) + random.uniform(1, 30); t = random.uniform(1.5, 7) * (1 - (y - edge(x)) / 45)
    y = min(y, H - 3)
    w = random.uniform(-2, 2)
    streaks += "M%.1f %.1fC%.1f %.1f %.1f %.1f %.1f %.1fC%.1f %.1f %.1f %.1f %.1f %.1fZ" % (
        x, y, x + L*.25, y - t, x + L*.7, y - t*.6 + w, x + L, y + w,
        x + L*.7, y + t*.5 + w, x + L*.25, y + t, x, y)
print(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" preserveAspectRatio="none">'
      f'<path fill-rule="evenodd" d="{d}"/><path d="{streaks}"/></svg>')
