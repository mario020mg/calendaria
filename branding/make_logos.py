"""Draws the Calendaria Duastella logo proposals as SVG files in this folder."""
from pathlib import Path

OUT = Path(__file__).parent
BG, VIOLET, TEAL, AMBER = '#0D0F1E', '#7C6FF7', '#2EC4B6', '#FFC857'


def star(cx, cy, r, color, k=0.1):
    """A four-point sparkle: tips at distance r, waist pulled in by k."""
    w = r * k
    top, right, bottom, left = (cx, cy - r), (cx + r, cy), (cx, cy + r), (cx - r, cy)
    p = lambda pt: f'{pt[0]:.1f} {pt[1]:.1f}'
    return (f'<path fill="{color}" d="M {p(top)} '
            f'Q {p((cx + w, cy - w))} {p(right)} '
            f'Q {p((cx + w, cy + w))} {p(bottom)} '
            f'Q {p((cx - w, cy + w))} {p(left)} '
            f'Q {p((cx - w, cy - w))} {p(top)} Z"/>')


def icon(body):
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">'
            f'<rect width="512" height="512" rx="112" fill="{BG}"/>{body}</svg>')


LOGOS = {
    # 1. Two stars, one big and one small.
    'duastella_1_estrellas': icon(
        star(215, 295, 160, VIOLET) + star(375, 145, 78, TEAL)),
    # 2. A dashed path from a small star (today) to a big one (the goal).
    'duastella_2_camino': icon(
        f'<path d="M 150 325 Q 160 205 240 178" fill="none" stroke="{TEAL}" '
        'stroke-width="18" stroke-linecap="round" stroke-dasharray="2 40"/>'
        + star(140, 385, 70, VIOLET) + star(360, 160, 110, AMBER)),
    # 3. A "D" holding the two stars.
    'duastella_3_d': icon(
        f'<path d="M 140 105 H 255 A 151 151 0 0 1 255 407 H 140 Z" '
        f'fill="none" stroke="{VIOLET}" stroke-width="46" stroke-linejoin="round"/>'
        + star(250, 230, 80, AMBER) + star(296, 318, 42, TEAL)),
}

if __name__ == '__main__':
    for name, svg in LOGOS.items():
        (OUT / f'{name}.svg').write_text(svg, encoding='utf-8')
    print('ok')
