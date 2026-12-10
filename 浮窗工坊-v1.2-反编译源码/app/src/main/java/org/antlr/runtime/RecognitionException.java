package org.antlr.runtime;

import org.antlr.runtime.tree.CommonTree;
import org.antlr.runtime.tree.PositionTrackingStream;
import org.antlr.runtime.tree.Tree;
import org.antlr.runtime.tree.TreeAdaptor;
import org.antlr.runtime.tree.TreeNodeStream;

/* loaded from: classes2.dex */
public class RecognitionException extends Exception {
    public boolean approximateLineInfo;

    /* renamed from: c */
    public int f367c;
    public int charPositionInLine;
    public int index;
    public transient IntStream input;
    public int line;
    public Object node;
    public Token token;

    public RecognitionException() {
    }

    public RecognitionException(IntStream intStream) {
        this.input = intStream;
        this.index = intStream.index();
        if (intStream instanceof TokenStream) {
            Token mo260LT = ((TokenStream) intStream).mo260LT(1);
            this.token = mo260LT;
            this.line = mo260LT.getLine();
            this.charPositionInLine = this.token.getCharPositionInLine();
        }
        if (intStream instanceof TreeNodeStream) {
            extractInformationFromTreeNodeStream(intStream);
            return;
        }
        if (intStream instanceof CharStream) {
            this.f367c = intStream.mo252LA(1);
            CharStream charStream = (CharStream) intStream;
            this.line = charStream.getLine();
            this.charPositionInLine = charStream.getCharPositionInLine();
            return;
        }
        this.f367c = intStream.mo252LA(1);
    }

    protected void extractInformationFromTreeNodeStream(IntStream intStream) {
        Object obj;
        TreeNodeStream treeNodeStream = (TreeNodeStream) intStream;
        this.node = treeNodeStream.mo264LT(1);
        if (treeNodeStream instanceof PositionTrackingStream) {
            PositionTrackingStream positionTrackingStream = (PositionTrackingStream) treeNodeStream;
            obj = positionTrackingStream.getKnownPositionElement(false);
            if (obj == null) {
                obj = positionTrackingStream.getKnownPositionElement(true);
                this.approximateLineInfo = obj != null;
            }
        } else {
            obj = null;
        }
        TreeAdaptor treeAdaptor = treeNodeStream.getTreeAdaptor();
        if (obj == null) {
            obj = this.node;
        }
        Token token = treeAdaptor.getToken(obj);
        if (token != null) {
            this.token = token;
            if (token.getLine() <= 0) {
                Object mo264LT = treeNodeStream.mo264LT(-1);
                int i = -1;
                while (mo264LT != null) {
                    Token token2 = treeAdaptor.getToken(mo264LT);
                    if (token2 != null && token2.getLine() > 0) {
                        this.line = token2.getLine();
                        this.charPositionInLine = token2.getCharPositionInLine();
                        this.approximateLineInfo = true;
                        return;
                    } else {
                        i--;
                        try {
                            mo264LT = treeNodeStream.mo264LT(i);
                        } catch (UnsupportedOperationException unused) {
                            mo264LT = null;
                        }
                    }
                }
                return;
            }
            this.line = token.getLine();
            this.charPositionInLine = token.getCharPositionInLine();
            return;
        }
        Object obj2 = this.node;
        if (obj2 instanceof Tree) {
            this.line = ((Tree) obj2).getLine();
            this.charPositionInLine = ((Tree) this.node).getCharPositionInLine();
            Object obj3 = this.node;
            if (obj3 instanceof CommonTree) {
                this.token = ((CommonTree) obj3).token;
                return;
            }
            return;
        }
        this.token = new CommonToken(treeAdaptor.getType(obj2), treeAdaptor.getText(this.node));
    }

    public int getUnexpectedType() {
        IntStream intStream = this.input;
        if (intStream instanceof TokenStream) {
            return this.token.getType();
        }
        if (intStream instanceof TreeNodeStream) {
            return ((TreeNodeStream) intStream).getTreeAdaptor().getType(this.node);
        }
        return this.f367c;
    }
}
