"""Brush strokes for the site: SVG sources in tools/brushes/svg/.

Run from anywhere:  python3 tools/brushes/strokes.py
Everything is seeded, so a rerun gives the same strokes. Change a seed to get a new one.
"""
import os, re, subprocess
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "svg")  # sources; rasterize.py turns them into extra/images/brush/*.png
# Calligraphy swipe: blunt pressed start, fat body, dry end that splits into wisps.
import math, random
L, T = 1000, 100
def f(pts): return "M" + "L".join(f"{x:.1f} {y:.1f}" for x, y in pts) + "Z"
def swipe(seed, entry=True, lift_on=True, wisp_on=True):
    r = random.Random(seed); ph = [r.uniform(0, 6) for _ in range(4)]
    n = 120; top = []; bot = []; mids = []; halves = []
    end = r.uniform(0.8, 0.88) if lift_on else 1.0
    for i in range(n + 1):
        u = i / n * end; x = L * u
        press = min(1, (u / 0.025) ** 0.6) if entry else 1                          # blunt entry
        lift = (1 - max(0, (u - 0.55 * end) / (0.45 * end)) ** 2.2) if lift_on else 1    # body thins as the brush lifts
        mid = T / 2 + 3 * math.sin(u * 4 + ph[0]) + 1.5 * math.sin(u * 13 + ph[1])
        half = (T / 2 - 6) * press * max(0.04, lift) * (0.93 + 0.07 * math.sin(u * 19 + ph[2]))
        if entry and u < 0.03: half *= 1.06                                    # ink blob where it lands
        top.append((x, mid - half + r.uniform(-.8, .8))); bot.append((x, mid + half + r.uniform(-.8, .8)))
        mids.append(mid); halves.append(half)
    body = f(top + bot[::-1])
    # dry-brush gaps in the back half of the body
    for _ in range(7):
        a = r.uniform(0.45, 0.8) if lift_on else r.uniform(0.05, 0.8); b = min(0.98, a + r.uniform(0.1, 0.3)); lane = r.uniform(-.65, .65); w = r.uniform(.6, 2.2)
        t, bt = [], []
        for k in range(11):
            i = round((a + (b - a) * k / 10) * n); c = mids[i] + lane * halves[i]; ww = w * math.sin(math.pi * k / 10) * (halves[i] / (T / 2))
            t.append((top[i][0], c - ww)); bt.append((top[i][0], c + ww))
        body += f(t + bt[::-1])
    # wisps: thin strands peeling off and running past the end
    wisps = ""
    for _ in range(r.randint(4, 6) if wisp_on else 0):
        i0 = round(r.uniform(0.6, 0.85) * n); x0 = top[i0][0]
        lane = r.uniform(-.8, .8); y0 = mids[i0] + lane * halves[i0]
        x1 = L * r.uniform(end + 0.03, 0.995); y1 = y0 + r.uniform(-6, 6) + lane * 6
        w = r.uniform(1.5, 4.5); t, bt = [], []
        for k in range(13):
            s = k / 12; x = x0 + (x1 - x0) * s; y = y0 + (y1 - y0) * s * s
            ww = w * (1 - s) ** 0.8
            t.append((x, y - ww)); bt.append((x, y + ww))
        wisps += f(t + bt[::-1])
    return body, wisps

def tex(seed, fx, fy, k=4.2, b=-1.05, rough=5):
    # streaky bristle texture along the stroke + a ragged edge
    return (f'<filter id="t" x="-3%" y="-25%" width="106%" height="150%" color-interpolation-filters="sRGB">'
            f'<feTurbulence type="fractalNoise" baseFrequency="{fx} {fy}" numOctaves="3" seed="{seed}" result="n"/>'
            f'<feColorMatrix in="n" type="matrix" values="0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 {k} 0 0 0 {b}" result="streaks"/>'
            f'<feTurbulence type="fractalNoise" baseFrequency="0.05 0.2" numOctaves="2" seed="{seed+9}" result="r"/>'
            f'<feDisplacementMap in="SourceGraphic" in2="r" scale="{rough}" xChannelSelector="R" yChannelSelector="G" result="ragged"/>'
            f'<feComposite in="ragged" in2="streaks" operator="in"/></filter>')
def write(name, L_, T_, g, vertical, seed, **kw):
    inner = f'<g filter="url(#t)">{g}</g>'
    if vertical:
        body = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {T_} {L_}" preserveAspectRatio="none"><defs>{tex(seed, **kw)}</defs><g transform="matrix(0 1 1 0 0 0)">{inner}</g></svg>'
    else:
        body = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {L_} {T_}" preserveAspectRatio="none"><defs>{tex(seed, **kw)}</defs>{inner}</svg>'
    open(f"{OUT}/{name}.svg", "w").write(body)
# the long rule: no entry (the dab is the entry), lots of length so finer streaks
body, wisps = swipe(4242, entry=False)
write("rule", L, T, f'<path fill-rule="evenodd" d="{body}"/><path d="{wisps}"/>', True, 77, fx=0.0015, fy=0.08, k=3.6, b=-0.8)
# the dab: brush pressed down at an angle, then pulled straight down
dab = ("M8 6 C 22 2, 44 8, 66 20 C 84 30, 96 40, 94 56 C 92 68, 82 74, 76 84"
       " C 75 96, 75 110, 76 120 L 28 120 C 29 108, 29 96, 27 84 C 25 70, 20 52, 14 38 C 9 28, 2 12, 8 6 Z")
open(f"{OUT}/dab.svg", "w").write('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 120"><defs>' + tex(5, 0.06, 0.012, k=4.5, b=-0.9, rough=6).replace('x="-3%" y="-25%" width="106%" height="150%"', 'x="-10%" y="-10%" width="120%" height="120%"') + f'</defs><path filter="url(#t)" d="{dab}"/></svg>')
# header edge + footer flip, with the same texture
edge = subprocess.run(["python3", os.path.join(HERE, "edge.py"), "7"], capture_output=True, text=True).stdout
paths = re.search(r'preserveAspectRatio="none">(.*)</svg>', edge, re.S).group(1)
open(f"{OUT}/brush.svg", "w").write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 60" preserveAspectRatio="none"><defs>{tex(3, 0.003, 0.12, k=3.2, b=-0.2, rough=3)}</defs><g filter="url(#t)">{paths}</g></svg>')
open(f"{OUT}/brush-up.svg", "w").write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 60" preserveAspectRatio="none"><defs>{tex(3, 0.003, 0.12, k=3.2, b=-0.2, rough=3)}</defs><g transform="matrix(1 0 0 -1 0 60)"><g filter="url(#t)">{paths}</g></g></svg>')

# 横折鉤: top stroke, shoulder, downstroke, hook. Ends are fixed-size; the runs stretch.
body, _ = swipe(901, entry=True, lift_on=False, wisp_on=False)
write("k-top", L, T, f'<path fill-rule="evenodd" d="{body}"/>', False, 21, fx=0.004, fy=0.07)
body, _ = swipe(902, entry=False, lift_on=False, wisp_on=False)
write("k-down", L, T, f'<path fill-rule="evenodd" d="{body}"/>', True, 22, fx=0.0015, fy=0.08, k=3.6, b=-0.8)
def cap(name, w, h, d, seed, fx=0.05, fy=0.02):
    f = tex(seed, fx, fy, k=4.5, b=-0.9, rough=4).replace('x="-3%" y="-25%" width="106%" height="150%"', 'x="-10%" y="-10%" width="120%" height="120%"')
    open(f"{OUT}/{name}.svg", "w").write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}"><defs>{f}</defs><path filter="url(#t)" d="{d}"/></svg>')
# shoulder: the top stroke arrives from the left (y 2..32), lifts, presses down-right, turns into the downstroke (x 22..54)
cap("k-corner", 64, 76, "M0 3 C 14 2, 30 0, 42 -1 C 52 -2, 60 4, 63 13 C 65 22, 61 30, 55 37 L 54 76 L 22 76 L 22 42 C 21 37, 17 34, 10 33 L 0 32 Z", 31)
# hook: the downstroke (x 40..72) pauses, then flicks up and in to a point
cap("k-hook", 76, 86, "M40 0 L40 50 C 30 50, 14 45, 1 37 C 14 52, 30 70, 48 80 C 61 87, 73 77, 73 60 L72 0 Z", 32)

# Horizontal entry: the brush lands at the top-left on a slant, presses, then the body runs right.
# Body band is y 10..40 (centre 25) so a stroke body can butt onto its right edge.
cap("h-dab", 60, 48, "M5 2 C 14 1, 25 5, 35 10 L 60 10 L 60 40 L 30 40 C 21 41, 13 40, 8 34 C 3 27, 1 17, 2 9 C 2 5, 3 3, 5 2 Z", 33, fx=0.012, fy=0.16)
def plain(name, seed, vertical=False, **kw):
    body, wisps = swipe(seed, **kw)
    g = f'<path fill-rule="evenodd" d="{body}"/>' + (f'<path d="{wisps}"/>' if wisps else "")
    write(name, L, T, g, vertical, seed % 50, fx=0.0015 if vertical else 0.003, fy=0.08 if vertical else 0.07)
plain("hb", 911, entry=False)                                  # title swipe body: dries out into wisps
plain("kt", 912, entry=False, lift_on=False, wisp_on=False)    # code box top: runs into the shoulder
plain("hbottom", 913, entry=False)                             # code box bottom: dries out by the hook
plain("vleft", 914, vertical=True, entry=False, wisp_on=False) # code box left: its own stroke, lifts off early
