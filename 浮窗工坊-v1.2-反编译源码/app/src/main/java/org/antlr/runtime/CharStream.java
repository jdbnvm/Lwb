package org.antlr.runtime;

/* loaded from: classes2.dex */
public interface CharStream extends IntStream {
    public static final int EOF = -1;

    /* renamed from: LT */
    int mo253LT(int i);

    int getCharPositionInLine();

    int getLine();

    void setCharPositionInLine(int i);

    void setLine(int i);

    String substring(int i, int i2);
}
