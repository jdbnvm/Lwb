package org.antlr.runtime;

/* loaded from: classes2.dex */
public interface IntStream {
    /* renamed from: LA */
    int mo252LA(int i);

    void consume();

    String getSourceName();

    int index();

    int mark();

    void release(int i);

    void rewind();

    void rewind(int i);

    void seek(int i);

    int size();
}
