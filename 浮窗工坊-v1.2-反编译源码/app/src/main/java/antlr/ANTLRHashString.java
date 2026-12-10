package antlr;

/* loaded from: classes2.dex */
public class ANTLRHashString {
    private static final int prime = 151;
    private char[] buf;
    private int len;
    private CharScanner lexer;

    /* renamed from: s */
    private String f198s;

    public ANTLRHashString(char[] cArr, int i, CharScanner charScanner) {
        this.lexer = charScanner;
        setBuffer(cArr, i);
    }

    public ANTLRHashString(CharScanner charScanner) {
        this.lexer = charScanner;
    }

    public ANTLRHashString(String str, CharScanner charScanner) {
        this.lexer = charScanner;
        setString(str);
    }

    private final char charAt(int i) {
        String str = this.f198s;
        return str != null ? str.charAt(i) : this.buf[i];
    }

    public boolean equals(Object obj) {
        ANTLRHashString aNTLRHashString;
        if (!(obj instanceof ANTLRHashString) && !(obj instanceof String)) {
            return false;
        }
        if (obj instanceof String) {
            aNTLRHashString = new ANTLRHashString((String) obj, this.lexer);
        } else {
            aNTLRHashString = (ANTLRHashString) obj;
        }
        int length = length();
        if (aNTLRHashString.length() != length) {
            return false;
        }
        if (this.lexer.getCaseSensitiveLiterals()) {
            for (int i = 0; i < length; i++) {
                if (charAt(i) != aNTLRHashString.charAt(i)) {
                    return false;
                }
            }
            return true;
        }
        for (int i2 = 0; i2 < length; i2++) {
            if (this.lexer.toLower(charAt(i2)) != this.lexer.toLower(aNTLRHashString.charAt(i2))) {
                return false;
            }
        }
        return true;
    }

    public int hashCode() {
        int length = length();
        int i = 0;
        if (this.lexer.getCaseSensitiveLiterals()) {
            int i2 = 0;
            while (i < length) {
                i2 = (i2 * 151) + charAt(i);
                i++;
            }
            return i2;
        }
        int i3 = 0;
        while (i < length) {
            i3 = (i3 * 151) + this.lexer.toLower(charAt(i));
            i++;
        }
        return i3;
    }

    private final int length() {
        String str = this.f198s;
        return str != null ? str.length() : this.len;
    }

    public void setBuffer(char[] cArr, int i) {
        this.buf = cArr;
        this.len = i;
        this.f198s = null;
    }

    public void setString(String str) {
        this.f198s = str;
        this.buf = null;
    }
}
