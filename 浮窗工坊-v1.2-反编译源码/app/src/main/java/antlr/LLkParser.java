package antlr;

/* loaded from: classes2.dex */
public class LLkParser extends Parser {

    /* renamed from: k */
    int f206k;

    public LLkParser(int i) {
        this.f206k = i;
    }

    public LLkParser(ParserSharedInputState parserSharedInputState, int i) {
        super(parserSharedInputState);
        this.f206k = i;
    }

    public LLkParser(TokenBuffer tokenBuffer, int i) {
        this.f206k = i;
        setTokenBuffer(tokenBuffer);
    }

    public LLkParser(TokenStream tokenStream, int i) {
        this.f206k = i;
        setTokenBuffer(new TokenBuffer(tokenStream));
    }

    @Override // antlr.Parser
    public void consume() throws TokenStreamException {
        this.inputState.input.consume();
    }

    @Override // antlr.Parser
    /* renamed from: LA */
    public int mo77LA(int i) throws TokenStreamException {
        return this.inputState.input.m81LA(i);
    }

    @Override // antlr.Parser
    /* renamed from: LT */
    public Token mo78LT(int i) throws TokenStreamException {
        return this.inputState.input.m82LT(i);
    }

    private void trace(String str, String str2) throws TokenStreamException {
        traceIndent();
        System.out.print(new StringBuffer().append(str).append(str2).append(this.inputState.guessing > 0 ? "; [guessing]" : "; ").toString());
        for (int i = 1; i <= this.f206k; i++) {
            if (i != 1) {
                System.out.print(", ");
            }
            if (mo78LT(i) != null) {
                System.out.print(new StringBuffer("LA(").append(i).append(")==").append(mo78LT(i).getText()).toString());
            } else {
                System.out.print(new StringBuffer("LA(").append(i).append(")==null").toString());
            }
        }
        System.out.println("");
    }

    @Override // antlr.Parser
    public void traceIn(String str) throws TokenStreamException {
        this.traceDepth++;
        trace("> ", str);
    }

    @Override // antlr.Parser
    public void traceOut(String str) throws TokenStreamException {
        trace("< ", str);
        this.traceDepth--;
    }
}
