package com.reandroid.dex.key;

import com.reandroid.dex.key.PrimitiveKey;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.collection.ComputeIterator;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ArrayValueKey extends ArrayKey<Key> {
    private static final ArrayValueKey EMPTY = new ArrayValueKey(EMPTY_ARRAY);

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public /* bridge */ /* synthetic */ ArrayKey clearDuplicates2(Comparator comparator) {
        return clearDuplicates2((Comparator<? super Key>) comparator);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public /* bridge */ /* synthetic */ KeyList clearDuplicates2(Comparator comparator) {
        return clearDuplicates2((Comparator<? super Key>) comparator);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: removeIf */
    public /* bridge */ /* synthetic */ ArrayKey removeIf2(Predicate predicate) {
        return removeIf2((Predicate<? super Key>) predicate);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: removeIf */
    public /* bridge */ /* synthetic */ KeyList removeIf2(Predicate predicate) {
        return removeIf2((Predicate<? super Key>) predicate);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public /* bridge */ /* synthetic */ ArrayKey sort(Comparator comparator) {
        return sort((Comparator<? super Key>) comparator);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public /* bridge */ /* synthetic */ KeyList sort(Comparator comparator) {
        return sort((Comparator<? super Key>) comparator);
    }

    private ArrayValueKey(Key[] keyArr) {
        super(keyArr);
    }

    public Iterator<String> stringValuesIterator() {
        return ComputeIterator.m186of(iterator(StringKey.class), new Function() { // from class: com.reandroid.dex.key.ArrayValueKey$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((StringKey) obj).getString();
            }
        });
    }

    public boolean isStrings() {
        return ArrayKeyHelper.isAllTypeOf(StringKey.class, this);
    }

    public boolean isBytes() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.ByteKey.class, this);
    }

    public boolean isShorts() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.ShortKey.class, this);
    }

    public boolean isIntegers() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.IntegerKey.class, this);
    }

    public boolean isLongs() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.LongKey.class, this);
    }

    public boolean isFloats() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.FloatKey.class, this);
    }

    public boolean isDoubles() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.DoubleKey.class, this);
    }

    public boolean isNumbers() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.NumberKey.class, this);
    }

    public boolean isBooleans() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.BooleanKey.class, this);
    }

    public boolean isChars() {
        return ArrayKeyHelper.isAllTypeOf(PrimitiveKey.CharKey.class, this);
    }

    public boolean isValuesTypeOfKey(Class<? extends Key> cls) {
        return ArrayKeyHelper.isAllTypeOf(cls, this);
    }

    public String[] getStringValues() {
        return ArrayKeyHelper.toStringValues(this);
    }

    public byte[] getByteValues() {
        return ArrayKeyHelper.toByteValues(this);
    }

    public short[] getShortValues() {
        return ArrayKeyHelper.toShortValues(this);
    }

    public int[] getIntegerValues() {
        return ArrayKeyHelper.toIntValues(this);
    }

    public long[] getLongValues() {
        return ArrayKeyHelper.toLongValues(this);
    }

    public float[] getFloatValues() {
        return ArrayKeyHelper.toFloatValues(this);
    }

    public double[] getDoubleValues() {
        return ArrayKeyHelper.toDoubleValues(this);
    }

    public char[] getCharValues() {
        return ArrayKeyHelper.toCharValues(this);
    }

    public boolean[] getBooleanValues() {
        return ArrayKeyHelper.toBooleanValues(this);
    }

    public long[] getNumberValues() {
        return ArrayKeyHelper.toNumberValues(this);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public ArrayValueKey add(Key key) {
        return (ArrayValueKey) super.add((ArrayValueKey) key);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public ArrayValueKey remove(Key key) {
        return (ArrayValueKey) super.remove((ArrayValueKey) key);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: remove */
    public ArrayValueKey remove2(int i) {
        return (ArrayValueKey) super.remove2(i);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: removeIf */
    public ArrayValueKey removeIf2(Predicate<? super Key> predicate) {
        return (ArrayValueKey) super.removeIf2((Predicate) predicate);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public ArrayValueKey set(int i, Key key) {
        return (ArrayValueKey) super.set(i, (int) key);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public ArrayValueKey setSize(int i, Key key) {
        return (ArrayValueKey) super.setSize(i, key);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public ArrayValueKey sort(Comparator<? super Key> comparator) {
        return (ArrayValueKey) super.sort((Comparator) comparator);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public ArrayValueKey clearDuplicates2() {
        return (ArrayValueKey) super.clearDuplicates2();
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public ArrayValueKey clearDuplicates2(Comparator<? super Key> comparator) {
        return (ArrayValueKey) super.clearDuplicates2((Comparator) comparator);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public ArrayValueKey replaceKey(Key key, Key key2) {
        return (ArrayValueKey) super.replaceKey(key, key2);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public ArrayValueKey newInstance2(Key[] keyArr) {
        return m136of(keyArr);
    }

    /* JADX WARN: Type inference failed for: r2v0, types: [com.reandroid.dex.key.Key] */
    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        int size = size();
        smaliWriter.append('{');
        smaliWriter.indentPlus();
        for (int i = 0; i < size; i++) {
            ?? r2 = get(i);
            if (i != 0) {
                smaliWriter.append(',');
            }
            smaliWriter.newLine();
            r2.append(smaliWriter);
        }
        smaliWriter.indentMinus();
        if (size != 0) {
            smaliWriter.newLine();
        }
        smaliWriter.append('}');
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public String toString() {
        return SmaliWriter.toStringSafe(this);
    }

    public static ArrayValueKey empty() {
        return EMPTY;
    }

    /* renamed from: of */
    public static ArrayValueKey m136of(Key... keyArr) {
        if (keyArr == null || keyArr.length == 0) {
            return empty();
        }
        return new ArrayValueKey(keyArr);
    }

    public static ArrayValueKey create(ArrayKey<?> arrayKey) {
        if (arrayKey instanceof ArrayValueKey) {
            return (ArrayValueKey) arrayKey;
        }
        if (arrayKey.isEmpty()) {
            return empty();
        }
        return m136of(arrayKey.getElements());
    }

    public static ArrayValueKey read(SmaliReader smaliReader) throws IOException {
        SmaliParseException.expect(smaliReader, '{');
        return m136of(readElements(smaliReader, '}'));
    }

    public static ArrayValueKey parse(String str) {
        throw new RuntimeException("ArrayValueKey.parse not implemented");
    }

    /* renamed from: of */
    public static ArrayValueKey m137of(String[] strArr) {
        return m136of(ArrayKeyHelper.toStringKeys(strArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m130of(byte[] bArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(bArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m138of(short[] sArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(sArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m134of(int[] iArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(iArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m135of(long[] jArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(jArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m133of(float[] fArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(fArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m132of(double[] dArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(dArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m131of(char[] cArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(cArr));
    }

    /* renamed from: of */
    public static ArrayValueKey m139of(boolean[] zArr) {
        return m136of(ArrayKeyHelper.toPrimitiveKeys(zArr));
    }
}
