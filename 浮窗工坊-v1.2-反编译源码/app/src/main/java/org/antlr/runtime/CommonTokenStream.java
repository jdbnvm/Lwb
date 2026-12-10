package org.antlr.runtime;

/* loaded from: classes2.dex */
public class CommonTokenStream extends BufferedTokenStream {
    protected int channel;

    public CommonTokenStream() {
        this.channel = 0;
    }

    public CommonTokenStream(TokenSource tokenSource) {
        super(tokenSource);
        this.channel = 0;
    }

    public CommonTokenStream(TokenSource tokenSource, int i) {
        this(tokenSource);
        this.channel = i;
    }

    @Override // org.antlr.runtime.BufferedTokenStream, org.antlr.runtime.IntStream
    public void consume() {
        if (this.f362p == -1) {
            setup();
        }
        this.f362p++;
        sync(this.f362p);
        while (this.tokens.get(this.f362p).getChannel() != this.channel) {
            this.f362p++;
            sync(this.f362p);
        }
    }

    @Override // org.antlr.runtime.BufferedTokenStream
    /* renamed from: LB */
    protected Token mo259LB(int i) {
        if (i == 0 || this.f362p - i < 0) {
            return null;
        }
        int i2 = this.f362p;
        for (int i3 = 1; i3 <= i; i3++) {
            i2 = skipOffTokenChannelsReverse(i2 - 1);
        }
        if (i2 < 0) {
            return null;
        }
        return this.tokens.get(i2);
    }

    @Override // org.antlr.runtime.BufferedTokenStream, org.antlr.runtime.TokenStream
    /* renamed from: LT */
    public Token mo260LT(int i) {
        if (this.f362p == -1) {
            setup();
        }
        if (i == 0) {
            return null;
        }
        if (i < 0) {
            return mo259LB(-i);
        }
        int i2 = this.f362p;
        for (int i3 = 1; i3 < i; i3++) {
            i2 = skipOffTokenChannels(i2 + 1);
        }
        if (i2 > this.range) {
            this.range = i2;
        }
        return this.tokens.get(i2);
    }

    protected int skipOffTokenChannels(int i) {
        sync(i);
        while (this.tokens.get(i).getChannel() != this.channel) {
            i++;
            sync(i);
        }
        return i;
    }

    protected int skipOffTokenChannelsReverse(int i) {
        while (i >= 0 && this.tokens.get(i).getChannel() != this.channel) {
            i--;
        }
        return i;
    }

    @Override // org.antlr.runtime.BufferedTokenStream
    public void reset() {
        super.reset();
        this.f362p = skipOffTokenChannels(0);
    }

    @Override // org.antlr.runtime.BufferedTokenStream
    protected void setup() {
        int i = 0;
        this.f362p = 0;
        sync(0);
        while (this.tokens.get(i).getChannel() != this.channel) {
            i++;
            sync(i);
        }
        this.f362p = i;
    }

    public int getNumberOfOnChannelTokens() {
        fill();
        int i = 0;
        for (int i2 = 0; i2 < this.tokens.size(); i2++) {
            Token token = this.tokens.get(i2);
            if (token.getChannel() == this.channel) {
                i++;
            }
            if (token.getType() == -1) {
                return i;
            }
        }
        return i;
    }

    @Override // org.antlr.runtime.BufferedTokenStream
    public void setTokenSource(TokenSource tokenSource) {
        super.setTokenSource(tokenSource);
        this.channel = 0;
    }
}
