"""Renders the splash screen's icon, as it looks once the magnifier has landed,
into the pictures the launcher icons are made from.

Run from the project folder: python tool/render_app_icon.py
Then: dart run flutter_launcher_icons

The layout numbers mirror lib/features/splash/presentation/views/widgets/splash_icon.dart.
"""
import math
from PIL import Image, ImageDraw

W, H = 1706, 1709
PAPER_ORIGIN = (150, 74)
PAPER_SCALE = 1.72
PAPER_SIZE = (829, 892)
GLASS_SIZE = (691, 768)
LENS_CENTER = (269.5, 269.8)
LENS_ON_PAPER = (399, 460)
LANDED_SCALE = 0.94
COLORS = [(0x17, 0x53, 0x88), (0x14, 0x47, 0x77), (0x15, 0x3E, 0x65)]
STOPS = [0, 0.72, 1]


def gradient(size):
    """Flutter's RadialGradient(center: (0.12, 0.1), radius: 0.72)."""
    w, h = size
    cx, cy = w / 2 * 1.12, h / 2 * 1.10
    radius = 0.72 * min(w, h)
    small = Image.new('RGB', (w // 4, h // 4))
    pixels = small.load()
    for y in range(small.height):
        for x in range(small.width):
            t = min(1.0, math.hypot(x * 4 - cx, y * 4 - cy) / radius)
            for i in range(len(STOPS) - 1):
                if t <= STOPS[i + 1]:
                    f = (t - STOPS[i]) / (STOPS[i + 1] - STOPS[i])
                    a, b = COLORS[i], COLORS[i + 1]
                    pixels[x, y] = tuple(round(a[k] + (b[k] - a[k]) * f) for k in range(3))
                    break
    return small.resize(size, Image.BICUBIC)


def content():
    """The paper and the landed magnifier, on a transparent canvas."""
    layer = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    paper = Image.open('assets/splash/images/roshita_logo_clean.png').convert('RGBA')
    paper_size = (round(PAPER_SIZE[0] * PAPER_SCALE), round(PAPER_SIZE[1] * PAPER_SCALE))
    layer.alpha_composite(paper.resize(paper_size, Image.LANCZOS), PAPER_ORIGIN)

    glass_scale = PAPER_SCALE * LANDED_SCALE
    left = PAPER_ORIGIN[0] + (LENS_ON_PAPER[0] - LENS_CENTER[0] * LANDED_SCALE) * PAPER_SCALE
    top = PAPER_ORIGIN[1] + (LENS_ON_PAPER[1] - LENS_CENTER[1] * LANDED_SCALE) * PAPER_SCALE
    glass = Image.open('assets/splash/images/magnifying_glass.png').convert('RGBA')
    glass_size = (round(GLASS_SIZE[0] * glass_scale), round(GLASS_SIZE[1] * glass_scale))
    layer.alpha_composite(glass.resize(glass_size, Image.LANCZOS), (round(left), round(top)))
    return layer


def square(image, side, fill=(0, 0, 0, 0)):
    canvas = Image.new('RGBA', (side, side), fill)
    canvas.alpha_composite(image, ((side - image.width) // 2, (side - image.height) // 2))
    return canvas


def main():
    side = max(W, H)
    art = content()

    # iOS and older Android: the full tile, squared. The system rounds it.
    full = gradient((side, side)).convert('RGBA')
    full.alpha_composite(art, ((side - W) // 2, (side - H) // 2))
    full.convert('RGB').resize((1024, 1024), Image.LANCZOS).save('assets/images/app_icon.png')

    # Android adaptive foreground: the art inside the 66% safe zone.
    safe = round(side / 0.66)
    foreground = square(art, safe).resize((1024, 1024), Image.LANCZOS)
    foreground.save('assets/images/app_icon_foreground.png')

    # Preview of the rounded tile, as the splash draws it.
    preview = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    mask = Image.new('L', (W, H), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, W, H), radius=346, fill=255)
    preview.paste(gradient((W, H)), (0, 0), mask)
    preview.alpha_composite(art)
    preview.resize((512, 513), Image.LANCZOS).save('build/app_icon_preview.png')


if __name__ == '__main__':
    main()
