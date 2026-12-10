package org.antlr.runtime.tree;

import org.antlr.runtime.IntStream;
import org.antlr.runtime.TokenStream;

/* loaded from: classes2.dex */
public interface TreeNodeStream extends IntStream {
    /* renamed from: LT */
    Object mo264LT(int i);

    Object get(int i);

    TokenStream getTokenStream();

    TreeAdaptor getTreeAdaptor();

    Object getTreeSource();

    void replaceChildren(Object obj, int i, int i2, Object obj2);

    void reset();

    void setUniqueNavigationNodes(boolean z);

    String toString(Object obj, Object obj2);
}
