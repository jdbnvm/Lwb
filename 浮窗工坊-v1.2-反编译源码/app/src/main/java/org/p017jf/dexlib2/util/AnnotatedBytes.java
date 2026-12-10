package org.p017jf.dexlib2.util;

import java.io.IOException;
import java.io.Writer;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.Hex;
import org.p017jf.util.StringUtils;
import org.p017jf.util.TwoColumnOutput;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class AnnotatedBytes {
    private int cursor;
    private int indentLevel;
    private int outputWidth;
    private TreeMap<Integer, AnnotationEndpoint> annotatations = new TreeMap<>();
    private int hexCols = 8;
    private int startLimit = -1;
    private int endLimit = -1;

    public AnnotatedBytes(int i) {
        this.outputWidth = i;
    }

    public void moveTo(int i) {
        this.cursor = i;
    }

    public void moveBy(int i) {
        this.cursor += i;
    }

    public void annotateTo(int i, String str, Object... objArr) {
        annotate(i - this.cursor, str, objArr);
    }

    /* JADX WARN: Removed duplicated region for block: B:42:0x012f  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0141  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x014e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void annotate(int i, String str, Object... objArr) {
        AnnotationItem annotationItem;
        AnnotationEndpoint annotationEndpoint;
        Map.Entry<Integer, AnnotationEndpoint> higherEntry;
        AnnotationItem annotationItem2;
        int i2;
        int i3;
        int i4 = this.startLimit;
        if (i4 != -1 && (i2 = this.endLimit) != -1 && ((i3 = this.cursor) < i4 || i3 >= i2)) {
            throw new ExceptionWithContext("Annotating outside the parent bounds", new Object[0]);
        }
        if (objArr != null && objArr.length > 0) {
            str = String.format(str, objArr);
        }
        int i5 = this.cursor;
        int i6 = i5 + i;
        AnnotationEndpoint annotationEndpoint2 = this.annotatations.get(Integer.valueOf(i5));
        if (annotationEndpoint2 == null) {
            Map.Entry<Integer, AnnotationEndpoint> lowerEntry = this.annotatations.lowerEntry(Integer.valueOf(this.cursor));
            if (lowerEntry != null && (annotationItem2 = lowerEntry.getValue().rangeAnnotation) != null) {
                int i7 = this.cursor;
                throw new ExceptionWithContext("Cannot add annotation %s, due to existing annotation %s", formatAnnotation(i7, Integer.valueOf(i + i7), str), formatAnnotation(lowerEntry.getKey().intValue(), annotationItem2.annotation));
            }
        } else if (i > 0 && (annotationItem = annotationEndpoint2.rangeAnnotation) != null) {
            int i8 = this.cursor;
            throw new ExceptionWithContext("Cannot add annotation %s, due to existing annotation %s", formatAnnotation(i8, Integer.valueOf(i + i8), str), formatAnnotation(this.cursor, annotationItem.annotation));
        }
        if (i > 0 && (higherEntry = this.annotatations.higherEntry(Integer.valueOf(this.cursor))) != null) {
            int intValue = higherEntry.getKey().intValue();
            if (intValue < i6) {
                AnnotationEndpoint value = higherEntry.getValue();
                AnnotationItem annotationItem3 = value.rangeAnnotation;
                if (annotationItem3 != null) {
                    int i9 = this.cursor;
                    throw new ExceptionWithContext("Cannot add annotation %s, due to existing annotation %s", formatAnnotation(i9, Integer.valueOf(i + i9), str), formatAnnotation(intValue, annotationItem3.annotation));
                }
                if (value.pointAnnotations.size() > 0) {
                    int i10 = this.cursor;
                    throw new ExceptionWithContext("Cannot add annotation %s, due to existing annotation %s", formatAnnotation(i10, Integer.valueOf(i + i10), str), formatAnnotation(intValue, Integer.valueOf(intValue), value.pointAnnotations.get(0).annotation));
                }
                int i11 = this.cursor;
                throw new ExceptionWithContext("Cannot add annotation %s, due to existing annotation endpoint at %d", formatAnnotation(i11, Integer.valueOf(i + i11), str), Integer.valueOf(intValue));
            }
            if (intValue == i6) {
                annotationEndpoint = higherEntry.getValue();
                if (annotationEndpoint2 == null) {
                    annotationEndpoint2 = new AnnotationEndpoint();
                    this.annotatations.put(Integer.valueOf(this.cursor), annotationEndpoint2);
                }
                if (i != 0) {
                    annotationEndpoint2.pointAnnotations.add(new AnnotationItem(this.indentLevel, str));
                } else {
                    annotationEndpoint2.rangeAnnotation = new AnnotationItem(this.indentLevel, str);
                    if (annotationEndpoint == null) {
                        this.annotatations.put(Integer.valueOf(i6), new AnnotationEndpoint());
                    }
                }
                this.cursor += i;
            }
        }
        annotationEndpoint = null;
        if (annotationEndpoint2 == null) {
        }
        if (i != 0) {
        }
        this.cursor += i;
    }

    private String formatAnnotation(int i, String str) {
        return formatAnnotation(i, this.annotatations.higherKey(Integer.valueOf(i)), str);
    }

    private String formatAnnotation(int i, Integer num, String str) {
        if (num != null) {
            return String.format("[0x%x, 0x%x) \"%s\"", Integer.valueOf(i), num, str);
        }
        return String.format("[0x%x, ) \"%s\"", Integer.valueOf(i), str);
    }

    public void indent() {
        this.indentLevel++;
    }

    public void deindent() {
        int i = this.indentLevel - 1;
        this.indentLevel = i;
        if (i < 0) {
            this.indentLevel = 0;
        }
    }

    public int getCursor() {
        return this.cursor;
    }

    private static class AnnotationEndpoint {
        public final List<AnnotationItem> pointAnnotations;
        public AnnotationItem rangeAnnotation;

        private AnnotationEndpoint() {
            this.pointAnnotations = ListUtil.newArrayList();
            this.rangeAnnotation = null;
        }
    }

    private static class AnnotationItem {
        public final String annotation;
        public final int indentLevel;

        public AnnotationItem(int i, String str) {
            this.indentLevel = i;
            this.annotation = str;
        }
    }

    public int getAnnotationWidth() {
        int i = this.hexCols;
        return this.outputWidth - (((i << 1) + 8) + (i / 2));
    }

    public void writeAnnotations(Writer writer, byte[] bArr, int i) throws IOException {
        int annotationWidth = getAnnotationWidth();
        int i2 = (this.outputWidth - annotationWidth) - 1;
        String repeat = StringUtils.repeat(" ", 1000);
        TwoColumnOutput twoColumnOutput = new TwoColumnOutput(writer, i2, annotationWidth, "|");
        Integer[] numArr = (Integer[]) this.annotatations.keySet().toArray(new Integer[this.annotatations.size()]);
        AnnotationEndpoint[] annotationEndpointArr = (AnnotationEndpoint[]) this.annotatations.values().toArray(new AnnotationEndpoint[this.annotatations.size()]);
        int i3 = 0;
        while (true) {
            String str = "";
            if (i3 >= numArr.length - 1) {
                break;
            }
            int intValue = numArr[i3].intValue();
            int i4 = i3 + 1;
            int intValue2 = numArr[i4].intValue();
            AnnotationEndpoint annotationEndpoint = annotationEndpointArr[i3];
            for (AnnotationItem annotationItem : annotationEndpoint.pointAnnotations) {
                twoColumnOutput.write("", repeat.substring(0, annotationItem.indentLevel << 1) + annotationItem.annotation);
            }
            AnnotationItem annotationItem2 = annotationEndpoint.rangeAnnotation;
            if (annotationItem2 != null) {
                str = repeat.substring(0, annotationItem2.indentLevel << 1) + annotationItem2.annotation;
            }
            int i5 = intValue + i;
            twoColumnOutput.write(Hex.dump(bArr, i5, intValue2 - intValue, i5, this.hexCols, 6), str);
            i3 = i4;
        }
        int intValue3 = numArr[numArr.length - 1].intValue();
        if (intValue3 < bArr.length) {
            int i6 = intValue3 + i;
            twoColumnOutput.write(Hex.dump(bArr, i6, (bArr.length - i) - intValue3, i6, this.hexCols, 6), "");
        }
    }

    public void setLimit(int i, int i2) {
        this.startLimit = i;
        this.endLimit = i2;
    }

    public void clearLimit() {
        this.startLimit = -1;
        this.endLimit = -1;
    }
}
