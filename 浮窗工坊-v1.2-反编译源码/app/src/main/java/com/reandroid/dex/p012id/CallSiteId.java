package com.reandroid.dex.p012id;

import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.data.EncodedArray;
import com.reandroid.dex.key.ArrayKey;
import com.reandroid.dex.key.ArrayValueKey;
import com.reandroid.dex.key.BootstrapMethodKey;
import com.reandroid.dex.key.CallSiteKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodHandleKey;
import com.reandroid.dex.key.NamedTypeKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeDescriptorKey;
import com.reandroid.dex.reference.DataItemIndirectReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.value.DexValueBlock;
import com.reandroid.dex.value.SectionValue;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class CallSiteId extends IdItem implements Comparable<CallSiteId> {
    private static final int METHOD_HANDLE_INDEX = 0;
    private static final int NAME_INDEX = 1;
    public static final String NAME_PREFIX = ObjectsUtil.m174of("call_site_");
    private static final int TYPE_INDEX = 2;
    private final DataItemIndirectReference<EncodedArray> encodedArrayReference;

    public CallSiteId() {
        super(4);
        this.encodedArrayReference = new DataItemIndirectReference<>(SectionType.ENCODED_ARRAY, this, 0, UsageMarker.USAGE_CALL_SITE);
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public CallSiteKey getKey() {
        CallSiteKey callSiteKey = (CallSiteKey) getLastKey();
        NamedTypeKey nameAndType = getNameAndType();
        BootstrapMethodKey bootstrap = getBootstrap();
        return (callSiteKey == null || !callSiteKey.equals(nameAndType, bootstrap)) ? (CallSiteKey) checkKey(CallSiteKey.create(nameAndType, bootstrap)) : callSiteKey;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        this.encodedArrayReference.setKey(((CallSiteKey) key).toArrayKey());
    }

    public NamedTypeKey getNameAndType() {
        return NamedTypeKey.create(getMethodName(), getType());
    }

    public BootstrapMethodKey getBootstrap() {
        return BootstrapMethodKey.create(getArguments(), getMethodHandle());
    }

    public String callSiteName() {
        return NAME_PREFIX + getIdx();
    }

    public MethodHandleKey getMethodHandle() {
        MethodHandleId methodHandleId = getMethodHandleId();
        if (methodHandleId != null) {
            return methodHandleId.getKey();
        }
        return null;
    }

    public MethodHandleId getMethodHandleId() {
        return (MethodHandleId) getValue(SectionType.METHOD_HANDLE, 0);
    }

    public void setMethodHandle(MethodHandleKey methodHandleKey) {
        if (methodHandleKey.equals(getMethodHandle())) {
            return;
        }
        setKey(getKey().changeMethodHandle(methodHandleKey));
    }

    public StringKey getMethodName() {
        StringId methodNameId = getMethodNameId();
        if (methodNameId != null) {
            return methodNameId.getKey();
        }
        return null;
    }

    public void setMethodName(String str) {
        setMethodName(StringKey.create(str));
    }

    public void setMethodName(StringKey stringKey) {
        if (stringKey.equals(getMethodName())) {
            return;
        }
        setKey(getKey().changeName(stringKey));
    }

    public StringId getMethodNameId() {
        return (StringId) getValue(SectionType.STRING_ID, 1);
    }

    public IdItem getTypeId() {
        return getValue(null, 2);
    }

    public TypeDescriptorKey getType() {
        IdItem typeId = getTypeId();
        if (typeId != null) {
            return (TypeDescriptorKey) typeId.getKey();
        }
        return null;
    }

    public void setProto(TypeDescriptorKey typeDescriptorKey) {
        if (typeDescriptorKey.equals(getType())) {
            return;
        }
        setKey(getKey().changeType(typeDescriptorKey));
    }

    public ArrayValueKey getArguments() {
        int argumentsSize = getArgumentsSize();
        Key[] keyArr = new Key[argumentsSize];
        for (int i = 0; i < argumentsSize; i++) {
            keyArr[i] = getArgument(i);
        }
        return ArrayValueKey.m136of(keyArr);
    }

    public Iterator<DexValueBlock<?>> getArgumentValues() {
        EncodedArray encodedArray = getEncodedArray();
        if (encodedArray != null) {
            return encodedArray.iterator(3, encodedArray.size() - 3);
        }
        return EmptyIterator.m187of();
    }

    public Key getArgument(int i) {
        DexValueBlock<?> argumentValue = getArgumentValue(i);
        if (argumentValue != null) {
            return argumentValue.getKey();
        }
        return null;
    }

    public DexValueBlock<?> getArgumentValue(int i) {
        EncodedArray encodedArray;
        if (i < 0 || (encodedArray = getEncodedArray()) == null) {
            return null;
        }
        return encodedArray.get(i + 3);
    }

    public int getArgumentsSize() {
        int size;
        EncodedArray encodedArray = getEncodedArray();
        if (encodedArray == null || (size = encodedArray.size()) <= 0) {
            return 0;
        }
        return size - 3;
    }

    public void setArguments(ArrayKey<?> arrayKey) {
        if (arrayKey.equals(getArguments())) {
            return;
        }
        setKey(getKey().changeArguments(arrayKey));
    }

    private <T1 extends IdItem> T1 getValue(SectionType<T1> sectionType, int i) {
        EncodedArray encodedArray = getEncodedArray();
        if (encodedArray == null) {
            return null;
        }
        DexValueBlock<?> dexValueBlock = encodedArray.get(i);
        if (!(dexValueBlock instanceof SectionValue)) {
            return null;
        }
        SectionValue sectionValue = (SectionValue) dexValueBlock;
        if (sectionType == null || sectionType == sectionValue.getSectionType()) {
            return (T1) ObjectsUtil.cast(sectionValue.getItem());
        }
        return null;
    }

    public EncodedArray getOrCreateEncodedArray() {
        return this.encodedArrayReference.getOrCreate();
    }

    public EncodedArray getEncodedArray() {
        return this.encodedArrayReference.getItem();
    }

    @Override // com.reandroid.dex.p012id.IdItem
    void cacheItems() {
        this.encodedArrayReference.pullItem();
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        this.encodedArrayReference.refresh();
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        EncodedArray encodedArray = getEncodedArray();
        if (encodedArray == null) {
            return EmptyIterator.m187of();
        }
        return encodedArray.usedIds();
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem
    public SectionType<CallSiteId> getSectionType() {
        return SectionType.CALL_SITE_ID;
    }

    public void merge(CallSiteId callSiteId) {
        if (callSiteId == this) {
            return;
        }
        getOrCreateEncodedArray().merge(callSiteId.getEncodedArray());
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) callSiteName());
        smaliWriter.append('(');
        getMethodNameId().append(smaliWriter);
        smaliWriter.append(", ");
        getTypeId().append(smaliWriter);
        Iterator<DexValueBlock<?>> argumentValues = getArgumentValues();
        while (argumentValues.hasNext()) {
            smaliWriter.append(", ");
            argumentValues.next().append(smaliWriter);
        }
        smaliWriter.append(')');
        getMethodHandle().append(smaliWriter, false);
    }

    @Override // java.lang.Comparable
    public int compareTo(CallSiteId callSiteId) {
        if (callSiteId == this) {
            return 0;
        }
        if (callSiteId == null) {
            return -1;
        }
        int compare = CompareUtil.compare(getMethodHandleId(), callSiteId.getMethodHandleId());
        if (compare != 0) {
            return compare;
        }
        int compare2 = CompareUtil.compare(getArguments(), callSiteId.getArguments());
        if (compare2 != 0) {
            return compare2;
        }
        int compare3 = CompareUtil.compare(getMethodNameId(), callSiteId.getMethodNameId());
        if (compare3 != 0) {
            return compare3;
        }
        IdItem typeId = getTypeId();
        IdItem typeId2 = callSiteId.getTypeId();
        if ((typeId instanceof ProtoId) && (typeId2 instanceof ProtoId)) {
            return CompareUtil.compare((ProtoId) typeId, (ProtoId) typeId2);
        }
        if ((typeId instanceof TypeId) && (typeId2 instanceof TypeId)) {
            return CompareUtil.compare((TypeId) typeId, (TypeId) typeId2);
        }
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return ObjectsUtil.equals(getEncodedArray(), ((CallSiteId) obj).getEncodedArray());
    }

    public int hashCode() {
        EncodedArray encodedArray = getEncodedArray();
        if (encodedArray != null) {
            return encodedArray.hashCode();
        }
        return 0;
    }

    public String toString() {
        return SmaliWriter.toStringSafe(this);
    }
}
