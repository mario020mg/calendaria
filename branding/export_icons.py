"""Exports the chosen Calendaria Duastella logo (two stars) to every app icon slot.

Run from anywhere: python3 branding/export_icons.py. Needs ImageMagick's
`convert`. Writes the SVG variants into branding/ and the PNGs (and the
Windows .ico) over the Flutter defaults in app/, plus website/img/logo.svg.
"""
import subprocess
from pathlib import Path

from make_logos import BG, TEAL, VIOLET, star

BRAND = Path(__file__).parent
ROOT = BRAND.parent
APP = ROOT / 'app'

STARS = star(215, 295, 160, VIOLET) + star(375, 145, 78, TEAL)


def svg(body, rx):
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512" '
            'role="img" aria-label="Calendaria Duastella">'
            f'<rect width="512" height="512" rx="{rx}" fill="{BG}"/>{body}</svg>')


VARIANTS = {
    # Rounded square: Android (legacy launcher), macOS, web, favicon.
    'duastella.svg': svg(STARS, 112),
    # Full-bleed square: iOS rounds the corners itself and refuses alpha.
    'duastella_square.svg': svg(STARS, 0),
    # Full-bleed with the stars shrunk into the maskable safe zone (the
    # centre circle of 80% diameter), for PWA "maskable" icons.
    'duastella_maskable.svg': svg(
        f'<g transform="translate(256 256) scale(0.78) translate(-256 -256)">'
        f'{STARS}</g>', 0),
    # Logo + name, for the website and documents. Uses the system font, so
    # it renders in whatever sans-serif the viewer has.
    'duastella_wordmark.svg': (
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1660 512" '
        'role="img" aria-label="Calendaria Duastella">'
        f'<rect width="512" height="512" rx="112" fill="{BG}"/>{STARS}'
        '<g font-family="system-ui, -apple-system, '
        "'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif\" "
        f'fill="{VIOLET}">'
        '<text x="590" y="225" font-size="150" font-weight="400">Calendaria</text>'
        '<text x="580" y="440" font-size="230" font-weight="700">Duastella</text>'
        '</g></svg>'),
    # Link preview (Open Graph / Twitter) for the website: 1200 x 630.
    'duastella_og.svg': (
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 630">'
        f'<rect width="1200" height="630" fill="{BG}"/>'
        f'<g transform="translate(90 135) scale(0.703)">{STARS}</g>'
        '<g font-family="system-ui, -apple-system, '
        "'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif\">"
        '<text x="520" y="285" font-size="64" font-weight="400" '
        'fill="#E8EAF6">Calendaria</text>'
        f'<text x="514" y="390" font-size="112" font-weight="700" '
        f'fill="{VIOLET}">Duastella</text>'
        f'<rect x="520" y="430" width="120" height="8" rx="4" fill="{TEAL}"/>'
        '</g></svg>'),
}
for name, content in VARIANTS.items():
    (BRAND / name).write_text(content, encoding='utf-8')


def png(variant, size, out, opaque=False):
    cmd = ['convert', '-background', 'none', '-density', '384',
           str(BRAND / variant), '-resize', f'{size}x{size}']
    if opaque:
        cmd += ['-background', BG, '-alpha', 'remove', '-alpha', 'off']
    out.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(cmd + [str(out)], check=True)


res = APP / 'android/app/src/main/res'
for folder, size in {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96,
                     'xxhdpi': 144, 'xxxhdpi': 192}.items():
    png('duastella.svg', size, res / f'mipmap-{folder}/ic_launcher.png')

ios = APP / 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
for base, scales in {'20x20': (1, 2, 3), '29x29': (1, 2, 3),
                     '40x40': (1, 2, 3), '60x60': (2, 3), '76x76': (1, 2),
                     '83.5x83.5': (2,), '1024x1024': (1,)}.items():
    for s in scales:
        size = round(float(base.split('x')[0]) * s)
        png('duastella_square.svg', size, ios / f'Icon-App-{base}@{s}x.png',
            opaque=True)

mac = APP / 'macos/Runner/Assets.xcassets/AppIcon.appiconset'
for size in (16, 32, 64, 128, 256, 512, 1024):
    png('duastella.svg', size, mac / f'app_icon_{size}.png')

web = APP / 'web'
png('duastella.svg', 16, web / 'favicon.png')
for size in (192, 512):
    png('duastella.svg', size, web / f'icons/Icon-{size}.png')
    png('duastella_maskable.svg', size, web / f'icons/Icon-maskable-{size}.png')

ico = APP / 'windows/runner/resources/app_icon.ico'
if ico.exists():
    subprocess.run(['convert', '-background', 'none', '-density', '384',
                    str(BRAND / 'duastella.svg'), '-define',
                    'icon:auto-resize=256,64,48,32,16', str(ico)], check=True)

site = ROOT / 'website'
(site / 'img/logo.svg').write_text(VARIANTS['duastella.svg'], encoding='utf-8')
png('duastella.svg', 512, site / 'img/icon-512.png')
png('duastella.svg', 192, site / 'img/icon-192.png')
png('duastella_square.svg', 180, site / 'img/apple-touch-icon.png', opaque=True)
subprocess.run(['convert', '-background', 'none', '-density', '384',
                str(BRAND / 'duastella.svg'), '-define',
                'icon:auto-resize=48,32,16', str(site / 'favicon.ico')], check=True)
subprocess.run(['convert', '-density', '96', str(BRAND / 'duastella_og.svg'),
                '-resize', '1200x630!', '-alpha', 'off',
                str(site / 'img/og.png')], check=True)
print('ok')
