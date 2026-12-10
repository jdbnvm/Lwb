package com.reandroid.arsc.item;

import androidx.core.view.MotionEventCompat;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.coder.ThreeByteCharsetDecoder;
import com.reandroid.arsc.coder.XmlSanitizer;
import com.reandroid.arsc.item.StyleItem;
import com.reandroid.arsc.list.StringItemList;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.pool.StringPool;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HashSetStore;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.xml.StyleDocument;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CharsetDecoder;
import java.nio.charset.StandardCharsets;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class StringItem extends StringBlock implements JSONConvert<JSONObject>, Comparable<StringItem> {
    private Object mReferencedSet;
    private StyleItem mStyleItem;
    private boolean mUtf8;
    private static final CharsetDecoder UTF16LE_DECODER = StandardCharsets.UTF_16LE.newDecoder();
    private static final CharsetDecoder DECODER_3B = ThreeByteCharsetDecoder.INSTANCE;
    public static final String NAME_string = ObjectsUtil.m174of("string");
    public static final String NAME_style = ObjectsUtil.m174of("style");
    private static final Predicate<Object> NON_STYLE_INDEX = new Predicate() { // from class: com.reandroid.arsc.item.StringItem$$ExternalSyntheticLambda1
        @Override // java.util.function.Predicate
        public final boolean test(Object obj) {
            return StringItem.lambda$static$1(obj);
        }
    };

    public StringItem(boolean z) {
        this.mUtf8 = z;
    }

    public StyleDocument getStyleDocument() {
        if (hasStyle()) {
            return getStyle().build(get());
        }
        return null;
    }

    public <T extends Block> Iterator<T> getUsers(Class<T> cls) {
        return getUsers(cls, null);
    }

    public <T extends Block> Iterator<T> getUsers(final Class<T> cls, final Predicate<T> predicate) {
        return ComputeIterator.m186of(getReferences(), new Function() { // from class: com.reandroid.arsc.item.StringItem$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return StringItem.lambda$getUsers$0(cls, predicate, (ReferenceItem) obj);
            }
        });
    }

    static /* synthetic */ Block lambda$getUsers$0(Class cls, Predicate predicate, ReferenceItem referenceItem) {
        Block referredParent = referenceItem.getReferredParent(cls);
        if (referredParent == null) {
            return null;
        }
        if (predicate == null || predicate.test(referredParent)) {
            return referredParent;
        }
        return null;
    }

    public void removeReference(ReferenceItem referenceItem) {
        this.mReferencedSet = HashSetStore.remove(this.mReferencedSet, referenceItem);
    }

    public void clearReferences() {
        this.mReferencedSet = HashSetStore.clear(this.mReferencedSet);
    }

    public boolean hasReference() {
        ensureStringLinkUnlocked();
        return HashSetStore.containsIf(this.mReferencedSet, NON_STYLE_INDEX);
    }

    public int getReferencesSize() {
        return HashSetStore.size(this.mReferencedSet);
    }

    public Iterator<ReferenceItem> getReferences() {
        ensureStringLinkUnlocked();
        return HashSetStore.iterator(this.mReferencedSet);
    }

    void ensureStringLinkUnlocked() {
        StringPool stringPool = (StringPool) getParentInstance(StringPool.class);
        if (stringPool != null) {
            stringPool.ensureStringLinkUnlockedInternal();
        }
    }

    public void addReference(ReferenceItem referenceItem) {
        if (referenceItem != null) {
            this.mReferencedSet = HashSetStore.add(this.mReferencedSet, referenceItem);
            int index = getIndex();
            if (referenceItem.get() != index) {
                referenceItem.set(index);
            }
        }
    }

    private void reUpdateReferences(int i) {
        Iterator clonedIterator = HashSetStore.clonedIterator(this.mReferencedSet);
        while (clonedIterator.hasNext()) {
            ((ReferenceItem) clonedIterator.next()).set(i);
        }
    }

    public void onRemoved() {
        clearStyle();
        setParent(null);
    }

    @Override // com.reandroid.arsc.base.Block
    public void onIndexChanged(int i, int i2) {
        reUpdateReferences(i2);
    }

    @Override // com.reandroid.arsc.item.StringBlock
    protected void onStringChanged(String str, String str2) {
        super.onStringChanged(str, str2);
        StringItemList stringItemList = (StringItemList) getParentInstance(StringItemList.class);
        if (stringItemList != null) {
            stringItemList.onStringChanged(str, this);
        }
    }

    public void serializeText(XmlSerializer xmlSerializer) throws IOException {
        serializeText(xmlSerializer, false);
    }

    public void serializeText(XmlSerializer xmlSerializer, boolean z) throws IOException {
        String escapeSpecialCharacter;
        String str = get();
        if (str == null) {
            return;
        }
        if (z) {
            escapeSpecialCharacter = XmlSanitizer.escapeDecodedValue(str);
        } else {
            escapeSpecialCharacter = XmlSanitizer.escapeSpecialCharacter(str);
        }
        xmlSerializer.text(escapeSpecialCharacter);
    }

    public void serializeAttribute(XmlSerializer xmlSerializer, String str, String str2) throws IOException {
        String str3 = get();
        if (str3 == null) {
            str3 = "";
        }
        xmlSerializer.attribute(str, str2, XmlSanitizer.escapeSpecialCharacter(str3));
    }

    public String getHtml() {
        String str = get();
        if (str == null) {
            return null;
        }
        StyleItem style = getStyle();
        return style == null ? str : style.applyStyle(str, false, false);
    }

    public String getXml() {
        return getXml(false);
    }

    public String getXml(boolean z) {
        String str = get();
        if (str == null) {
            return null;
        }
        StyleItem style = getStyle();
        return style == null ? str : style.applyStyle(str, true, z);
    }

    @Override // com.reandroid.arsc.item.StringBlock, com.reandroid.arsc.item.StringReference
    public void set(String str) {
        StyleItem style;
        boolean z = str == null;
        setNull(z);
        if (z && (style = getStyle()) != null) {
            style.clearStyle();
        }
        super.set(str);
    }

    public void set(StyleDocument styleDocument) {
        String xml = getXml();
        if (countBytes() == 0) {
            xml = null;
        }
        clearStyle();
        set(styleDocument.getStyledString(), false);
        if (styleDocument.hasElements()) {
            getOrCreateStyle().parse(styleDocument);
        }
        onStringChanged(xml, getXml());
    }

    public void set(JSONObject jSONObject) {
        String xml = getXml();
        if (countBytes() == 0) {
            xml = null;
        }
        clearStyle();
        set(jSONObject.getString(NAME_string), false);
        JSONObject optJSONObject = jSONObject.optJSONObject(NAME_style);
        if (optJSONObject != null) {
            getOrCreateStyle().fromJson(optJSONObject);
        }
        onStringChanged(xml, getXml());
    }

    public boolean isUtf8() {
        return this.mUtf8;
    }

    public void setUtf8(boolean z) {
        if (z != this.mUtf8) {
            this.mUtf8 = z;
            if (countBytes() != 0) {
                writeStringBytes(get());
            }
        }
    }

    @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        if (blockReader.available() < 4) {
            return;
        }
        setBytesLength(calculateReadLength(blockReader), false);
        blockReader.readFully(getBytesInternal());
        onBytesChanged();
    }

    int calculateReadLength(BlockReader blockReader) throws IOException {
        int[] decodeUtf16StringByteLength;
        if (blockReader.available() < 4) {
            return blockReader.available();
        }
        byte[] bArr = new byte[4];
        blockReader.readFully(bArr);
        blockReader.offset(-4);
        if (isUtf8()) {
            decodeUtf16StringByteLength = decodeUtf8StringByteLength(bArr);
        } else {
            decodeUtf16StringByteLength = decodeUtf16StringByteLength(bArr);
        }
        return decodeUtf16StringByteLength[0] + decodeUtf16StringByteLength[1] + (isUtf8() ? 1 : 2);
    }

    @Override // com.reandroid.arsc.item.StringBlock
    protected String decodeString(byte[] bArr) {
        return decodeString(bArr, this.mUtf8);
    }

    @Override // com.reandroid.arsc.item.StringBlock
    protected byte[] encodeString(String str) {
        if (this.mUtf8) {
            return encodeUtf8ToBytes(str);
        }
        return encodeUtf16ToBytes(str);
    }

    private String decodeString(byte[] bArr, boolean z) {
        int[] decodeUtf16StringByteLength;
        CharsetDecoder charsetDecoder;
        if (isNullBytes(bArr)) {
            if (bArr == null || bArr.length == 0) {
                return null;
            }
            return "";
        }
        if (z) {
            decodeUtf16StringByteLength = decodeUtf8StringByteLength(bArr);
            charsetDecoder = UTF8_DECODER;
        } else {
            decodeUtf16StringByteLength = decodeUtf16StringByteLength(bArr);
            charsetDecoder = UTF16LE_DECODER;
        }
        try {
            return charsetDecoder.decode(ByteBuffer.wrap(bArr, decodeUtf16StringByteLength[0], decodeUtf16StringByteLength[1])).toString();
        } catch (CharacterCodingException unused) {
            if (z) {
                return this.tryThreeByteDecoder(bArr, decodeUtf16StringByteLength[0], decodeUtf16StringByteLength[1]);
            }
            return new String(bArr, decodeUtf16StringByteLength[0], decodeUtf16StringByteLength[1], StandardCharsets.UTF_16LE);
        }
    }

    private String tryThreeByteDecoder(byte[] bArr, int i, int i2) {
        try {
            return DECODER_3B.decode(ByteBuffer.wrap(bArr, i, i2)).toString();
        } catch (CharacterCodingException unused) {
            return new String(bArr, i, i2, StandardCharsets.UTF_8);
        }
    }

    public boolean hasStyle() {
        StyleItem style = getStyle();
        if (style != null) {
            return style.hasSpans();
        }
        return false;
    }

    public StyleItem getStyle() {
        return this.mStyleItem;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public StyleItem getOrCreateStyle() {
        StyleItem style = getStyle();
        if (style != null) {
            return style;
        }
        linkStyleItemInternal((StyleItem) ((StringPool) getParentInstance(StringPool.class)).getStyleArray().createNext());
        return getStyle();
    }

    public void linkStyleItemInternal(StyleItem styleItem) {
        if (styleItem == null) {
            throw new NullPointerException("Can not link null style item");
        }
        StyleItem styleItem2 = this.mStyleItem;
        if (styleItem2 == styleItem) {
            return;
        }
        if (styleItem2 != null) {
            throw new IllegalStateException("Style item is already linked");
        }
        this.mStyleItem = styleItem;
        styleItem.setStringItemInternal(this);
    }

    public void unlinkStyleItemInternal(StyleItem styleItem) {
        StyleItem styleItem2 = this.mStyleItem;
        if (styleItem2 == null) {
            return;
        }
        if (styleItem != styleItem2) {
            throw new IllegalStateException("Wrong style item");
        }
        this.mStyleItem = null;
        styleItem.setStringItemInternal(null);
    }

    private void clearStyle() {
        StyleItem style = getStyle();
        if (style != null) {
            style.clearStyle();
        }
    }

    public void transferReferences(StringItem stringItem) {
        if (stringItem == this || stringItem == null || getParent() != stringItem.getParent() || getIndex() < 0 || stringItem.getIndex() < 0) {
            return;
        }
        Iterator clonedIterator = HashSetStore.clonedIterator(stringItem.mReferencedSet);
        while (clonedIterator.hasNext()) {
            ReferenceItem referenceItem = (ReferenceItem) clonedIterator.next();
            if (isTransferable(referenceItem)) {
                stringItem.removeReference(referenceItem);
                addReference(referenceItem);
            }
        }
    }

    private boolean isTransferable(ReferenceItem referenceItem) {
        return !(referenceItem instanceof WeakStringReference);
    }

    public boolean merge(StringItem stringItem) {
        if (!canMerge(stringItem)) {
            return false;
        }
        clearStyle();
        set(stringItem.get(), false);
        StyleItem style = stringItem.getStyle();
        if (style != null && style.hasSpans()) {
            getOrCreateStyle().merge(style);
        }
        onStringChanged(null, getXml());
        return true;
    }

    boolean canMerge(StringItem stringItem) {
        if (stringItem != null && stringItem != this) {
            Block block = (Block) getParentInstance(StringItemList.class);
            Block block2 = (Block) stringItem.getParentInstance(StringItemList.class);
            if (block != null && block2 != null && block != block2) {
                return true;
            }
        }
        return false;
    }

    public boolean equalsValue(StyleDocument styleDocument) {
        if (styleDocument == null) {
            return isNull();
        }
        if (hasStyle()) {
            return styleDocument.equals(getStyleDocument());
        }
        if (styleDocument.hasElements()) {
            return false;
        }
        return ObjectsUtil.equals(getXml(), styleDocument.getXml());
    }

    public boolean equalsValue(String str) {
        if (str == null) {
            return isNull();
        }
        return str.equals(getXml());
    }

    @Override // java.lang.Comparable
    public int compareTo(StringItem stringItem) {
        if (stringItem == null) {
            return -1;
        }
        if (stringItem == this) {
            return 0;
        }
        int compareStringValue = compareStringValue(stringItem);
        return compareStringValue != 0 ? compareStringValue : compareReferences(stringItem);
    }

    public int compareStringValue(StringItem stringItem) {
        int compare = CompareUtil.compare(hasStyle(), stringItem.hasStyle()) * (-1);
        return compare != 0 ? compare : CompareUtil.compare(get(), stringItem.get());
    }

    public int compareReferences(StringItem stringItem) {
        return CompareUtil.compare(stringItem.getReferencesSize(), getReferencesSize());
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(NAME_string, get());
        if (hasStyle()) {
            jSONObject.put(NAME_style, getStyle().toJson());
        }
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        set(jSONObject);
    }

    @Override // com.reandroid.arsc.item.StringBlock
    public String toString() {
        String xml = getXml();
        if (xml == null) {
            return getIndex() + ": NULL";
        }
        StringPool stringPool = (StringPool) getParentInstance(StringPool.class);
        if (stringPool != null && !stringPool.isStringLinkLocked()) {
            return getIndex() + ": USED BY=" + getReferencesSize() + "{" + xml + "}";
        }
        return getIndex() + ":" + xml;
    }

    private static int[] decodeUtf8StringByteLength(byte[] bArr) {
        int i = (bArr[0] & 128) != 0 ? 2 : 1;
        int i2 = bArr[i];
        int i3 = i + 1;
        if ((i2 & 128) != 0) {
            i2 = ((i2 & 127) << 8) + (bArr[i3] & 255);
            i3 = i + 2;
        }
        return new int[]{i3, i2};
    }

    private static int[] decodeUtf16StringByteLength(byte[] bArr) {
        int i = ((bArr[1] & 255) << 8) | (bArr[0] & 255);
        if ((32768 & i) != 0) {
            return new int[]{4, (((i & 32767) << 16) + (((bArr[3] & 255) << 8) + (bArr[2] & 255))) << 1};
        }
        return new int[]{2, i << 1};
    }

    static boolean isNullBytes(byte[] bArr) {
        if (bArr == null) {
            return true;
        }
        int length = bArr.length;
        if (length < 2) {
            return true;
        }
        for (int i = 2; i < length; i++) {
            if (bArr[i] != 0) {
                return false;
            }
        }
        return true;
    }

    private static byte[] encodeUtf8ToBytes(String str) {
        byte[] bArr;
        byte[] bytesInternal;
        byte[] bArr2 = new byte[2];
        if (str != null) {
            byte[] bytes = str.getBytes(StandardCharsets.UTF_8);
            int length = bytes.length;
            if ((65408 & length) != 0) {
                int i = length & 255;
                byte[] bArr3 = {(byte) (r8 | 128), (byte) r0, (byte) (((length - i) >> 8) | 128), (byte) i};
                int length2 = str.length();
                int i2 = length2 & 255;
                int i3 = (length2 - i2) >> 8;
                bytesInternal = bArr3;
            } else {
                bytesInternal = new ShortItem((short) length).getBytesInternal();
                bytesInternal[1] = bytesInternal[0];
                bytesInternal[0] = (byte) str.length();
            }
            bArr = bytes;
            bArr2 = bytesInternal;
        } else {
            bArr = new byte[0];
        }
        return addBytes(bArr2, bArr, new byte[1]);
    }

    private static byte[] encodeUtf16ToBytes(String str) {
        byte[] bytesInternal;
        if (str == null) {
            return null;
        }
        byte[] utf16Bytes = getUtf16Bytes(str);
        int length = utf16Bytes.length / 2;
        if ((length & (-32768)) != 0) {
            int i = length & 255;
            int i2 = length - i;
            int i3 = i2 & MotionEventCompat.ACTION_POINTER_INDEX_MASK;
            int i4 = i2 - i3;
            bytesInternal = new byte[]{(byte) r3, (byte) (((i4 & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8) | 128), (byte) i, (byte) (i3 >> 8)};
            int i5 = i4 & 255;
        } else {
            bytesInternal = new ShortItem((short) length).getBytesInternal();
        }
        return addBytes(bytesInternal, utf16Bytes, new byte[2]);
    }

    static byte[] getUtf16Bytes(String str) {
        return str.getBytes(StandardCharsets.UTF_16LE);
    }

    private static byte[] addBytes(byte[] bArr, byte[] bArr2, byte[] bArr3) {
        int i;
        if (bArr == null && bArr2 == null && bArr3 == null) {
            return null;
        }
        int length = bArr != null ? bArr.length : 0;
        if (bArr2 != null) {
            length += bArr2.length;
        }
        if (bArr3 != null) {
            length += bArr3.length;
        }
        byte[] bArr4 = new byte[length];
        if (bArr != null) {
            i = bArr.length;
            System.arraycopy(bArr, 0, bArr4, 0, i);
        } else {
            i = 0;
        }
        if (bArr2 != null) {
            System.arraycopy(bArr2, 0, bArr4, i, bArr2.length);
            i += bArr2.length;
        }
        if (bArr3 != null) {
            System.arraycopy(bArr3, 0, bArr4, i, bArr3.length);
        }
        return bArr4;
    }

    static /* synthetic */ boolean lambda$static$1(Object obj) {
        return !(obj instanceof StyleItem.StyleIndexReference);
    }
}
