package com.android.apksig.internal.jar;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.jar.Attributes;

/* loaded from: classes2.dex */
public class ManifestParser {
    private static final byte[] EMPTY_BYTE_ARRAY = new byte[0];
    private byte[] mBufferedLine;
    private int mEndOffset;
    private final byte[] mManifest;
    private int mOffset;

    public ManifestParser(byte[] data) {
        this(data, 0, data.length);
    }

    public ManifestParser(byte[] data, int offset, int length) {
        this.mManifest = data;
        this.mOffset = offset;
        this.mEndOffset = offset + length;
    }

    public List<Section> readAllSections() {
        ArrayList arrayList = new ArrayList();
        while (true) {
            Section readSection = readSection();
            if (readSection == null) {
                return arrayList;
            }
            arrayList.add(readSection);
        }
    }

    public Section readSection() {
        int i;
        String readAttribute;
        do {
            i = this.mOffset;
            readAttribute = readAttribute();
            if (readAttribute == null) {
                return null;
            }
        } while (readAttribute.length() == 0);
        ArrayList arrayList = new ArrayList();
        arrayList.add(parseAttr(readAttribute));
        while (true) {
            String readAttribute2 = readAttribute();
            if (readAttribute2 == null || readAttribute2.length() == 0) {
                break;
            }
            arrayList.add(parseAttr(readAttribute2));
        }
        return new Section(i, this.mOffset - i, arrayList);
    }

    private static Attribute parseAttr(String attr) {
        int indexOf = attr.indexOf(": ");
        if (indexOf == -1) {
            return new Attribute(attr, "");
        }
        return new Attribute(attr.substring(0, indexOf), attr.substring(indexOf + ": ".length()));
    }

    private String readAttribute() {
        byte[] readAttributeBytes = readAttributeBytes();
        if (readAttributeBytes == null) {
            return null;
        }
        if (readAttributeBytes.length == 0) {
            return "";
        }
        return new String(readAttributeBytes, StandardCharsets.UTF_8);
    }

    private byte[] readAttributeBytes() {
        byte[] bArr = this.mBufferedLine;
        if (bArr != null && bArr.length == 0) {
            this.mBufferedLine = null;
            return EMPTY_BYTE_ARRAY;
        }
        byte[] readLine = readLine();
        if (readLine == null) {
            byte[] bArr2 = this.mBufferedLine;
            if (bArr2 == null) {
                return null;
            }
            this.mBufferedLine = null;
            return bArr2;
        }
        int length = readLine.length;
        byte[] bArr3 = this.mBufferedLine;
        if (length == 0) {
            byte[] bArr4 = EMPTY_BYTE_ARRAY;
            if (bArr3 == null) {
                return bArr4;
            }
            this.mBufferedLine = bArr4;
            return bArr3;
        }
        if (bArr3 != null) {
            if (readLine.length == 0 || readLine[0] != 32) {
                this.mBufferedLine = readLine;
                return bArr3;
            }
            this.mBufferedLine = null;
            readLine = concat(bArr3, readLine, 1, readLine.length - 1);
        }
        while (true) {
            byte[] readLine2 = readLine();
            if (readLine2 == null) {
                return readLine;
            }
            if (readLine2.length == 0) {
                this.mBufferedLine = EMPTY_BYTE_ARRAY;
                return readLine;
            }
            if (readLine2[0] == 32) {
                readLine = concat(readLine, readLine2, 1, readLine2.length - 1);
            } else {
                this.mBufferedLine = readLine2;
                return readLine;
            }
        }
    }

    private static byte[] concat(byte[] arr1, byte[] arr2, int offset2, int length2) {
        byte[] bArr = new byte[arr1.length + length2];
        System.arraycopy(arr1, 0, bArr, 0, arr1.length);
        System.arraycopy(arr2, offset2, bArr, arr1.length, length2);
        return bArr;
    }

    private byte[] readLine() {
        int i;
        int i2;
        int i3 = this.mOffset;
        if (i3 >= this.mEndOffset) {
            return null;
        }
        int i4 = i3;
        while (true) {
            i = this.mEndOffset;
            if (i4 >= i) {
                i4 = -1;
                i2 = -1;
                break;
            }
            byte[] bArr = this.mManifest;
            byte b = bArr[i4];
            if (b == 13) {
                i2 = i4 + 1;
                if (i2 < i && bArr[i2] == 10) {
                    i2 = i4 + 2;
                }
            } else {
                if (b == 10) {
                    i2 = i4 + 1;
                    break;
                }
                i4++;
            }
        }
        if (i4 == -1) {
            i4 = i;
        } else {
            i = i2;
        }
        this.mOffset = i;
        if (i4 == i3) {
            return EMPTY_BYTE_ARRAY;
        }
        return Arrays.copyOfRange(this.mManifest, i3, i4);
    }

    public static class Attribute {
        private final String mName;
        private final String mValue;

        public Attribute(String name, String value) {
            this.mName = name;
            this.mValue = value;
        }

        public String getName() {
            return this.mName;
        }

        public String getValue() {
            return this.mValue;
        }
    }

    public static class Section {
        private final List<Attribute> mAttributes;
        private final String mName;
        private final int mSizeBytes;
        private final int mStartOffset;

        public Section(int startOffset, int sizeBytes, List<Attribute> attrs) {
            String str;
            this.mStartOffset = startOffset;
            this.mSizeBytes = sizeBytes;
            if (!attrs.isEmpty()) {
                Attribute attribute = attrs.get(0);
                if ("Name".equalsIgnoreCase(attribute.getName())) {
                    str = attribute.getValue();
                    this.mName = str;
                    this.mAttributes = Collections.unmodifiableList(new ArrayList(attrs));
                }
            }
            str = null;
            this.mName = str;
            this.mAttributes = Collections.unmodifiableList(new ArrayList(attrs));
        }

        public String getName() {
            return this.mName;
        }

        public int getStartOffset() {
            return this.mStartOffset;
        }

        public int getSizeBytes() {
            return this.mSizeBytes;
        }

        public List<Attribute> getAttributes() {
            return this.mAttributes;
        }

        public String getAttributeValue(Attributes.Name name) {
            return getAttributeValue(name.toString());
        }

        public String getAttributeValue(String name) {
            for (Attribute attribute : this.mAttributes) {
                if (attribute.getName().equalsIgnoreCase(name)) {
                    return attribute.getValue();
                }
            }
            return null;
        }
    }
}
