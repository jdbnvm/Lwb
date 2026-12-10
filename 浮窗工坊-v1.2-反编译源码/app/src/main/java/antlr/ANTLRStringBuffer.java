package antlr;

/* loaded from: classes2.dex */
public class ANTLRStringBuffer {
    protected char[] buffer;
    protected int length;

    public ANTLRStringBuffer() {
        this.length = 0;
        this.buffer = new char[50];
    }

    public ANTLRStringBuffer(int i) {
        this.buffer = null;
        this.length = 0;
        this.buffer = new char[i];
    }

    public final void append(char c) {
        int i;
        int i2 = this.length;
        char[] cArr = this.buffer;
        if (i2 >= cArr.length) {
            int length = cArr.length;
            while (this.length >= length) {
                length <<= 1;
            }
            cArr = new char[length];
            int i3 = 0;
            while (true) {
                i = this.length;
                if (i3 >= i) {
                    break;
                }
                cArr[i3] = this.buffer[i3];
                i3++;
            }
            this.buffer = cArr;
            i2 = i;
        }
        cArr[i2] = c;
        this.length = i2 + 1;
    }

    public final void append(String str) {
        for (int i = 0; i < str.length(); i++) {
            append(str.charAt(i));
        }
    }

    public final char charAt(int i) {
        return this.buffer[i];
    }

    public final char[] getBuffer() {
        return this.buffer;
    }

    public final int length() {
        return this.length;
    }

    public final void setCharAt(int i, char c) {
        this.buffer[i] = c;
    }

    public final void setLength(int i) {
        if (i < this.length) {
            this.length = i;
        } else {
            while (i > this.length) {
                append((char) 0);
            }
        }
    }

    public final String toString() {
        return new String(this.buffer, 0, this.length);
    }
}
