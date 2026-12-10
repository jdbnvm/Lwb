package com.reandroid.utils.p014io;

import java.io.BufferedReader;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class StringLineStream implements Iterator<String>, Closeable {
    private final InputStream inputStream;
    private String mCurrent;
    private IOException mError;
    private boolean mFinished;
    private int mLineNumber;
    private BufferedReader mReader;

    public StringLineStream(InputStream inputStream) {
        this.inputStream = inputStream;
    }

    public int getLineNumber() {
        return this.mLineNumber;
    }

    public IOException getError() {
        return this.mError;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return getCurrent() != null;
    }

    @Override // java.util.Iterator
    public String next() {
        String current = getCurrent();
        this.mCurrent = null;
        return current;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.mFinished = true;
        this.inputStream.close();
        BufferedReader bufferedReader = this.mReader;
        if (bufferedReader == null) {
            return;
        }
        try {
            bufferedReader.close();
        } catch (Exception unused) {
        }
    }

    private String getCurrent() {
        String str = this.mCurrent;
        if (str != null) {
            return str;
        }
        String readNext = readNext();
        this.mCurrent = readNext;
        return readNext;
    }

    private String readNext() {
        if (this.mFinished) {
            return null;
        }
        try {
            String readLine = getReader().readLine();
            if (readLine == null) {
                this.mFinished = true;
                close();
                return readLine;
            }
            this.mLineNumber++;
            return readLine;
        } catch (IOException e) {
            this.mError = e;
            this.mFinished = true;
            try {
                close();
            } catch (Exception unused) {
            }
            return null;
        }
    }

    private BufferedReader getReader() {
        BufferedReader bufferedReader = this.mReader;
        if (bufferedReader != null) {
            return bufferedReader;
        }
        BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(this.inputStream));
        this.mReader = bufferedReader2;
        return bufferedReader2;
    }

    public String toString() {
        String str = this.mCurrent;
        StringBuilder sb = new StringBuilder("line=");
        sb.append(this.mLineNumber);
        if (this.mFinished) {
            sb.append(", FINISHED");
        }
        if (str != null) {
            sb.append(", ");
            sb.append(str);
        }
        return sb.toString();
    }
}
