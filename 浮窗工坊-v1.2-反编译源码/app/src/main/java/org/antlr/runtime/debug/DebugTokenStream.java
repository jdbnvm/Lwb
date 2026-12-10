package org.antlr.runtime.debug;

import org.antlr.runtime.Token;
import org.antlr.runtime.TokenSource;
import org.antlr.runtime.TokenStream;

/* loaded from: classes2.dex */
public class DebugTokenStream implements TokenStream {
    protected DebugEventListener dbg;
    protected boolean initialStreamState = true;
    public TokenStream input;
    protected int lastMarker;

    @Override // org.antlr.runtime.IntStream
    public void release(int i) {
    }

    public DebugTokenStream(TokenStream tokenStream, DebugEventListener debugEventListener) {
        this.input = tokenStream;
        setDebugListener(debugEventListener);
        tokenStream.mo260LT(1);
    }

    public void setDebugListener(DebugEventListener debugEventListener) {
        this.dbg = debugEventListener;
    }

    @Override // org.antlr.runtime.IntStream
    public void consume() {
        if (this.initialStreamState) {
            consumeInitialHiddenTokens();
        }
        int index = this.input.index();
        Token mo260LT = this.input.mo260LT(1);
        this.input.consume();
        int index2 = this.input.index();
        this.dbg.consumeToken(mo260LT);
        int i = index + 1;
        if (index2 > i) {
            while (i < index2) {
                this.dbg.consumeHiddenToken(this.input.get(i));
                i++;
            }
        }
    }

    protected void consumeInitialHiddenTokens() {
        int index = this.input.index();
        for (int i = 0; i < index; i++) {
            this.dbg.consumeHiddenToken(this.input.get(i));
        }
        this.initialStreamState = false;
    }

    @Override // org.antlr.runtime.TokenStream
    /* renamed from: LT */
    public Token mo260LT(int i) {
        if (this.initialStreamState) {
            consumeInitialHiddenTokens();
        }
        this.dbg.mo263LT(i, this.input.mo260LT(i));
        return this.input.mo260LT(i);
    }

    @Override // org.antlr.runtime.IntStream
    /* renamed from: LA */
    public int mo252LA(int i) {
        if (this.initialStreamState) {
            consumeInitialHiddenTokens();
        }
        this.dbg.mo263LT(i, this.input.mo260LT(i));
        return this.input.mo252LA(i);
    }

    @Override // org.antlr.runtime.TokenStream
    public Token get(int i) {
        return this.input.get(i);
    }

    @Override // org.antlr.runtime.IntStream
    public int mark() {
        int mark = this.input.mark();
        this.lastMarker = mark;
        this.dbg.mark(mark);
        return this.lastMarker;
    }

    @Override // org.antlr.runtime.IntStream
    public int index() {
        return this.input.index();
    }

    @Override // org.antlr.runtime.TokenStream
    public int range() {
        return this.input.range();
    }

    @Override // org.antlr.runtime.IntStream
    public void rewind(int i) {
        this.dbg.rewind(i);
        this.input.rewind(i);
    }

    @Override // org.antlr.runtime.IntStream
    public void rewind() {
        this.dbg.rewind();
        this.input.rewind(this.lastMarker);
    }

    @Override // org.antlr.runtime.IntStream
    public void seek(int i) {
        this.input.seek(i);
    }

    @Override // org.antlr.runtime.IntStream
    public int size() {
        return this.input.size();
    }

    @Override // org.antlr.runtime.TokenStream
    public TokenSource getTokenSource() {
        return this.input.getTokenSource();
    }

    @Override // org.antlr.runtime.IntStream
    public String getSourceName() {
        return getTokenSource().getSourceName();
    }

    public String toString() {
        return this.input.toString();
    }

    @Override // org.antlr.runtime.TokenStream
    public String toString(int i, int i2) {
        return this.input.toString(i, i2);
    }

    @Override // org.antlr.runtime.TokenStream
    public String toString(Token token, Token token2) {
        return this.input.toString(token, token2);
    }
}
