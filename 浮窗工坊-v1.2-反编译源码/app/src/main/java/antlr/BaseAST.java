package antlr;

import antlr.collections.AST;
import antlr.collections.ASTEnumeration;
import antlr.collections.impl.ASTEnumerator;
import antlr.collections.impl.Vector;
import java.io.IOException;
import java.io.Serializable;
import java.io.Writer;

/* loaded from: classes2.dex */
public abstract class BaseAST implements AST, Serializable {
    private static String[] tokenNames = null;
    private static boolean verboseStringConversion = false;
    protected BaseAST down;
    protected BaseAST right;

    @Override // antlr.collections.AST
    public int getColumn() {
        return 0;
    }

    @Override // antlr.collections.AST
    public int getLine() {
        return 0;
    }

    @Override // antlr.collections.AST
    public int getType() {
        return 0;
    }

    @Override // antlr.collections.AST
    public abstract void initialize(int i, String str);

    @Override // antlr.collections.AST
    public abstract void initialize(Token token);

    @Override // antlr.collections.AST
    public abstract void initialize(AST ast);

    @Override // antlr.collections.AST
    public void setText(String str) {
    }

    @Override // antlr.collections.AST
    public void setType(int i) {
    }

    @Override // antlr.collections.AST
    public void addChild(AST ast) {
        if (ast == null) {
            return;
        }
        BaseAST baseAST = this.down;
        if (baseAST == null) {
            this.down = (BaseAST) ast;
            return;
        }
        while (true) {
            BaseAST baseAST2 = baseAST.right;
            if (baseAST2 == null) {
                baseAST.right = (BaseAST) ast;
                return;
            }
            baseAST = baseAST2;
        }
    }

    @Override // antlr.collections.AST
    public int getNumberOfChildren() {
        BaseAST baseAST = this.down;
        if (baseAST == null) {
            return 0;
        }
        int i = 1;
        while (true) {
            baseAST = baseAST.right;
            if (baseAST == null) {
                return i;
            }
            i++;
        }
    }

    private static void doWorkForFindAll(AST ast, Vector vector, AST ast2, boolean z) {
        while (ast != null) {
            if (!z ? ast.equalsTree(ast2) : ast.equalsTreePartial(ast2)) {
                vector.appendElement(ast);
            }
            if (ast.getFirstChild() != null) {
                doWorkForFindAll(ast.getFirstChild(), vector, ast2, z);
            }
            ast = ast.getNextSibling();
        }
    }

    @Override // antlr.collections.AST
    public boolean equals(AST ast) {
        if (ast == null) {
            return false;
        }
        if ((getText() != null || ast.getText() == null) && (getText() == null || ast.getText() != null)) {
            return (getText() == null && ast.getText() == null) ? getType() == ast.getType() : getText().equals(ast.getText()) && getType() == ast.getType();
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v1, types: [antlr.collections.AST] */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5 */
    @Override // antlr.collections.AST
    public boolean equalsList(AST ast) {
        ?? r3 = this;
        if (ast == null) {
            return false;
        }
        while (true) {
            if (r3 != 0) {
                if (ast == null || !r3.equals(ast)) {
                    return false;
                }
                if (r3.getFirstChild() != null) {
                    if (!r3.getFirstChild().equalsList(ast.getFirstChild())) {
                        return false;
                    }
                } else if (ast.getFirstChild() != null) {
                    return false;
                }
                AST nextSibling = r3.getNextSibling();
                ast = ast.getNextSibling();
                r3 = nextSibling;
            } else if (ast == null) {
                return true;
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x0031, code lost:
    
        return true;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v1, types: [antlr.collections.AST] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    @Override // antlr.collections.AST
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean equalsListPartial(AST ast) {
        ?? r4 = this;
        if (ast == null) {
            return true;
        }
        while (true) {
            if (r4 != 0) {
                if (ast == null) {
                    break;
                }
                if (!r4.equals(ast)) {
                    return false;
                }
                if (r4.getFirstChild() != null && !r4.getFirstChild().equalsListPartial(ast.getFirstChild())) {
                    return false;
                }
                AST nextSibling = r4.getNextSibling();
                ast = ast.getNextSibling();
                r4 = nextSibling;
            } else if (ast != null) {
                return false;
            }
        }
    }

    @Override // antlr.collections.AST
    public boolean equalsTree(AST ast) {
        if (equals(ast)) {
            return getFirstChild() != null ? getFirstChild().equalsList(ast.getFirstChild()) : ast.getFirstChild() == null;
        }
        return false;
    }

    @Override // antlr.collections.AST
    public boolean equalsTreePartial(AST ast) {
        if (ast == null) {
            return true;
        }
        if (equals(ast)) {
            return getFirstChild() == null || getFirstChild().equalsListPartial(ast.getFirstChild());
        }
        return false;
    }

    @Override // antlr.collections.AST
    public ASTEnumeration findAll(AST ast) {
        Vector vector = new Vector(10);
        if (ast == null) {
            return null;
        }
        doWorkForFindAll(this, vector, ast, false);
        return new ASTEnumerator(vector);
    }

    @Override // antlr.collections.AST
    public ASTEnumeration findAllPartial(AST ast) {
        Vector vector = new Vector(10);
        if (ast == null) {
            return null;
        }
        doWorkForFindAll(this, vector, ast, true);
        return new ASTEnumerator(vector);
    }

    @Override // antlr.collections.AST
    public AST getFirstChild() {
        return this.down;
    }

    @Override // antlr.collections.AST
    public AST getNextSibling() {
        return this.right;
    }

    @Override // antlr.collections.AST
    public String getText() {
        return "";
    }

    public void removeChildren() {
        this.down = null;
    }

    @Override // antlr.collections.AST
    public void setFirstChild(AST ast) {
        this.down = (BaseAST) ast;
    }

    @Override // antlr.collections.AST
    public void setNextSibling(AST ast) {
        this.right = (BaseAST) ast;
    }

    public static void setVerboseStringConversion(boolean z, String[] strArr) {
        verboseStringConversion = z;
        tokenNames = strArr;
    }

    public static String[] getTokenNames() {
        return tokenNames;
    }

    @Override // antlr.collections.AST
    public String toString() {
        StringBuffer stringBuffer = new StringBuffer("[");
        if (verboseStringConversion && getText() != null && !getText().equalsIgnoreCase(tokenNames[getType()]) && !getText().equalsIgnoreCase(StringUtils.stripFrontBack(tokenNames[getType()], "\"", "\""))) {
            stringBuffer.append(getText());
            stringBuffer.append(",<");
            stringBuffer.append(tokenNames[getType()]);
            stringBuffer.append(">]");
            return stringBuffer.toString();
        }
        return getText();
    }

    @Override // antlr.collections.AST
    public String toStringList() {
        String stringBuffer = new StringBuffer().append(getFirstChild() != null ? " (" : "").append(" ").append(toString()).toString();
        if (getFirstChild() != null) {
            stringBuffer = new StringBuffer().append(stringBuffer).append(((BaseAST) getFirstChild()).toStringList()).toString();
        }
        if (getFirstChild() != null) {
            stringBuffer = new StringBuffer().append(stringBuffer).append(" )").toString();
        }
        return getNextSibling() != null ? new StringBuffer().append(stringBuffer).append(((BaseAST) getNextSibling()).toStringList()).toString() : stringBuffer;
    }

    @Override // antlr.collections.AST
    public String toStringTree() {
        String stringBuffer = new StringBuffer().append(getFirstChild() != null ? " (" : "").append(" ").append(toString()).toString();
        if (getFirstChild() != null) {
            stringBuffer = new StringBuffer().append(stringBuffer).append(((BaseAST) getFirstChild()).toStringList()).toString();
        }
        return getFirstChild() != null ? new StringBuffer().append(stringBuffer).append(" )").toString() : stringBuffer;
    }

    public static String decode(String str) {
        StringBuffer stringBuffer = new StringBuffer();
        int i = 0;
        while (i < str.length()) {
            char charAt = str.charAt(i);
            if (charAt == '&') {
                char charAt2 = str.charAt(i + 1);
                char charAt3 = str.charAt(i + 2);
                char charAt4 = str.charAt(i + 3);
                int i2 = i + 4;
                char charAt5 = str.charAt(i2);
                int i3 = i + 5;
                char charAt6 = str.charAt(i3);
                if (charAt2 == 'a' && charAt3 == 'm' && charAt4 == 'p' && charAt5 == ';') {
                    stringBuffer.append("&");
                    i = i3;
                } else {
                    if (charAt2 == 'l' && charAt3 == 't' && charAt4 == ';') {
                        stringBuffer.append("<");
                    } else if (charAt2 == 'g' && charAt3 == 't' && charAt4 == ';') {
                        stringBuffer.append(">");
                    } else {
                        if (charAt2 == 'q' && charAt3 == 'u' && charAt4 == 'o' && charAt5 == 't' && charAt6 == ';') {
                            stringBuffer.append("\"");
                        } else if (charAt2 == 'a' && charAt3 == 'p' && charAt4 == 'o' && charAt5 == 's' && charAt6 == ';') {
                            stringBuffer.append("'");
                        } else {
                            stringBuffer.append("&");
                        }
                        i += 6;
                    }
                    i = i2;
                }
            } else {
                stringBuffer.append(charAt);
            }
            i++;
        }
        return new String(stringBuffer);
    }

    public static String encode(String str) {
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < str.length(); i++) {
            char charAt = str.charAt(i);
            if (charAt == '\"') {
                stringBuffer.append("&quot;");
            } else if (charAt == '<') {
                stringBuffer.append("&lt;");
            } else if (charAt == '>') {
                stringBuffer.append("&gt;");
            } else if (charAt == '&') {
                stringBuffer.append("&amp;");
            } else if (charAt == '\'') {
                stringBuffer.append("&apos;");
            } else {
                stringBuffer.append(charAt);
            }
        }
        return new String(stringBuffer);
    }

    public void xmlSerializeNode(Writer writer) throws IOException {
        StringBuffer stringBuffer = new StringBuffer(100);
        stringBuffer.append("<");
        stringBuffer.append(new StringBuffer().append(getClass().getName()).append(" ").toString());
        stringBuffer.append(new StringBuffer("text=\"").append(encode(getText())).append("\" type=\"").append(getType()).append("\"/>").toString());
        writer.write(stringBuffer.toString());
    }

    public void xmlSerializeRootOpen(Writer writer) throws IOException {
        StringBuffer stringBuffer = new StringBuffer(100);
        stringBuffer.append("<");
        stringBuffer.append(new StringBuffer().append(getClass().getName()).append(" ").toString());
        stringBuffer.append(new StringBuffer("text=\"").append(encode(getText())).append("\" type=\"").append(getType()).append("\">\n").toString());
        writer.write(stringBuffer.toString());
    }

    public void xmlSerializeRootClose(Writer writer) throws IOException {
        writer.write(new StringBuffer("</").append(getClass().getName()).append(">\n").toString());
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v1, types: [antlr.collections.AST] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    public void xmlSerialize(Writer writer) throws IOException {
        for (?? r2 = this; r2 != 0; r2 = r2.getNextSibling()) {
            if (r2.getFirstChild() == null) {
                r2.xmlSerializeNode(writer);
            } else {
                BaseAST baseAST = r2;
                baseAST.xmlSerializeRootOpen(writer);
                ((BaseAST) r2.getFirstChild()).xmlSerialize(writer);
                baseAST.xmlSerializeRootClose(writer);
            }
        }
    }
}
