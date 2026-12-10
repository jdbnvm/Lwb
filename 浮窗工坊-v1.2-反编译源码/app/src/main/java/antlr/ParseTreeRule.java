package antlr;

import antlr.collections.AST;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class ParseTreeRule extends ParseTree {
    public static final int INVALID_ALT = -1;
    protected int altNumber;
    protected String ruleName;

    public ParseTreeRule(String str) {
        this(str, -1);
    }

    public ParseTreeRule(String str, int i) {
        this.ruleName = str;
        this.altNumber = i;
    }

    public String getRuleName() {
        return this.ruleName;
    }

    @Override // antlr.ParseTree
    protected int getLeftmostDerivation(StringBuffer stringBuffer, int i) {
        if (i <= 0) {
            stringBuffer.append(' ');
            stringBuffer.append(toString());
            return 0;
        }
        int i2 = 1;
        for (AST firstChild = getFirstChild(); firstChild != null; firstChild = firstChild.getNextSibling()) {
            if (i2 >= i || (firstChild instanceof ParseTreeToken)) {
                stringBuffer.append(' ');
                stringBuffer.append(firstChild.toString());
            } else {
                i2 += ((ParseTree) firstChild).getLeftmostDerivation(stringBuffer, i - i2);
            }
        }
        return i2;
    }

    @Override // antlr.BaseAST, antlr.collections.AST
    public String toString() {
        int i = this.altNumber;
        String str = this.ruleName;
        if (i == -1) {
            return new StringBuffer("<").append(str).append(Typography.greater).toString();
        }
        return new StringBuffer("<").append(str).append("[").append(this.altNumber).append("]>").toString();
    }
}
