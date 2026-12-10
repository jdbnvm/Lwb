package org.p017jf.util;

import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;

/* loaded from: classes3.dex */
public final class TwoColumnOutput {
    private String[] leftLines;
    private final int leftWidth;
    private final Writer out;
    private String[] rightLines;
    private final int rightWidth;
    private final String spacer;

    public TwoColumnOutput(Writer writer, int i, int i2, String str) {
        this.leftLines = null;
        this.rightLines = null;
        if (i < 1) {
            throw new IllegalArgumentException("leftWidth < 1");
        }
        if (i2 < 1) {
            throw new IllegalArgumentException("rightWidth < 1");
        }
        this.out = writer;
        this.leftWidth = i;
        this.rightWidth = i2;
        this.spacer = str;
    }

    public TwoColumnOutput(OutputStream outputStream, int i, int i2, String str) {
        this(new OutputStreamWriter(outputStream), i, i2, str);
    }

    public void write(String str, String str2) throws IOException {
        String str3;
        int i;
        this.leftLines = StringWrapper.wrapString(str, this.leftWidth, this.leftLines);
        String[] wrapString = StringWrapper.wrapString(str2, this.rightWidth, this.rightLines);
        this.rightLines = wrapString;
        int length = this.leftLines.length;
        int length2 = wrapString.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length && i2 >= length2) {
                return;
            }
            String str4 = null;
            if (i2 < length) {
                str3 = this.leftLines[i2];
                if (str3 == null) {
                    length = i2;
                }
            } else {
                str3 = null;
            }
            if (i2 < length2 && (str4 = this.rightLines[i2]) == null) {
                length2 = i2;
            }
            if (str3 != null || str4 != null) {
                if (str3 != null) {
                    this.out.write(str3);
                    i = str3.length();
                } else {
                    i = 0;
                }
                int i3 = this.leftWidth - i;
                if (i3 > 0) {
                    writeSpaces(this.out, i3);
                }
                this.out.write(this.spacer);
                if (str4 != null) {
                    this.out.write(str4);
                }
                this.out.write(10);
            }
            i2++;
        }
    }

    private static void writeSpaces(Writer writer, int i) throws IOException {
        while (i > 0) {
            writer.write(32);
            i--;
        }
    }
}
