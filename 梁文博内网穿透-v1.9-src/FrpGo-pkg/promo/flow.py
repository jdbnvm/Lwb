"""流程动画：节点 + 路径 + 流动的数据包"""
import sys; sys.path.insert(0, "/root/workspace/frpgo/promo")
from render import *
from PIL import Image, ImageDraw
import math

def bez(p0, p1, p2, p3, t):
    mt = 1 - t
    x = mt**3*p0[0] + 3*mt*mt*t*p1[0] + 3*mt*t*t*p2[0] + t**3*p3[0]
    y = mt**3*p0[1] + 3*mt*mt*t*p1[1] + 3*mt*t*t*p2[1] + t**3*p3[1]
    return x, y

def node(im, x, y, w, h, title, sub, accent=CYAN, glow=0.0, icon=None):
    """圆角节点卡片"""
    layer = Image.new("RGBA", im.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    if glow > 0:
        d.rounded_rectangle([x-6, y-6, x+w+6, y+h+6], radius=26,
                            fill=(accent[0], accent[1], accent[2], int(60*glow)))
    d.rounded_rectangle([x, y, x+w, y+h], radius=20,
                        fill=(18, 34, 54, 245), outline=(accent[0], accent[1], accent[2], 180), width=2)
    im.alpha_composite(layer)
    d = ImageDraw.Draw(im)
    if icon:
        d.ellipse([x+18, y+h//2-14, x+18+28, y+h//2+14], fill=accent)
    tx = x + (56 if icon else 24)
    d.text((tx, y + h//2 - 26), title, font=F(27), fill=WHITE)
    d.text((tx, y + h//2 + 4), sub, font=F(19), fill=MUTED)

def packets(im, path, t, n=5, color=CYAN, r=7):
    d = ImageDraw.Draw(im, "RGBA")
    for i in range(n):
        p = (t + i / n) % 1.0
        x, y = bez(*path, p)
        a = int(255 * (0.35 + 0.65 * math.sin(p * math.pi)))
        d.ellipse([x-r, y-r, x+r, y+r], fill=(color[0], color[1], color[2], a))

def draw_principle(t):
    """t: 0..1 动画进度（循环内的相位）"""
    im = background(0.2 + 0.1*math.sin(t*2*math.pi)).convert("RGBA")
    d = ImageDraw.Draw(im)
    # 标题
    d.text((120, 90), "原理：一条出站连接，反向打通", font=F(44), fill=WHITE)
    d.text((120, 152), "手机主动连出去，外面的人顺着这条连接进来", font=F(26), fill=MUTED)

    ny = 400
    nodes = [
        (100, "手机上的服务", "127.0.0.1:8080"),
        (740, "FrpGo 隧道内核", "frpc / cloudflared"),
        (1380, "公网入口", "https://xxx…"),
    ]
    for i, (x, title, sub) in enumerate(nodes):
        bright = 0.5 + 0.5*math.sin((t*2*math.pi) - i*1.1)
        node(im, x, ny, 360, 164, title, sub, glow=max(0, bright))

    # 路径 1：手机 -> 隧道
    p1 = ((100+360, ny+82), (560, ny+46), (620, ny+118), (740, ny+82))
    # 路径 2：隧道 -> 公网
    p2 = ((740+360, ny+82), (1200, ny+46), (1260, ny+118), (1380, ny+82))
    for p, ph in ((p1, 0.0), (p2, 0.35)):
        # 虚线底
        for k in range(28):
            q = k / 28
            x, y = bez(*p, q)
            d.ellipse([x-2, y-2, x+2, y+2], fill=(120, 150, 180, 90))
        packets(im, p, t + ph)

    # 说明
    d.text((100, 680), "· 只要手机能上网，就能建立隧道", font=F(28), fill=MUTED)
    d.text((100, 732), "· 不需要改路由器，不需要公网 IP", font=F(28), fill=MUTED)
    d.text((100, 784), "· 断线自动重连，地址会变", font=F(28), fill=MUTED)
    return im.convert("RGB")

if __name__ == "__main__":
    draw_principle(0.15).save("/root/workspace/frpgo/promo/flow-still.png")
    print("still ok")


def draw_steps(t):
    """使用流程：五步依次点亮"""
    im = background(0.35 + 0.1*math.sin(t*2*math.pi)).convert("RGBA")
    d = ImageDraw.Draw(im)
    d.text((120, 110), "三步拿到公网地址", font=F(44), fill=WHITE)
    d.text((120, 172), "填地址 → 生成 → 复制发给朋友", font=F(26), fill=MUTED)

    steps = [("1", "填本地地址", "http://127.0.0.1:8080"),
             ("2", "点「生成」", "向 Cloudflare 申请"),
             ("3", "拿到 https", "xxx.trycloudflare.com"),
             ("4", "复制并发给朋友", "一条链接即可"),
             ("5", "对方打开", "看到你的页面")]
    n = len(steps)
    y = 470
    gap = (1920 - 200 - n * 250) // (n - 1)
    active = t * n  # 进度：0..n

    # 连接线
    for i in range(n - 1):
        x1 = 100 + i * (250 + gap)
        x2 = x1 + 250
        cy = y + 72
        d.line([x2 + 24, cy, x2 + gap - 24, cy], fill=(90, 120, 150), width=3)
        done = min(1.0, max(0.0, active - i))
        if done > 0:
            d.line([x2 + 24, cy, x2 + 24 + (gap - 48) * done, cy], fill=CYAN, width=4)

    for i, (num, title, sub) in enumerate(steps):
        x = 100 + i * (250 + gap)
        lit = min(1.0, max(0.0, active - i))
        accent = CYAN if lit > 0.05 else (110, 130, 150)
        layer = Image.new("RGBA", im.size, (0, 0, 0, 0))
        dl = ImageDraw.Draw(layer)
        dl.rounded_rectangle([x, y, x + 250, y + 144], radius=18,
                             fill=(18, 34, 54, 245),
                             outline=(accent[0], accent[1], accent[2], int(120 + 120 * lit)), width=2)
        if lit > 0.05:
            dl.ellipse([x + 18, y + 18, x + 54, y + 54], fill=(accent[0], accent[1], accent[2], int(255 * lit)))
        im.alpha_composite(layer)
        d = ImageDraw.Draw(im)
        d.text((x + 26, y + 22), num, font=F(22), fill=(6, 26, 40) if lit > 0.05 else accent)
        d.text((x + 24, y + 66), title, font=F(25), fill=WHITE if lit > 0.05 else MUTED)
        d.text((x + 24, y + 104), sub, font=F(16), fill=MUTED)
    return im.convert("RGB")

if __name__ == "__main__" and len(sys.argv) > 1:
    pass
