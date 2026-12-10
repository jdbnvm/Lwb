package com.reandroid.dex.p012id;

import com.reandroid.dex.data.TypeList;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.reference.IdItemIndirectReference;
import com.reandroid.dex.reference.IdItemIndirectShortReference;
import com.reandroid.dex.reference.IdReference;
import com.reandroid.dex.reference.IndirectStringReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class MethodId extends IdItem implements Comparable<MethodId> {
    private static final int SIZE = 8;
    private final IdItemIndirectReference<TypeId> defining;
    private final IndirectStringReference nameReference;
    private final IdItemIndirectReference<ProtoId> proto;

    public MethodId() {
        super(8);
        this.defining = new IdItemIndirectShortReference(SectionType.TYPE_ID, this, 0, USAGE_METHOD);
        this.proto = new IdItemIndirectShortReference(SectionType.PROTO_ID, this, 2, USAGE_METHOD);
        this.nameReference = new IndirectStringReference(this, 4, StringId.USAGE_METHOD_NAME);
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return CombiningIterator.singleThree(this, SingleIterator.m208of(this.defining.getItem()), SingleIterator.m208of(this.nameReference.getItem()), this.proto.getItem().usedIds());
    }

    public String getName() {
        return this.nameReference.getString();
    }

    public void setName(String str) {
        setName(StringKey.create(str));
    }

    public StringKey getNameKey() {
        return this.nameReference.getKey();
    }

    public void setName(StringKey stringKey) {
        MethodKey key = getKey();
        if (key == null) {
            this.nameReference.setKey(stringKey);
        } else {
            setKey(key.changeName(stringKey));
        }
    }

    IndirectStringReference getNameReference() {
        return this.nameReference;
    }

    public TypeKey getDefining() {
        return (TypeKey) this.defining.getKey();
    }

    public TypeId getDefiningId() {
        return this.defining.getItem();
    }

    public int getParametersCount() {
        ProtoId protoId = getProtoId();
        if (protoId != null) {
            return protoId.getParametersCount();
        }
        return 0;
    }

    public int getParameterRegistersCount() {
        ProtoId protoId = getProtoId();
        if (protoId != null) {
            return protoId.getParameterRegistersCount();
        }
        return 0;
    }

    public TypeListKey getParameters() {
        ProtoId protoId = getProtoId();
        if (protoId != null) {
            return protoId.getParameters();
        }
        return null;
    }

    public TypeList getParameterTypes() {
        ProtoId protoId = getProtoId();
        if (protoId != null) {
            return protoId.getTypeList();
        }
        return null;
    }

    public ProtoId getProtoId() {
        return this.proto.getItem();
    }

    public ProtoKey getProto() {
        return (ProtoKey) this.proto.getKey();
    }

    public TypeKey getReturnType() {
        ProtoId protoId = getProtoId();
        if (protoId != null) {
            return protoId.getReturnType();
        }
        return null;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem
    public SectionType<MethodId> getSectionType() {
        return SectionType.METHOD_ID;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public MethodKey getKey() {
        TypeKey defining = getDefining();
        StringKey nameKey = getNameKey();
        ProtoKey proto = getProto();
        MethodKey methodKey = (MethodKey) getLastKey();
        return (methodKey == null || !methodKey.equals(defining, nameKey, proto)) ? (MethodKey) checkKey(MethodKey.create(defining, nameKey, proto)) : methodKey;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        setKey((MethodKey) key);
    }

    public void setKey(MethodKey methodKey) {
        MethodKey key = getKey();
        if (methodKey.equals(key)) {
            return;
        }
        this.defining.setKey(methodKey.getDeclaring());
        this.nameReference.setKey(methodKey.getNameKey());
        this.proto.setKey(methodKey.getType());
        keyChanged(key);
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        this.defining.refresh();
        this.proto.refresh();
        this.nameReference.refresh();
    }

    @Override // com.reandroid.dex.p012id.IdItem
    void cacheItems() {
        this.defining.pullItem();
        this.proto.pullItem();
        this.nameReference.pullItem();
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        append(smaliWriter, true);
    }

    public void append(SmaliWriter smaliWriter, boolean z) throws IOException {
        if (z) {
            getDefiningId().append(smaliWriter);
            smaliWriter.append("->");
        }
        smaliWriter.append((CharSequence) getName());
        smaliWriter.appendRequired(getProtoId());
    }

    @Override // java.lang.Comparable
    public int compareTo(MethodId methodId) {
        if (methodId == null) {
            return -1;
        }
        int compareTo = this.defining.compareTo((IdReference<TypeId>) methodId.defining);
        if (compareTo != 0) {
            return compareTo;
        }
        int compareTo2 = this.nameReference.compareTo((IdReference) methodId.nameReference);
        return compareTo2 != 0 ? compareTo2 : this.proto.compareTo((IdReference<ProtoId>) methodId.proto);
    }

    public String toString() {
        return getDefiningId() + "->" + getName() + getProtoId();
    }

    public static boolean equals(MethodId methodId, MethodId methodId2) {
        return equals(false, methodId, methodId2);
    }

    public static boolean equals(boolean z, MethodId methodId, MethodId methodId2) {
        if (methodId == methodId2) {
            return true;
        }
        if (methodId == null || !IndirectStringReference.equals(methodId.getNameReference(), methodId2.getNameReference())) {
            return false;
        }
        if (z || TypeId.equals(methodId.getDefiningId(), methodId2.getDefiningId())) {
            return ObjectsUtil.equals(methodId.getParameterTypes(), methodId2.getParameterTypes());
        }
        return false;
    }
}
