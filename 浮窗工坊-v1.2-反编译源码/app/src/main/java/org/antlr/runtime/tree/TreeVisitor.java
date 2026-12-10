package org.antlr.runtime.tree;

/* loaded from: classes2.dex */
public class TreeVisitor {
    protected TreeAdaptor adaptor;

    public TreeVisitor(TreeAdaptor treeAdaptor) {
        this.adaptor = treeAdaptor;
    }

    public TreeVisitor() {
        this(new CommonTreeAdaptor());
    }

    public Object visit(Object obj, TreeVisitorAction treeVisitorAction) {
        boolean isNil = this.adaptor.isNil(obj);
        if (treeVisitorAction != null && !isNil) {
            obj = treeVisitorAction.pre(obj);
        }
        for (int i = 0; i < this.adaptor.getChildCount(obj); i++) {
            Object visit = visit(this.adaptor.getChild(obj, i), treeVisitorAction);
            if (visit != this.adaptor.getChild(obj, i)) {
                this.adaptor.setChild(obj, i, visit);
            }
        }
        return (treeVisitorAction == null || isNil) ? obj : treeVisitorAction.post(obj);
    }
}
