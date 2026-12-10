package org.antlr.runtime;

import org.antlr.runtime.misc.LookaheadStream;

/* loaded from: classes2.dex */
public class UnbufferedTokenStream extends LookaheadStream<Token> implements TokenStream {
    protected TokenSource tokenSource;
    protected int tokenIndex = 0;
    protected int channel = 0;

    @Override // org.antlr.runtime.misc.LookaheadStream, org.antlr.runtime.TokenStream
    /* renamed from: LT */
    public /* bridge */ /* synthetic */ Token mo260LT(int i) {
        return (Token) super.mo260LT(i);
    }

    public UnbufferedTokenStream(TokenSource tokenSource) {
        this.tokenSource = tokenSource;
    }

    @Override // org.antlr.runtime.misc.LookaheadStream
    public Token nextElement() {
        Token nextToken = this.tokenSource.nextToken();
        int i = this.tokenIndex;
        this.tokenIndex = i + 1;
        nextToken.setTokenIndex(i);
        return nextToken;
    }

    @Override // org.antlr.runtime.misc.LookaheadStream
    public boolean isEOF(Token token) {
        return token.getType() == -1;
    }

    @Override // org.antlr.runtime.TokenStream
    public TokenSource getTokenSource() {
        return this.tokenSource;
    }

    @Override // org.antlr.runtime.TokenStream
    public String toString(int i, int i2) {
        return "n/a";
    }

    @Override // org.antlr.runtime.TokenStream
    public String toString(Token token, Token token2) {
        return "n/a";
    }

    @Override // org.antlr.runtime.IntStream
    /* renamed from: LA */
    public int mo252LA(int i) {
        return ((Token) mo260LT(i)).getType();
    }

    @Override // org.antlr.runtime.TokenStream
    public Token get(int i) {
        throw new UnsupportedOperationException("Absolute token indexes are meaningless in an unbuffered stream");
    }

    @Override // org.antlr.runtime.IntStream
    public String getSourceName() {
        return this.tokenSource.getSourceName();
    }
}
