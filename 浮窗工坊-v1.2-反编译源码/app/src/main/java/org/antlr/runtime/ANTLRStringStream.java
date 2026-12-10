package org.antlr.runtime;

import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class ANTLRStringStream implements CharStream {
    protected int charPositionInLine;
    protected char[] data;
    protected int lastMarker;
    protected int line;
    protected int markDepth;
    protected List<CharStreamState> markers;

    /* renamed from: n */
    protected int f360n;
    public String name;

    /* renamed from: p */
    protected int f361p;

    public ANTLRStringStream() {
        this.f361p = 0;
        this.line = 1;
        this.charPositionInLine = 0;
        this.markDepth = 0;
    }

    public ANTLRStringStream(String str) {
        this();
        this.data = str.toCharArray();
        this.f360n = str.length();
    }

    public ANTLRStringStream(char[] cArr, int i) {
        this();
        this.data = cArr;
        this.f360n = i;
    }

    public void reset() {
        this.f361p = 0;
        this.line = 1;
        this.charPositionInLine = 0;
        this.markDepth = 0;
    }

    @Override // org.antlr.runtime.IntStream
    public void consume() {
        int i = this.f361p;
        if (i < this.f360n) {
            this.charPositionInLine++;
            if (this.data[i] == '\n') {
                this.line++;
                this.charPositionInLine = 0;
            }
            this.f361p = i + 1;
        }
    }

    @Override // org.antlr.runtime.IntStream
    /* renamed from: LA */
    public int mo252LA(int i) {
        if (i == 0) {
            return 0;
        }
        if (i < 0) {
            i++;
            if ((this.f361p + i) - 1 < 0) {
                return -1;
            }
        }
        int i2 = this.f361p;
        if ((i2 + i) - 1 >= this.f360n) {
            return -1;
        }
        return this.data[(i2 + i) - 1];
    }

    @Override // org.antlr.runtime.CharStream
    /* renamed from: LT */
    public int mo253LT(int i) {
        return mo252LA(i);
    }

    @Override // org.antlr.runtime.IntStream
    public int index() {
        return this.f361p;
    }

    @Override // org.antlr.runtime.IntStream
    public int size() {
        return this.f360n;
    }

    @Override // org.antlr.runtime.IntStream
    public int mark() {
        CharStreamState charStreamState;
        if (this.markers == null) {
            ArrayList arrayList = new ArrayList();
            this.markers = arrayList;
            arrayList.add(null);
        }
        int i = this.markDepth + 1;
        this.markDepth = i;
        if (i >= this.markers.size()) {
            charStreamState = new CharStreamState();
            this.markers.add(charStreamState);
        } else {
            charStreamState = this.markers.get(this.markDepth);
        }
        charStreamState.f363p = this.f361p;
        charStreamState.line = this.line;
        charStreamState.charPositionInLine = this.charPositionInLine;
        int i2 = this.markDepth;
        this.lastMarker = i2;
        return i2;
    }

    @Override // org.antlr.runtime.IntStream
    public void rewind(int i) {
        CharStreamState charStreamState = this.markers.get(i);
        seek(charStreamState.f363p);
        this.line = charStreamState.line;
        this.charPositionInLine = charStreamState.charPositionInLine;
        release(i);
    }

    @Override // org.antlr.runtime.IntStream
    public void rewind() {
        rewind(this.lastMarker);
    }

    @Override // org.antlr.runtime.IntStream
    public void release(int i) {
        this.markDepth = i - 1;
    }

    @Override // org.antlr.runtime.IntStream
    public void seek(int i) {
        if (i <= this.f361p) {
            this.f361p = i;
        } else {
            while (this.f361p < i) {
                consume();
            }
        }
    }

    @Override // org.antlr.runtime.CharStream
    public String substring(int i, int i2) {
        return new String(this.data, i, (i2 - i) + 1);
    }

    @Override // org.antlr.runtime.CharStream
    public int getLine() {
        return this.line;
    }

    @Override // org.antlr.runtime.CharStream
    public int getCharPositionInLine() {
        return this.charPositionInLine;
    }

    @Override // org.antlr.runtime.CharStream
    public void setLine(int i) {
        this.line = i;
    }

    @Override // org.antlr.runtime.CharStream
    public void setCharPositionInLine(int i) {
        this.charPositionInLine = i;
    }

    @Override // org.antlr.runtime.IntStream
    public String getSourceName() {
        return this.name;
    }

    public String toString() {
        return new String(this.data);
    }
}
