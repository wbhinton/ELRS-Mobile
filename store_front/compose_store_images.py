"""Build the app store screenshots and the Play feature graphic.

Inputs are raw app captures, taken on an emulator with the demo status bar:
screenshots/<version>/android/NN_name.png at 1080x2424 (phone) and
screenshots/<version>/tablet/NN_name.png at 2064x2752 (`adb shell wm size
2064x2752` and `wm density 400`, which gives the app's tablet layout). Each becomes a
marketing image: a two-tone headline, a subtitle, and the capture inside a
phone frame on a dark background with a teal glow.

    python3 store_front/compose_store_images.py

Writes:
    store_front/google_play/phone/gplay_phone_NN_<screen>.png       2160x3840
    store_front/google_play/tablet/gplay_tablet_NN_<screen>.png     2160x3840
    store_front/google_play/gplay_feature_graphic_1024x500.png
    store_front/app_store/iphone_6.3/appstore_iphone63_NN_<screen>.png 1206x2622 (required slot)
    store_front/app_store/iphone_6.9/appstore_iphone69_NN_<screen>.png 1260x2736
    store_front/app_store/ipad_13/appstore_ipad13_NN_<screen>.png    2064x2752

<screen> is the raw capture's name without its NN_ prefix (dashboard, flash,
...). Every file name says which store and device it is for, so uploads to
Play Console and App Store Connect can't be mixed up.

    store_front/ax12/ax12_*.png                         AX12 mockups
    website/src/assets/screens/*.png                    landing page images
"""

from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "screenshots/v1.0.47/android"
RAW_TABLET = ROOT / "screenshots/v1.0.47/tablet"
OUT_PLAY = ROOT / "store_front/google_play/phone"
OUT_IPHONE = ROOT / "store_front/app_store/iphone_6.9"
# App Store Connect requires the 6.3" (Dynamic Island, medium) set; 6.9" is optional.
OUT_IPHONE_63 = ROOT / "store_front/app_store/iphone_6.3"
OUT_PLAY_TABLET = ROOT / "store_front/google_play/tablet"
OUT_IPAD = ROOT / "store_front/app_store/ipad_13"
OUT_FEATURE = ROOT / "store_front/google_play"
ICON = ROOT / "icons/elrs_mobile_playstore.png"
# RadioMaster's product photo (front view, white background) and the app
# screenshot taken on a real AX12 (1280x720, demo status bar).
AX12_PHOTO = ROOT / "ax12/AX12-1.webp"
AX12_SCREEN = ROOT / "screenshots/v1.0.47/ax12/01_dashboard.png"
AX12_DISPLAY = (272, 577, 728, 834)  # active display area in the 1000x1000 photo
OUT_AX12 = ROOT / "store_front/ax12"
# The AX12 image replaces this slot in the Play tablet set (never the App Store
# sets: the iOS app can't run on the AX12).
PLAY_TABLET_AX12_SLOT = 7
# Website copies: transparent phone mockups for the landing page feature tour.
OUT_WEB = ROOT / "website/src/assets/screens"
WEB_SCREENS = {
    "01_dashboard": "dashboard",
    "02_flash": "flashing",
    "03_firmware": "firmware-manager",
    "04_profiles": "settings",
    "05_backpack": "backpack",
    "06_device_config": "device-config",
}
WEB_HEIGHT = 900  # astro:assets generates the smaller sizes

FONT_DIR = Path("/usr/share/fonts/julietaula-montserrat-fonts")
BOLD = FONT_DIR / "Montserrat-Bold.otf"
MEDIUM = FONT_DIR / "Montserrat-Medium.otf"
SEMIBOLD = FONT_DIR / "Montserrat-SemiBold.otf"

TEAL = (46, 226, 180)
WHITE = (245, 248, 247)
MUTED = (178, 192, 189)
BG_TOP = (9, 17, 16)
BG_BOTTOM = (4, 7, 7)

# (raw file, teal words, white words, subtitle).
SCREENS = [
    ("01_dashboard", "Automatic", "Discovery", "Finds your receiver or transmitter\nand shows its firmware and target"),
    ("02_flash", "Offline", "Flashing", "The target is picked from the connected\ndevice. No internet needed at the field"),
    ("03_firmware", "Firmware", "Manager", "Download releases at home,\nflash anywhere"),
    ("04_profiles", "Flashing", "Profiles", "A binding phrase and Wi-Fi settings\nfor every fleet, one tap to switch"),
    ("05_backpack", "Backpack", "Flashing", "TX, VRx, Timer and AAT Backpacks,\nflashed over Wi-Fi"),
    ("06_device_config", "Device", "Configuration", "Your device's own settings page,\nbuilt into the app"),
    ("07_dualband", "Dual-Band", "Ready", "Separate 2.4 GHz and Sub-GHz\nregulatory domains"),
    ("08_languages", "18", "Languages", "Use ELRS Mobile in your\nown language"),
]

STATUS_BAR_H = 132  # Android status bar height in the phone captures
TABLET_STATUS_BAR_H = 125  # and in the 2064x2752 tablet captures


def font(path, size):
    return ImageFont.truetype(str(path), size)


def background(w, h, glow_center):
    """Vertical dark gradient with a soft teal glow behind the phone."""
    grad = Image.new("RGB", (1, h))
    for y in range(h):
        t = y / (h - 1)
        grad.putpixel((0, y), tuple(int(a + (b - a) * t) for a, b in zip(BG_TOP, BG_BOTTOM)))
    bg = grad.resize((w, h))
    glow = Image.new("L", (w, h), 0)
    cx, cy = glow_center
    r = int(w * 0.55)
    ImageDraw.Draw(glow).ellipse((cx - r, cy - r, cx + r, cy + r), fill=70)
    glow = glow.filter(ImageFilter.GaussianBlur(w * 0.18))
    return Image.composite(Image.new("RGB", (w, h), (20, 120, 100)), bg, glow)


def clean_status_bar(screen, bar_h):
    """Redraw the status bar as a plain clock, Wi-Fi and battery.

    Replaces the Android icons (and the emulator's stray ones) so the bar
    suits both stores.
    """
    screen = screen.copy()
    k = bar_h / STATUS_BAR_H
    w = screen.width
    bar = screen.getpixel((w // 2, 10))
    d = ImageDraw.Draw(screen)
    d.rectangle((0, 0, w, bar_h), fill=bar)
    d.text((110 * k, 66 * k), "9:41", font=font(SEMIBOLD, int(46 * k)), fill=WHITE, anchor="mm")
    # Wi-Fi: three arcs and a dot; battery: outlined body, fill and a nub.
    x, y = w - 220 * k, 70 * k
    for r in (30, 20, 10):
        r *= k
        d.arc((x - r, y - r, x + r, y + r), 225, 315, fill=WHITE, width=int(7 * k))
    d.ellipse((x - 5 * k, y - 3 * k, x + 5 * k, y + 7 * k), fill=WHITE)
    bx = w - 170 * k
    d.rounded_rectangle((bx, 50 * k, bx + 75 * k, 86 * k), radius=10 * k, outline=WHITE, width=int(4 * k))
    d.rounded_rectangle((bx + 6 * k, 56 * k, bx + 69 * k, 80 * k), radius=6 * k, fill=WHITE)
    d.rounded_rectangle((bx + 78 * k, 60 * k, bx + 85 * k, 76 * k), radius=3 * k, fill=WHITE)
    return screen


def tablet(screen, width):
    """Return an RGBA tablet mockup `width` px wide around `screen`."""
    bezel = int(width * 0.03)
    sw = width - 2 * bezel
    shot = screen.resize((sw, round(screen.height * sw / screen.width)), Image.LANCZOS)
    h = shot.height + 2 * bezel
    radius = int(width * 0.05)
    img = Image.new("RGBA", (width, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    d.rounded_rectangle((0, 0, width - 1, h - 1), radius=radius, fill=(22, 25, 27, 255))
    d.rounded_rectangle((0, 0, width - 1, h - 1), radius=radius, outline=(70, 78, 82, 255), width=max(3, width // 400))
    mask = Image.new("L", shot.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, sw - 1, shot.height - 1), radius=int(radius * 0.6), fill=255)
    img.paste(shot, (bezel, bezel), mask)
    r = max(4, bezel // 5)
    ImageDraw.Draw(img).ellipse((width // 2 - r, bezel // 2 - r, width // 2 + r, bezel // 2 + r), fill=(8, 9, 10, 255))
    return img


def phone(screen, width, style):
    """Return an RGBA phone mockup `width` px wide around `screen`."""
    bezel = int(width * 0.028)
    sw = width - 2 * bezel
    shot = screen.resize((sw, round(screen.height * sw / screen.width)), Image.LANCZOS)
    h = shot.height + 2 * bezel
    radius = int(width * 0.13)
    img = Image.new("RGBA", (width, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    d.rounded_rectangle((0, 0, width - 1, h - 1), radius=radius, fill=(22, 25, 27, 255))
    d.rounded_rectangle((0, 0, width - 1, h - 1), radius=radius, outline=(70, 78, 82, 255), width=max(3, width // 300))
    mask = Image.new("L", shot.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, sw - 1, shot.height - 1), radius=radius - bezel, fill=255)
    img.paste(shot, (bezel, bezel), mask)
    d = ImageDraw.Draw(img)
    scale = sw / screen.width
    if style == "ios":
        iw, ih = int(sw * 0.30), int(STATUS_BAR_H * scale * 0.62)
        cx, top = width // 2, bezel + int(STATUS_BAR_H * scale * 0.2)
        d.rounded_rectangle((cx - iw // 2, top, cx + iw // 2, top + ih), radius=ih // 2, fill=(0, 0, 0, 255))
    else:
        r = int(STATUS_BAR_H * scale * 0.18)
        cx, cy = width // 2, bezel + int(STATUS_BAR_H * scale * 0.5)
        d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=(0, 0, 0, 255))
    return img


def glow_layer(size, mockup, pos, spread):
    """Teal glow following the phone's outline."""
    alpha = Image.new("L", size, 0)
    alpha.paste(mockup.getchannel("A"), pos)
    alpha = alpha.filter(ImageFilter.GaussianBlur(spread))
    alpha = alpha.point(lambda v: min(255, int(v * 1.4)))
    layer = Image.new("RGBA", size, TEAL + (0,))
    layer.putalpha(alpha.point(lambda v: v * 150 // 255))
    return layer


def headline(draw, w, y, teal, white, size):
    f = font(BOLD, size)
    while draw.textlength(f"{teal} {white}", font=f) > w * 0.88:
        size -= 2
        f = font(BOLD, size)
    space = draw.textlength(" ", font=f)
    tw, ww = draw.textlength(teal, font=f), draw.textlength(white, font=f)
    x = (w - (tw + space + ww)) / 2
    draw.text((x, y), teal, font=f, fill=TEAL, anchor="ls")
    draw.text((x + tw + space, y), white, font=f, fill=WHITE, anchor="ls")


def compose(raw, teal, white, subtitle, w, h, style):
    screen = Image.open(raw).convert("RGB")
    if style == "tablet":
        screen = clean_status_bar(screen, TABLET_STATUS_BAR_H)
        pw = int(w * 0.86)
        mockup = tablet(screen, pw)
        # Centre in the space under the text; run off the bottom if it can't fit.
        text_bottom = int(h * 0.205)
        top = max(text_bottom, text_bottom + (h - text_bottom - mockup.height) // 2)
    else:
        if style == "ios":
            screen = clean_status_bar(screen, STATUS_BAR_H)
        pw = int(w * 0.78)
        top = int(h * 0.215)
        mockup = phone(screen, pw, style)
    pos = ((w - pw) // 2, top)
    img = background(w, h, (w // 2, int(h * 0.62))).convert("RGBA")
    img.alpha_composite(glow_layer((w, h), mockup, pos, int(w * 0.035)))
    img.alpha_composite(mockup, pos)
    d = ImageDraw.Draw(img)
    # Size text from a 9:16 width so squarer canvases (iPad) don't get huge text.
    base = min(w, h * 9 / 16)
    headline(d, w, int(h * 0.098), teal, white, int(base * 0.085))
    d.multiline_text((w / 2, int(h * 0.125)), subtitle, font=font(MEDIUM, int(base * 0.037)),
                     fill=MUTED, anchor="ma", align="center", spacing=int(base * 0.014))
    return img.convert("RGB")


def feature_graphic():
    w, h = 1024, 500
    img = background(w, h, (760, 330)).convert("RGBA")
    screen = Image.open(RAW / "01_dashboard.png").convert("RGB")
    pw = 300
    mockup = phone(screen, pw, "android")
    pos = (w - pw - 90, 70)
    img.alpha_composite(glow_layer((w, h), mockup, pos, 14))
    img.alpha_composite(mockup, pos)
    icon = Image.open(ICON).convert("RGBA").resize((96, 96), Image.LANCZOS)
    m = Image.new("L", icon.size, 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, 95, 95), radius=22, fill=255)
    icon.putalpha(ImageChops.multiply(icon.getchannel("A"), m))
    img.alpha_composite(icon, (70, 110))
    d = ImageDraw.Draw(img)
    d.text((70, 280), "ELRS", font=font(BOLD, 64), fill=TEAL, anchor="ls")
    d.text((70 + d.textlength("ELRS ", font=font(BOLD, 64)), 280), "Mobile", font=font(BOLD, 64), fill=WHITE, anchor="ls")
    d.multiline_text((72, 312), "Flash and configure ExpressLRS\nover Wi-Fi, even offline",
                     font=font(MEDIUM, 28), fill=MUTED, spacing=10)
    return img.convert("RGB")


def ax12_device(scale):
    """The AX12 photo, cut out of its white background, with the app on screen."""
    photo = Image.open(AX12_PHOTO).convert("RGB")
    photo = photo.resize((photo.width * scale, photo.height * scale), Image.LANCZOS)
    # Background: flood-fill the near-white surround from the corners.
    near_white = photo.convert("L").point(lambda v: 255 if v > 238 else 0)
    fill = near_white.copy()
    for corner in ((0, 0), (fill.width - 1, 0), (0, fill.height - 1), (fill.width - 1, fill.height - 1)):
        ImageDraw.floodfill(fill, corner, 128)
    alpha = fill.point(lambda v: 0 if v == 128 else 255)
    # Pull the edge in a little so no white fringe from the photo shows.
    alpha = alpha.filter(ImageFilter.MinFilter(2 * scale + 1)).filter(ImageFilter.GaussianBlur(scale))
    device = photo.convert("RGBA")
    device.putalpha(alpha)
    x0, y0, x1, y1 = (v * scale for v in AX12_DISPLAY)
    screen = Image.open(AX12_SCREEN).convert("RGB").resize((x1 - x0, y1 - y0), Image.LANCZOS)
    device.paste(screen, (x0, y0))
    return device.crop(device.getbbox())


def ax12_store_image(w, h, teal, white, subtitle):
    device = ax12_device(3)
    dw = int(w * 0.9)
    device = device.resize((dw, round(device.height * dw / device.width)), Image.LANCZOS)
    img = background(w, h, (w // 2, int(h * 0.6))).convert("RGBA")
    base = min(w, h * 9 / 16)
    pos = ((w - dw) // 2, int(h * 0.24) + (int(h * 0.76) - device.height) // 2)
    img.alpha_composite(glow_layer((w, h), device, pos, int(w * 0.03)))
    img.alpha_composite(device, pos)
    d = ImageDraw.Draw(img)
    headline(d, w, int(h * 0.098), teal, white, int(base * 0.085))
    d.multiline_text((w / 2, int(h * 0.125)), subtitle, font=font(MEDIUM, int(base * 0.037)),
                     fill=MUTED, anchor="ma", align="center", spacing=int(base * 0.014))
    return img.convert("RGB")


def ax12_banner(w, h):
    """Landscape image for the website or social posts."""
    device = ax12_device(3)
    dh = int(h * 0.9)
    device = device.resize((round(device.width * dh / device.height), dh), Image.LANCZOS)
    img = background(w, h, (int(w * 0.68), h // 2)).convert("RGBA")
    pos = (int(w * 0.68) - device.width // 2, (h - dh) // 2)
    img.alpha_composite(glow_layer((w, h), device, pos, int(h * 0.03)))
    img.alpha_composite(device, pos)
    d = ImageDraw.Draw(img)
    x = int(w * 0.07)
    f = font(BOLD, int(h * 0.085))
    d.text((x, int(h * 0.44)), "ELRS", font=f, fill=TEAL, anchor="ls")
    d.text((x + d.textlength("ELRS ", font=f), int(h * 0.44)), "Mobile", font=f, fill=WHITE, anchor="ls")
    d.multiline_text((x, int(h * 0.48)), "On the RadioMaster AX12", font=font(MEDIUM, int(h * 0.045)),
                     fill=MUTED, spacing=int(h * 0.015))
    return img.convert("RGB")


def website_images():
    """Transparent mockups for the landing page: phones and the AX12."""
    OUT_WEB.mkdir(parents=True, exist_ok=True)
    for name, out in WEB_SCREENS.items():
        screen = clean_status_bar(Image.open(RAW / f"{name}.png").convert("RGB"), STATUS_BAR_H)
        mockup = phone(screen, 600, "ios")
        mockup = mockup.resize((round(mockup.width * WEB_HEIGHT / mockup.height), WEB_HEIGHT), Image.LANCZOS)
        mockup.save(OUT_WEB / f"{out}.png", optimize=True)
    if AX12_PHOTO.exists():
        device = ax12_device(2)
        device = device.resize((1000, round(device.height * 1000 / device.width)), Image.LANCZOS)
        device.save(OUT_WEB / "ax12.png", optimize=True)


def main():
    for directory in (OUT_PLAY, OUT_IPHONE, OUT_IPHONE_63, OUT_PLAY_TABLET, OUT_IPAD, OUT_FEATURE):
        directory.mkdir(parents=True, exist_ok=True)
    for i, (name, teal, white, subtitle) in enumerate(SCREENS, start=1):
        raw = RAW / f"{name}.png"
        slug = f"{i:02}_{name.split('_', 1)[1]}"
        compose(raw, teal, white, subtitle, 2160, 3840, "android").save(OUT_PLAY / f"gplay_phone_{slug}.png", optimize=True)
        compose(raw, teal, white, subtitle, 1260, 2736, "ios").save(OUT_IPHONE / f"appstore_iphone69_{slug}.png", optimize=True)
        compose(raw, teal, white, subtitle, 1206, 2622, "ios").save(OUT_IPHONE_63 / f"appstore_iphone63_{slug}.png", optimize=True)
        tab = RAW_TABLET / f"{name}.png"
        if i != PLAY_TABLET_AX12_SLOT:
            compose(tab, teal, white, subtitle, 2160, 3840, "tablet").save(OUT_PLAY_TABLET / f"gplay_tablet_{slug}.png", optimize=True)
        compose(tab, teal, white, subtitle, 2064, 2752, "tablet").save(OUT_IPAD / f"appstore_ipad13_{slug}.png", optimize=True)
        print(f"{i:02} {teal} {white}")
    feature_graphic().save(OUT_FEATURE / "gplay_feature_graphic_1024x500.png", optimize=True)
    print("feature graphic")
    if AX12_PHOTO.exists():
        OUT_AX12.mkdir(parents=True, exist_ok=True)
        ax12 = ax12_store_image(2160, 3840, "Flash From", "Your Radio", "ELRS Mobile on the\nRadioMaster AX12")
        ax12.save(OUT_AX12 / "ax12_2160x3840.png", optimize=True)
        ax12.save(OUT_PLAY_TABLET / f"gplay_tablet_{PLAY_TABLET_AX12_SLOT:02}_ax12.png", optimize=True)
        ax12_banner(1920, 1080).save(OUT_AX12 / "ax12_1920x1080.png", optimize=True)
        print("AX12 mockups")
    website_images()
    print("website images")


if __name__ == "__main__":
    main()
