package org.antlr.runtime.tree;

import java.util.List;

/* loaded from: classes2.dex */
public class RewriteRuleSubtreeStream extends RewriteRuleElementStream {
    public RewriteRuleSubtreeStream(TreeAdaptor treeAdaptor, String str) {
        super(treeAdaptor, str);
    }

    public RewriteRuleSubtreeStream(TreeAdaptor treeAdaptor, String str, Object obj) {
        super(treeAdaptor, str, obj);
    }

    public RewriteRuleSubtreeStream(TreeAdaptor treeAdaptor, String str, List<Object> list) {
        super(treeAdaptor, str, list);
    }

    public Object nextNode() {
        int size = size();
        if (this.dirty || (this.cursor >= size && size == 1)) {
            return this.adaptor.dupNode(_next());
        }
        Object _next = _next();
        while (this.adaptor.isNil(_next) && this.adaptor.getChildCount(_next) == 1) {
            _next = this.adaptor.getChild(_next, 0);
        }
        return this.adaptor.dupNode(_next);
    }

    @Override // org.antlr.runtime.tree.RewriteRuleElementStream
    protected Object dup(Object obj) {
        return this.adaptor.dupTree(obj);
    }
}
