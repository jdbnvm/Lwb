package antlr;

import antlr.collections.impl.BitSet;

/* loaded from: classes2.dex */
public class TokenStreamHiddenTokenFilter extends TokenStreamBasicFilter implements TokenStream {
    protected CommonHiddenStreamToken firstHidden;
    protected BitSet hideMask;
    protected CommonHiddenStreamToken lastHiddenToken;
    protected CommonHiddenStreamToken nextMonitoredToken;

    public TokenStreamHiddenTokenFilter(TokenStream tokenStream) {
        super(tokenStream);
        this.firstHidden = null;
        this.hideMask = new BitSet();
    }

    protected void consume() throws TokenStreamException {
        this.nextMonitoredToken = (CommonHiddenStreamToken) this.input.nextToken();
    }

    private void consumeFirst() throws TokenStreamException {
        consume();
        CommonHiddenStreamToken commonHiddenStreamToken = null;
        while (true) {
            if (!this.hideMask.member(m83LA(1).getType()) && !this.discardMask.member(m83LA(1).getType())) {
                return;
            }
            if (this.hideMask.member(m83LA(1).getType())) {
                if (commonHiddenStreamToken == null) {
                    commonHiddenStreamToken = m83LA(1);
                } else {
                    commonHiddenStreamToken.setHiddenAfter(m83LA(1));
                    m83LA(1).setHiddenBefore(commonHiddenStreamToken);
                    commonHiddenStreamToken = m83LA(1);
                }
                this.lastHiddenToken = commonHiddenStreamToken;
                if (this.firstHidden == null) {
                    this.firstHidden = commonHiddenStreamToken;
                }
            }
            consume();
        }
    }

    public BitSet getDiscardMask() {
        return this.discardMask;
    }

    public CommonHiddenStreamToken getHiddenAfter(CommonHiddenStreamToken commonHiddenStreamToken) {
        return commonHiddenStreamToken.getHiddenAfter();
    }

    public CommonHiddenStreamToken getHiddenBefore(CommonHiddenStreamToken commonHiddenStreamToken) {
        return commonHiddenStreamToken.getHiddenBefore();
    }

    public BitSet getHideMask() {
        return this.hideMask;
    }

    public CommonHiddenStreamToken getInitialHiddenToken() {
        return this.firstHidden;
    }

    public void hide(int i) {
        this.hideMask.add(i);
    }

    public void hide(BitSet bitSet) {
        this.hideMask = bitSet;
    }

    /* renamed from: LA */
    protected CommonHiddenStreamToken m83LA(int i) {
        return this.nextMonitoredToken;
    }

    @Override // antlr.TokenStreamBasicFilter, antlr.TokenStream
    public Token nextToken() throws TokenStreamException {
        if (m83LA(1) == null) {
            consumeFirst();
        }
        CommonHiddenStreamToken m83LA = m83LA(1);
        m83LA.setHiddenBefore(this.lastHiddenToken);
        this.lastHiddenToken = null;
        consume();
        CommonHiddenStreamToken commonHiddenStreamToken = m83LA;
        while (true) {
            if (!this.hideMask.member(m83LA(1).getType()) && !this.discardMask.member(m83LA(1).getType())) {
                return m83LA;
            }
            if (this.hideMask.member(m83LA(1).getType())) {
                commonHiddenStreamToken.setHiddenAfter(m83LA(1));
                if (commonHiddenStreamToken != m83LA) {
                    m83LA(1).setHiddenBefore(commonHiddenStreamToken);
                }
                commonHiddenStreamToken = m83LA(1);
                this.lastHiddenToken = commonHiddenStreamToken;
            }
            consume();
        }
    }
}
