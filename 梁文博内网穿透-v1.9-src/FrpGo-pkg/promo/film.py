"""FrpGo 宣传片：58 秒 / 1920x1080 / 30fps"""
import sys, math
sys.path.insert(0, "/root/workspace/frpgo/promo")
from render import background, put, F, phone_frame, W, H, CYAN, WHITE, MUTED
from flow import bez
from PIL import Image, ImageDraw, ImageFilter

FPS = 30
SHOTS = "/sdcard/Download/DSH-Go/"
FADE = 0.45  # 场景交叉淡化时长（秒）

def ease_out(t): t = max(0.0, min(1.0, t)); return 1 - (1 - t) ** 3
def ease_io(t):
    t = max(0.0, min(1.0, t))
    return 4 * t ** 3 if t < 0.5 else 1 - ((-2 * t + 2) ** 3) / 2
def clamp01(t): return max(0.0, min(1.0, t))
def win(p, a, b):  # 在 [a,b] 内的归一进度
    return clamp01((p - a) / max(1e-6, b - a))

def layer(im):
    return Image.new("RGBA", im.size, (0, 0, 0, 0))

def text(im, xy, s, size, color=WHITE, a=1.0, bold=False, anchor="la"):
    if a <= 0.01 or not s: return
    L = layer(im); d = ImageDraw.Draw(L)
    c = (color[0], color[1], color[2], int(255 * clamp01(a)))
    d.text(xy, s, font=F(size), fill=c, anchor=anchor,
           stroke_width=2 if bold else 0, stroke_fill=c)
    im.alpha_composite(L)

def chipbox(im, box, radius=18, fill=(87,199,240,26), outline=(87,199,240,120), a=1.0):
    if a <= 0.01: return
    L = layer(im); d = ImageDraw.Draw(L)
    f = tuple(int(v) for v in fill[:3]) + (int(fill[3] * a),) if len(fill) == 4 else fill
    o = tuple(int(v) for v in outline[:3]) + (int(outline[3] * a),) if len(outline) == 4 else outline
    d.rounded_rectangle(box, radius=radius, fill=f, outline=o, width=2)
    im.alpha_composite(L)

def paste_alpha(im, sub, pos, a=1.0):
    if a <= 0.01: return
    s = sub
    if a < 0.99:
        s = sub.copy()
        s.putalpha(s.split()[3].point(lambda v: int(v * a)))
    im.alpha_composite(s, pos) if a < 0.99 else im.alpha_composite(sub, pos) if s.mode == "RGBA" else im.paste(s, pos, s)

def base(phase=0.0):
    return background(phase).convert("RGBA")

# ---------------- S1 开场 ----------------
ICON = Image.open("/root/workspace/frpgo/promo/icon.png").convert("RGB").resize((300, 300), Image.LANCZOS)
ICON_RGBA = Image.new("RGBA", (340, 340), (0, 0, 0, 0))
_m = Image.new("L", (300, 300), 0)
ImageDraw.Draw(_m).ellipse([0, 0, 300, 300], fill=255)
ICON_RGBA.paste(ICON, (20, 20), _m)

def s1(p):
    im = base(0.1 + 0.05 * p)
    qs = ["没有公网 IP？", "朋友连不上你的服务？", "端口映射还得进路由器？"]
    out = clamp01((p - 0.62) / 0.18)  # 问题淡出
    for i, q in enumerate(qs):
        a = win(p, 0.04 + i * 0.13, 0.10 + i * 0.13) * (1 - out)
        text(im, (300, 340 + i * 96), q, 58, WHITE, a, bold=True)
    # 图标浮现
    ap = win(p, 0.66, 0.86)
    if ap > 0:
        sc = 0.82 + 0.18 * ease_out(ap)
        sz = int(340 * sc)
        ic = ICON_RGBA.resize((sz, sz), Image.LANCZOS)
        paste_alpha(im, ic, (W // 2 - sz // 2, 250 - (sz - 340) // 2), ease_io(ap))
        text(im, (W // 2, 640), "FrpGo", 86, WHITE, ease_io(ap), bold=True, anchor="ma")
        text(im, (W // 2, 746), "内网穿透 · 两种模式", 34, MUTED, ease_io(clamp01((ap - 0.3) / 0.7)), anchor="ma")
    return im

# ---------------- S2 快速隧道 ----------------
def shot_h(path, height):
    im = Image.open(SHOTS + path).convert("RGB")
    w = int(height * im.size[0] / im.size[1])
    return im.resize((w, height), Image.LANCZOS)

def s2(p):
    im = base(0.15 + 0.05 * p)
    slide = ease_out(clamp01(p / 0.32))
    ph = phone_frame(SHOTS + "02-quick-online.jpg", 820, 0, 0)
    x = int(-480 + (120 + 480) * slide)
    paste_alpha(im, ph, (x, 110), 1.0)
    a1 = win(p, 0.16, 0.34)
    text(im, (700, 250), "快速隧道 · 免费免注册", 34, CYAN, a1, bold=True)
    text(im, (700, 318), "不用买服务器", 74, WHITE, win(p, 0.22, 0.40), bold=True)
    text(im, (700, 408), "不用域名，不用账号", 74, WHITE, win(p, 0.30, 0.48), bold=True)
    text(im, (700, 540), "填一个本地地址，点一下，", 32, MUTED, win(p, 0.40, 0.56))
    text(im, (700, 586), "就拿到属于你的公网 https 入口。", 32, MUTED, win(p, 0.46, 0.62))
    ac = win(p, 0.58, 0.76)
    chipbox(im, [700, 690, 1700, 786], 18, fill=(87,199,240,30), outline=(87,199,240,130), a=ac)
    text(im, (726, 716), "https://quiet-river-1234.trycloudflare.com", 28, (190,232,250), ac)
    text(im, (726, 752), "复制发给朋友即可打开", 20, MUTED, ac)
    return im

# ---------------- S3 原理流程（卡片淡入淡出） ----------------
def s3(p):
    im = base(0.25 + 0.08 * math.sin(p * math.pi))
    text(im, (120, 92), "原理：一条出站连接，反向打通", 46, WHITE, win(p, 0.0, 0.12), bold=True)
    text(im, (120, 158), "手机主动连出去，外面的人顺着这条连接进来", 27, MUTED, win(p, 0.04, 0.18))
    ny = 420
    nodes = [(100, "手机上的服务", "127.0.0.1:8080"),
             (740, "FrpGo 隧道内核", "frpc / cloudflared"),
             (1380, "公网入口", "https://xxx…")]
    for i, (x, t1, t2) in enumerate(nodes):
        a = win(p, 0.06 + i * 0.11, 0.20 + i * 0.11)
        dy = int(30 * (1 - ease_out(a)))
        gl = max(0.0, 0.35 + 0.35 * math.sin(p * 6 + i))
        L = layer(im); d = ImageDraw.Draw(L)
        d.rounded_rectangle([x-6, ny-6+dy, x+366, ny+178+dy], radius=26,
                            fill=(87,199,240, int(55*gl*a)))
        d.rounded_rectangle([x, ny+dy, x+360, ny+172+dy], radius=20,
                            fill=(18,34,54,int(245*a)), outline=(87,199,240,int(170*a)), width=2)
        d.ellipse([x+24, ny+34+dy, x+24+52, ny+34+52+dy], fill=(87,199,240,int(40*a)))
        d.ellipse([x+42, ny+52+dy, x+42+16, ny+52+16+dy], fill=(87,199,240,int(255*a)))
        d.text((x+96, ny+40+dy), t1, font=F(31), fill=(240,246,252,int(255*a)))
        d.text((x+96, ny+88+dy), t2, font=F(20), fill=(150,170,192,int(255*a)))
        im.alpha_composite(L)

    pa = win(p, 0.30, 0.5)
    if pa > 0:
        d = ImageDraw.Draw(im, "RGBA")
        for (p0, ph) in (((100+360, ny+86), 0.0), ((740+360, ny+86), 0.4)):
            ctrl = ((p0[0], ny+86), (p0[0]+200, ny+50), (p0[0]+260, ny+122), (p0[0]+280, ny+86))
            for k in range(26):
                q = k / 26
                x, y = bez(*ctrl, q)
                d.ellipse([x-2, y-2, x+2, y+2], fill=(120,150,180, int(90*pa)))
            for j in range(5):
                q = (p * 1.1 + j / 5 + ph) % 1.0
                x, y = bez(*ctrl, q)
                aa = int(255 * pa * (0.4 + 0.6 * math.sin(q * math.pi)))
                d.ellipse([x-7, y-7, x+7, y+7], fill=(87,199,240, aa))

    for i, s in enumerate(["只要手机能上网，就能建立隧道",
                           "不需要改路由器，也不需要公网 IP",
                           "断线自动重连，地址会变"]):
        text(im, (100, 690 + i * 54), "· " + s, 28, MUTED, win(p, 0.42 + i*0.07, 0.58 + i*0.07))
    return im

# ---------------- S4 使用流程 ----------------
def s4(p):
    im = base(0.32 + 0.06 * math.sin(p * math.pi))
    text(im, (120, 104), "三步拿到公网地址", 44, WHITE, win(p, 0, 0.1))
    text(im, (120, 166), "填地址 → 生成 → 复制发给朋友", 26, MUTED, win(p, 0.03, 0.14))
    steps = [("1","填本地地址","http://127.0.0.1:8080"),
             ("2","点「生成」","向 Cloudflare 申请"),
             ("3","拿到 https","xxx.trycloudflare.com"),
             ("4","复制并分享","一条链接即可"),
             ("5","对方打开","看到你的页面")]
    n = len(steps); y = 470
    gap = (W - 200 - n * 250) // (n - 1)
    active = p * (n + 0.6)
    d0 = ImageDraw.Draw(im, "RGBA")
    for i in range(n - 1):
        x1 = 100 + i * (250 + gap) + 250 + 24
        x2 = x1 + gap - 48
        cy = y + 72
        d0.line([x1, cy, x2, cy], fill=(90,120,150,120), width=3)
        done = clamp01(active - i - 1)
        if done > 0:
            d0.line([x1, cy, x1 + (x2-x1) * done, cy], fill=(87,199,240,255), width=4)
    for i, (num, title, sub) in enumerate(steps):
        x = 100 + i * (250 + gap)
        a_in = win(p, i*0.10, i*0.10 + 0.16)          # 淡入
        lit = clamp01(active - i)                      # 点亮程度
        a_out = 1 - 0.35 * clamp01((active - i - 1) / 0.8)  # 完成后略微淡出
        a = a_in * a_out
        dy = int(40 * (1 - ease_out(a_in)))
        L = layer(im); dl = ImageDraw.Draw(L)
        acc = (87,199,240) if lit > 0.05 else (110,130,150)
        dl.rounded_rectangle([x, y+dy, x+250, y+144+dy], radius=18, fill=(18,34,54, int(245*a)),
                             outline=acc + (int((120+120*lit)*a),), width=2)
        if lit > 0.05:
            dl.ellipse([x+18, y+18+dy, x+54, y+54+dy], fill=acc + (int(255*lit*a),))
        im.alpha_composite(L)
        text(im, (x+26, y+22+dy), num, 22, (6,26,40) if lit > 0.05 else acc, a)
        text(im, (x+24, y+66+dy), title, 25, WHITE if lit > 0.05 else MUTED, a)
        text(im, (x+24, y+104+dy), sub, 16, MUTED, a)
    text(im, (960, 700), "整个过程不需要服务器、域名或注册", 26, MUTED, win(p, 0.6, 0.8), anchor="ma")
    return im

# ---------------- S5 frp 模式 ----------------
def s5(p):
    im = base(0.42 + 0.05 * math.sin(p * math.pi))
    # 两张截图交叉切换
    ph4 = phone_frame(SHOTS + "04-tunnel-edit.jpg", 760, 0, 0)
    ph5 = phone_frame(SHOTS + "05-server.jpg", 760, 0, 0)
    if p < 0.5:
        a = 1.0; b = 0.0; sc = 1.0
    else:
        b = ease_io(win(p, 0.5, 0.62)); a = 1 - b; sc = 1 + 0.01 * b
    slide = ease_out(clamp01(p / 0.25))
    x = int(-520 + (140 + 520) * slide)
    if a > 0.02: paste_alpha(im, ph4, (x, 150), a)
    if b > 0.02: paste_alpha(im, ph5, (x, 150), b)
    text(im, (740, 230), "frp 模式 · 自己要一台服务端", 32, CYAN, win(p, 0.12, 0.3), bold=True)
    text(im, (740, 300), "TCP / UDP 全支持", 72, WHITE, win(p, 0.2, 0.38), bold=True)
    for i, s in enumerate(["游戏联机 · SSH · 数据库都能跑",
                           "连你自己的 frps，或免费服务商的节点",
                           "保存成节点，下次点一下就切换"]):
        text(im, (740, 440 + i*56), "· " + s, 30, MUTED, win(p, 0.34 + i*0.08, 0.5 + i*0.08))
    ac = win(p, 0.6, 0.78)
    for i, (label, col) in enumerate((("TCP", (21,101,192)), ("UDP", (224,123,0)))):
        bx = 740 + i * 150
        chipbox(im, [bx, 640, bx + 120, 700], 14, fill=col + (36,), outline=col + (150,), a=ac)
        text(im, (bx + 24, 656), label, 24, col, ac, bold=True)
    return im

# ---------------- S6 细节三卡 ----------------
def s6(p):
    im = base(0.5 + 0.05 * math.sin(p * math.pi))
    text(im, (960, 96), "细节都在明处", 46, WHITE, win(p, 0, 0.1), bold=True, anchor="ma")
    cards = [("06-logs.jpg", "实时日志", "连接状态一眼看清"),
             ("07-keepalive.jpg", "后台保活", "前台服务 · 唤醒锁 · 开机自启"),
             ("08-help.jpg", "内置说明", "常见问题与实现原理")]
    cw, ch = 470, 720
    gap = (W - 3 * cw - 200) // 2
    for i, (fn, title, sub) in enumerate(cards):
        a = win(p, 0.05 + i * 0.11, 0.22 + i * 0.11)
        dy = int(56 * (1 - ease_out(a)))
        x = 100 + i * (cw + gap)
        y = 240 + dy
        iw = cw - 24
        shot = Image.open(SHOTS + fn).convert("RGB")
        ih = int(iw * shot.size[1] / shot.size[0])
        shot = shot.resize((iw, ih), Image.LANCZOS)
        vis_h = min(ih, ch - 132)
        shot = shot.crop((0, 0, iw, vis_h))
        L = layer(im); dl = ImageDraw.Draw(L)
        dl.rounded_rectangle([x, y, x+cw, y+ch], radius=20, fill=(18,34,54,int(245*a)),
                             outline=(87,199,240,int(95*a)), width=2)
        im.alpha_composite(L)
        if a > 0.02:
            s2_ = shot.convert("RGBA")
            m = Image.new("L", s2_.size, 0)
            ImageDraw.Draw(m).rounded_rectangle([0,0,iw-1,vis_h-1], radius=12, fill=255)
            s2_.putalpha(m)
            s2_.putalpha(s2_.split()[3].point(lambda v: int(v * a)))
            im.alpha_composite(s2_, (x+12, y+12))
        text(im, (x+18, y+ch-86), title, 30, WHITE, a, bold=True)
        text(im, (x+18, y+ch-44), sub, 18, MUTED, a)
    return im

# ---------------- S7 悬浮窗 ----------------
def s7(p):
    im = base(0.6 + 0.05 * math.sin(p * math.pi))
    text(im, (110, 300), "悬浮窗", 60, WHITE, win(p, 0, 0.12), bold=True)
    text(im, (110, 380), "后台常驻", 60, CYAN, win(p, 0.06, 0.2), bold=True)
    for i, s in enumerate(["熄屏也不断，状态一眼可见",
                           "8 秒无操作自动收起贴边",
                           "点一下再展开"]):
        text(im, (110, 490 + i*50), s, 30, MUTED, win(p, 0.16 + i*0.06, 0.3 + i*0.06))

    # 展开态：把黑底滤掉，只留悬浮胶囊
    if p < 0.62:
        a = 1 - ease_io(win(p, 0.52, 0.62))
        shot = Image.open(SHOTS + "09-overlay.jpg").convert("RGB")
        sw = 980; sh = int(sw * shot.size[1] / shot.size[0])
        shot = shot.resize((sw, sh), Image.LANCZOS)
        mod = Image.eval(shot, lambda v: v)
        from PIL import ImageChops
        bgpart = im.crop((760, 330, 760 + sw, 330 + sh)).convert("RGB")
        blended = ImageChops.screen(shot, bgpart)
        past = blended.convert("RGBA")
        past.putalpha(255)
        if a < 0.99:
            past.putalpha(int(255 * a))
        im.paste(past, (760, 330))

    # 收起态：小圆点贴右边
    q = win(p, 0.58, 0.74)
    if q > 0:
        dotimg = Image.open(SHOTS + "10-overlay-mini.jpg").convert("RGB")
        sc = 1.0 + 0.4 * (1 - ease_out(q))
        sz = int(90 * sc)
        dotimg = dotimg.resize((sz, sz), Image.LANCZOS)
        x = int(W - 120 - 90 + 40 * (1 - ease_out(q)))
        y = 430 + int(60 * (1 - ease_out(q)))
        L = layer(im)
        ImageDraw.Draw(L).rounded_rectangle([x-6, y-6, x+sz+6, y+sz+6], radius=sz, fill=(87,199,240,40))
        im.alpha_composite(L)
        m = Image.new("L", (sz, sz), 0); ImageDraw.Draw(m).ellipse([0,0,sz,sz], fill=255)
        im.paste(dotimg, (x, y), m)
        text(im, (W - 300, 560), "收起后贴边", 22, MUTED, q)
    return im

# ---------------- S8 片尾 + 署名 ----------------
def s8(p):
    im = base(0.7 + 0.1 * p)
    a1 = win(p, 0.0, 0.14)
    sc = 0.9 + 0.1 * ease_out(a1)
    sz = int(340 * sc)
    ic = ICON_RGBA.resize((sz, sz), Image.LANCZOS)
    paste_alpha(im, ic, (W//2 - sz//2, 120), ease_io(a1))
    text(im, (W//2, 500), "FrpGo", 78, WHITE, win(p, 0.08, 0.22), bold=True, anchor="ma")
    text(im, (W//2, 596), "两种模式 · 免费隧道零配置 · TCP/UDP 全支持", 30, MUTED,
         win(p, 0.16, 0.32), anchor="ma")

    # 署名卡片
    ca = win(p, 0.38, 0.56)
    if ca > 0:
        box = [W//2 - 470, 690, W//2 + 470, 860]
        chipbox(im, box, 20, fill=(255,255,255,14), outline=(87,199,240,70), a=ca)
        text(im, (W//2, 716), "开发环境：dsh-go（手机端 DSH）", 26, WHITE, ca, anchor="ma")
        text(im, (W//2, 762), "开发与视频生成：DeepSeek V4.1 flash", 26, CYAN, ca, anchor="ma")
        text(im, (W//2, 810), "界面、代码与这段视频都由脚本生成", 20, MUTED, win(p, 0.5, 0.66), anchor="ma")
    text(im, (W//2, 940), "FrpGo 1.9 · 安卓内网穿透客户端", 20, MUTED,
         win(p, 0.7, 0.85), anchor="ma")
    return im

SCENES = [(0.0, 5.0, s1), (5.0, 13.0, s2), (13.0, 21.0, s3),
          (21.0, 29.0, s4), (29.0, 37.0, s5), (37.0, 43.0, s6),
          (43.0, 49.0, s7), (49.0, 58.0, s8)]
TOTAL = 58.0

def frame_at(t):
    for i, (st, en, fn) in enumerate(SCENES):
        if st <= t < en:
            img = fn((t - st) / (en - st))
            if i + 1 < len(SCENES) and t > en - FADE:
                nxt = SCENES[i+1][2](0.0)
                w = ease_io((t - (en - FADE)) / FADE)
                img = Image.blend(img, nxt, w)
            return img.convert("RGB")
    return SCENES[-1][2](1.0).convert("RGB")

if __name__ == "__main__":
    import os
    if len(sys.argv) > 1 and sys.argv[1] == "stills":
        for i, t in enumerate([1.0, 4.5, 8.0, 16.0, 24.0, 32.0, 40.0, 46.0, 55.0]):
            frame_at(t).save(f"/root/workspace/frpgo/promo/still{i}_{t}.png")
        print("stills ok")
