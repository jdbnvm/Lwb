package org.antlr.runtime;

/* loaded from: classes3.dex */
public class DFA {
    public static final boolean debug = false;
    protected short[] accept;
    protected int decisionNumber;
    protected short[] eof;
    protected short[] eot;
    protected char[] max;
    protected char[] min;
    protected BaseRecognizer recognizer;
    protected short[] special;
    protected short[][] transition;

    protected void error(NoViableAltException noViableAltException) {
    }

    public int specialStateTransition(int i, IntStream intStream) throws NoViableAltException {
        return -1;
    }

    /* JADX WARN: Code restructure failed: missing block: B:30:0x0077, code lost:
    
        return 0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int predict(IntStream intStream) throws RecognitionException {
        short s;
        int mark = intStream.mark();
        int i = 0;
        while (true) {
            try {
                short s2 = this.special[i];
                if (s2 >= 0) {
                    i = specialStateTransition(s2, intStream);
                    if (i == -1) {
                        noViableAlt(i, intStream);
                        break;
                    }
                    intStream.consume();
                } else {
                    short s3 = this.accept[i];
                    if (s3 >= 1) {
                        return s3;
                    }
                    char mo252LA = (char) intStream.mo252LA(1);
                    char c = this.min[i];
                    if (mo252LA >= c && mo252LA <= this.max[i]) {
                        short s4 = this.transition[i][mo252LA - c];
                        if (s4 < 0) {
                            s4 = this.eot[i];
                            if (s4 >= 0) {
                                intStream.consume();
                            } else {
                                noViableAlt(i, intStream);
                                break;
                            }
                        } else {
                            intStream.consume();
                        }
                        i = s4;
                    } else {
                        short s5 = this.eot[i];
                        if (s5 >= 0) {
                            intStream.consume();
                            i = s5;
                        } else {
                            if (mo252LA == 65535 && (s = this.eof[i]) >= 0) {
                                return this.accept[s];
                            }
                            noViableAlt(i, intStream);
                        }
                    }
                }
            } finally {
                intStream.rewind(mark);
            }
        }
    }

    protected void noViableAlt(int i, IntStream intStream) throws NoViableAltException {
        if (this.recognizer.state.backtracking > 0) {
            this.recognizer.state.failed = true;
        } else {
            NoViableAltException noViableAltException = new NoViableAltException(getDescription(), this.decisionNumber, i, intStream);
            error(noViableAltException);
            throw noViableAltException;
        }
    }

    public String getDescription() {
        return "n/a";
    }

    public static short[] unpackEncodedString(String str) {
        int i = 0;
        for (int i2 = 0; i2 < str.length(); i2 += 2) {
            i += str.charAt(i2);
        }
        short[] sArr = new short[i];
        int i3 = 0;
        for (int i4 = 0; i4 < str.length(); i4 += 2) {
            char charAt = str.charAt(i4);
            char charAt2 = str.charAt(i4 + 1);
            int i5 = 1;
            while (i5 <= charAt) {
                sArr[i3] = (short) charAt2;
                i5++;
                i3++;
            }
        }
        return sArr;
    }

    public static char[] unpackEncodedStringToUnsignedChars(String str) {
        int i = 0;
        for (int i2 = 0; i2 < str.length(); i2 += 2) {
            i += str.charAt(i2);
        }
        char[] cArr = new char[i];
        int i3 = 0;
        for (int i4 = 0; i4 < str.length(); i4 += 2) {
            char charAt = str.charAt(i4);
            char charAt2 = str.charAt(i4 + 1);
            int i5 = 1;
            while (i5 <= charAt) {
                cArr[i3] = charAt2;
                i5++;
                i3++;
            }
        }
        return cArr;
    }
}
