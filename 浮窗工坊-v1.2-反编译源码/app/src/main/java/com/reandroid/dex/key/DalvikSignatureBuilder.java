package com.reandroid.dex.key;

import com.reandroid.utils.collection.ArrayCollection;

/* loaded from: classes2.dex */
public class DalvikSignatureBuilder {
    private boolean flushMarked;
    private final ArrayCollection<StringKey> results = new ArrayCollection<>();
    private final StringBuilder stringBuilder = new StringBuilder();

    public ArrayValueKey build() {
        ArrayCollection<StringKey> arrayCollection = this.results;
        return ArrayValueKey.m136of((Key[]) arrayCollection.toArrayFill(new Key[arrayCollection.size()]));
    }

    public void append(char c) {
        this.stringBuilder.append(c);
    }

    public void append(String str) {
        this.stringBuilder.append(str);
    }

    public StringBuilder getStringBuilder() {
        return this.stringBuilder;
    }

    public void markFlush() {
        this.flushMarked = true;
    }

    public void flushPending() {
        if (this.flushMarked) {
            flush();
        }
    }

    public void flush() {
        this.flushMarked = false;
        StringBuilder sb = this.stringBuilder;
        int length = sb.length();
        if (length == 0) {
            return;
        }
        this.results.add(StringKey.create(sb.toString()));
        sb.delete(0, length);
    }
}
