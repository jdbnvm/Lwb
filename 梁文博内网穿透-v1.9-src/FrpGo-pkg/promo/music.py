"""按参考曲风格参数做：C 小调 / 120BPM / 低频重、高频暗 / 中段下探"""
import numpy as np, wave

SR=44100; DUR=58.0; N=int(SR*DUR); BPM=120.0
BEAT=60.0/BPM; BAR=BEAT*4
out=np.zeros(N)
rng=np.random.default_rng(404)

def note(n): return 440.0*2**((n-69)/12)
def idx(t): return int(max(0,min(DUR-0.001,t))*SR)
def add(sig,t0,amp=1.0):
    i0=idx(t0); n=min(len(sig),N-i0)
    if n>0: out[i0:i0+n]+=amp*sig[:n]
def lp(x,fc,passes=2):
    a=1-np.exp(-2*np.pi*fc/SR); y=x.copy()
    for _ in range(passes):
        z=np.empty_like(y); acc=0.0
        for i,v in enumerate(y):
            acc+=a*(v-acc); z[i]=acc
        y=z
    return y
def band(x,lo,hi): return lp(x,hi)-lp(x,lo)

def kick(amp=0.55, dur=0.35):
    n=int(dur*SR); x=np.arange(n)/SR
    f=120*np.exp(-20*x)+45
    return amp*np.sin(2*np.pi*np.cumsum(f)/SR)*np.exp(-6.5*x)*np.minimum(1,x/0.003)
def sub(f, dur, amp=0.30, attack=0.02, release=0.12):
    n=int(dur*SR); x=np.arange(n)/SR
    return amp*np.sin(2*np.pi*f*x)*np.minimum(1,x/attack)*np.exp(-1.2*x)
def snare(amp=0.18):
    n=int(0.20*SR); x=np.arange(n)/SR
    s=band(rng.uniform(-1,1,n),800,5000)*0.9+np.sin(2*np.pi*170*x)*0.35
    return amp*s*np.exp(-15*x)
def hat(amp=0.022):
    n=int(0.05*SR); x=np.arange(n)/SR
    return amp*band(rng.uniform(-1,1,n),3000,8000)*np.exp(-75*x)
def pad(freqs, dur, amp=0.07, attack=0.8, release=0.9):
    n=int(dur*SR); x=np.arange(n)/SR
    s=np.zeros(n)
    for f in freqs: s+=np.sin(2*np.pi*f*x)
    s/=len(freqs)
    return amp*s*np.clip(np.minimum(x/attack,(dur-x)/release),0,1)
def lead(midi, dur, amp=0.13):
    n=int(dur*SR); x=np.arange(n)/SR
    f=note(midi); vib=1+0.002*np.sin(2*np.pi*5.5*x)
    ph=2*np.pi*f*np.cumsum(vib)/SR
    s=np.sin(ph)+0.22*np.sin(2*ph)
    env=np.minimum(1,x/0.04)*np.exp(-1.0*x)*np.minimum(1,(dur-x)/0.2)
    return amp*s*np.clip(env,0,1)

# C 小调：Cm - Ab - Eb - Bb
PROG=[[60,63,67],[56,60,63],[63,67,70],[58,62,65]]
def chord_at(t): return PROG[int(t//BAR)%4]

# 原创主旋律（C 小调五声：C Eb F G Bb）
M1=[(72,0,1.0),(75,1,0.5),(79,1.5,0.5),(77,2,1.0),(75,3,1.0)]
M2=[(72,0,1.0),(75,1,0.5),(77,1.5,0.5),(72,2,2.0)]
M3=[(75,0,1.0),(77,1,1.0),(79,2,1.0),(77,3,1.0)]
def phrase(notes,t0,amp):
    for (m,b,d) in notes:
        add(lead(m,d*BEAT,amp*1.25), t0+b*BEAT)

# 段落：能量曲线参照参考曲（主体平稳、中段下探）
SEC=[(0.0,5.0,0.35),(5.0,13.0,0.65),(13.0,21.0,0.85),(21.0,29.0,0.95),
     (29.0,37.0,1.00),(37.0,43.0,0.30),(43.0,49.0,0.80),(49.0,58.0,0.90)]

for (st,en,lv) in SEC:
    # 铺底：每小节换和弦
    k=0
    while st+k*BAR < en:
        b0=st+k*BAR; ch=chord_at(b0)
        add(pad([note(c)+0 for c in ch]+[note(c+12) for c in ch[:2]], min(BAR+0.25,en-b0+0.25), amp=0.20*lv+0.05), b0)
        k+=1
    # 鼓与贝斯
    t=st; bi=0
    while t<en-0.02:
        ib=bi%4
        add(kick(0.26*lv), t)                    # 四拍底鼓
        if lv>0.6 and ib in (1,3): add(snare(0.15*lv), t)
        if lv>0.55: add(hat(0.018*lv), t + BEAT/2)
        if lv>0.5:
            add(sub(note(chord_at(t)[0]-24), 0.36, 0.055*lv), t)   # 强低频贝斯
        if lv>0.5:
            ch = chord_at(t)
            for c in ch:
                add(lead(c+12, 0.22, 0.085*lv), t + BEAT/2)
        t+=BEAT; bi+=1

# 旋律：A-A-B 结构，跟随能量
phrase(M1, 21.0, 0.12); phrase(M1, 25.0, 0.12)
phrase(M1, 29.0, 0.14); phrase(M3, 33.0, 0.13)
phrase(M2, 43.0, 0.10)
phrase(M1, 51.0, 0.12); phrase(M2, 55.0, 0.11)

# 收尾和弦
add(pad([note(48),note(55),note(60),note(63)], 6.0, 0.09, 0.8, 2.2), 52.0)

# 只做轻微低通，保住低频厚度
mix = lp(out, 7000)
mix = np.tanh(mix*1.1)
fade=int(0.8*SR)
mix[:fade]*=np.linspace(0,1,fade)
mix[-int(2.2*SR):]*=np.linspace(1,0,int(2.2*SR))
mix = mix/max(1e-9,np.abs(mix).max())*0.88
d=(mix*32767).astype(np.int16)
stereo=np.stack([d,d],axis=1).reshape(-1)
with wave.open("music11.wav","wb") as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(stereo.tobytes())
print("music11 ok")
