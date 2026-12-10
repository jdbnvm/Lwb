package org.p017jf.util;

import java.io.PrintStream;
import java.text.BreakIterator;
import java.util.Iterator;

/* loaded from: classes3.dex */
public class StringWrapper {
    public static Iterable<String> wrapStringOnBreaks(final String str, final int i) {
        final BreakIterator lineInstance = BreakIterator.getLineInstance();
        lineInstance.setText(str);
        return new Iterable<String>() { // from class: org.jf.util.StringWrapper.1
            @Override // java.lang.Iterable
            public Iterator<String> iterator() {
                return new Iterator<String>() { // from class: org.jf.util.StringWrapper.1.1
                    private String nextLine;
                    private int currentLineStart = 0;
                    private boolean nextLineSet = false;

                    @Override // java.util.Iterator
                    public boolean hasNext() {
                        if (!this.nextLineSet) {
                            calculateNext();
                        }
                        return this.nextLine != null;
                    }

                    private void calculateNext() {
                        int last;
                        C15071 c15071;
                        int i2;
                        int i3 = this.currentLineStart;
                        do {
                            i3 = lineInstance.following(i3);
                            if (i3 == -1) {
                                last = lineInstance.last();
                                if (last <= this.currentLineStart) {
                                    this.nextLine = null;
                                    this.nextLineSet = true;
                                    return;
                                }
                            } else {
                                int i4 = i3 - this.currentLineStart;
                                int i5 = i;
                                c15071 = C15071.this;
                                if (i4 > i5) {
                                    last = lineInstance.preceding(i3);
                                    int i6 = this.currentLineStart;
                                    if (last <= i6) {
                                        last = i + i6;
                                    }
                                } else {
                                    i2 = i3 - 1;
                                }
                            }
                            this.nextLine = str.substring(this.currentLineStart, last);
                            this.nextLineSet = true;
                            this.currentLineStart = last;
                            return;
                        } while (str.charAt(i2) != '\n');
                        this.nextLine = str.substring(this.currentLineStart, i2);
                        this.nextLineSet = true;
                        this.currentLineStart = i3;
                    }

                    @Override // java.util.Iterator
                    public String next() {
                        String str2 = this.nextLine;
                        this.nextLine = null;
                        this.nextLineSet = false;
                        return str2;
                    }

                    @Override // java.util.Iterator
                    public void remove() {
                        throw new UnsupportedOperationException();
                    }
                };
            }
        };
    }

    public static String[] wrapString(String str, int i, String[] strArr) {
        int i2;
        if (strArr == null) {
            strArr = new String[(int) (((str.length() / i) * 1.5d) + 1.0d)];
        }
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        while (i3 < str.length()) {
            if (str.charAt(i3) == '\n') {
                i2 = i5 + 1;
                strArr = addString(strArr, str.substring(i4, i3), i5);
                i4 = i3 + 1;
            } else if (i3 - i4 == i) {
                i2 = i5 + 1;
                strArr = addString(strArr, str.substring(i4, i3), i5);
                i4 = i3;
            } else {
                i3++;
            }
            i5 = i2;
            i3++;
        }
        if (i4 != i3 || i3 == 0) {
            strArr = addString(strArr, str.substring(i4), i5, strArr.length + 1);
            i5++;
        }
        if (i5 < strArr.length) {
            strArr[i5] = null;
        }
        return strArr;
    }

    private static String[] addString(String[] strArr, String str, int i) {
        if (i >= strArr.length) {
            strArr = enlargeArray(strArr, (int) Math.ceil((strArr.length + 1) * 1.5d));
        }
        strArr[i] = str;
        return strArr;
    }

    private static String[] addString(String[] strArr, String str, int i, int i2) {
        if (i >= strArr.length) {
            strArr = enlargeArray(strArr, i2);
        }
        strArr[i] = str;
        return strArr;
    }

    private static String[] enlargeArray(String[] strArr, int i) {
        String[] strArr2 = new String[i];
        System.arraycopy(strArr, 0, strArr2, 0, strArr.length);
        return strArr2;
    }

    public static void printWrappedString(PrintStream printStream, String str, int i) {
        Iterator<String> it = wrapStringOnBreaks(str, i).iterator();
        while (it.hasNext()) {
            printStream.println(it.next());
        }
    }
}
