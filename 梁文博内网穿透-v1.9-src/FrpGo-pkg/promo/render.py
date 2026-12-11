"""FrpGo 宣传片渲染工具：横屏 1920x1080"""
from PIL import Image, ImageDraw, ImageFont, ImageFilter
import numpy as np

W, H = 1920, 1080
FONT = "/usr/share/fonts/truetype/wqy/wqy-microhei.ttc"
CYAN = (87, 199, 240)
WHITE = (240, 246, 252)
MUTED = (150, 170, 192)
DARK = (12, 23, 38)

_fcache = {}
def F(size):
    if size not in _fcache:
        _fcache[size] = ImageFont.truetype(FONT, size)
    return _fcache[size]

def background(phase=0.0):
    """径向渐变底 + 缓慢移动的光斑"""
    y = np.linspace(0, 1, H)[:, None]
    x = np.linspace(0, 1, W)[None, :]
    base = np.zeros((H, W, 3), dtype=np.float32)
    top = np.array([8, 17, 31], dtype=np.float32)
    bot = np.array([15, 34, 56], dtype=np.float32)
    t = (y * 0.9 + 0.05)
    for c in range(3):
        base[:, :, c] = top[c] * (1 - t) + bot[c] * t
    cx = 0.32 + 0.05 * np.sin(phase * 2 * np.pi)
    cy = 0.42
    r = np.sqrt(((x - cx) * 1.0) ** 2 + ((y - cy) * 0.8) ** 2)
    glow = np.clip(1.0 - r / 0.55, 0, 1) ** 2 * 0.45
    for c, v in enumerate((40, 90, 130)):
        base[:, :, c] += glow * v
    base = np.clip(base, 0, 255).astype(np.uint8)
    return Image.fromarray(base)

def round_rect(im, box, radius, fill=None, outline=None, width=0):
    d = ImageDraw.Draw(im)
    d.rounded_rectangle(box, radius=radius, fill=fill, outline=outline, width=width)
    return im

def phone_frame(shot_path, height, x, y, tilt=0.0):
    """把竖屏截图装进手机框，带边框与阴影"""
    shot = Image.open(shot_path).convert("RGB")
    w = int(height * shot.size[0] / shot.size[1])
    shot = shot.resize((w, height), Image.LANCZOS)
    bez = 12
    ow, oh = w + bez * 2, height + bez * 2
    frame = Image.new("RGBA", (ow + 80, oh + 80), (0, 0, 0, 0))
    fd = ImageDraw.Draw(frame)
    # 阴影
    shadow = Image.new("RGBA", frame.size, (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        [40, 48, 40 + ow, 48 + oh], radius=54, fill=(0, 0, 0, 160))
    shadow = shadow.filter(ImageFilter.GaussianBlur(22))
    frame = Image.alpha_composite(frame, shadow)
    fd = ImageDraw.Draw(frame)
    fd.rounded_rectangle([40, 40, 40 + ow, 40 + oh], radius=46, fill=(24, 38, 56))
    fd.rounded_rectangle([40 + bez, 40 + bez, 40 + ow - bez, 40 + oh - bez],
                         radius=36, fill=(0, 0, 0))
    mask = Image.new("L", (w, height), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, w, height], radius=36, fill=255)
    frame.paste(shot, (40 + bez, 40 + bez), mask)
    if tilt:
        frame = frame.rotate(tilt, resample=Image.BICUBIC, expand=True)
    return frame

def put(im, xy, text, size, color=WHITE, bold=False, anchor="la"):
    d = ImageDraw.Draw(im)
    f = F(size)
    d.text(xy, text, font=f, fill=color, anchor=anchor,
           stroke_width=(2 if bold else 0), stroke_fill=color)
    return im

def caption_bar(im, text):
    d = ImageDraw.Draw(im)
    f = F(26)
    w = d.textlength(text, font=f)
    x, y = 96, H - 96
    d.rounded_rectangle([x - 16, y - 14, x + w + 16, y + 34], radius=14,
                        fill=(255, 255, 255, 18))
    put(im, (x, y - 2), text, 26, MUTED)
    return im

def progress(im, p, color=CYAN):
    d = ImageDraw.Draw(im)
    d.rectangle([0, H - 6, int(W * p), H - 1], fill=color)
    return im

def chip(im, box, radius, fill=None, outline=None, width=2):
    """半透明色块（在 RGBA 层上画好再合成，避免 fill 变成实色）"""
    layer = Image.new("RGBA", im.size, (0, 0, 0, 0))
    ImageDraw.Draw(layer).rounded_rectangle(box, radius=radius, fill=fill,
                                            outline=outline, width=width)
    im.alpha_composite(layer) if im.mode == "RGBA" else im.paste(
        Image.alpha_composite(im.convert("RGBA"), layer).convert("RGB"), (0, 0))
    return im
