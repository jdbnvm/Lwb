package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.common.IdUsageIterator;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.reference.StringUle128Reference;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliAnnotationElement;
import com.reandroid.dex.smali.model.SmaliValue;
import com.reandroid.dex.value.DexValueBlock;
import com.reandroid.dex.value.DexValueType;
import com.reandroid.dex.value.NullValue;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class AnnotationElement extends FixedBlockContainer implements KeyReference, IdUsageIterator, Comparable<AnnotationElement>, SmaliFormat {
    public static final Creator<AnnotationElement> CREATOR = new Creator() { // from class: com.reandroid.dex.data.AnnotationElement$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new AnnotationElement();
        }
    };
    private final StringUle128Reference elementName;
    private AnnotationElementKey mLastKey;

    public AnnotationElement() {
        super(2);
        StringUle128Reference stringUle128Reference = new StringUle128Reference(StringId.USAGE_METHOD_NAME);
        this.elementName = stringUle128Reference;
        addChild(0, stringUle128Reference);
    }

    @Override // com.reandroid.dex.key.KeyItem
    public AnnotationElementKey getKey() {
        AnnotationElementKey annotationElementKey = this.mLastKey;
        StringKey nameKey = getNameKey();
        Key value = getValue();
        if (annotationElementKey != null && annotationElementKey.equals(nameKey, value)) {
            return annotationElementKey;
        }
        AnnotationElementKey create = AnnotationElementKey.create(nameKey, value);
        this.mLastKey = create;
        return create;
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        AnnotationElementKey annotationElementKey = (AnnotationElementKey) key;
        setName(annotationElementKey.getNameKey());
        setValue(annotationElementKey.getValue());
    }

    public Key getValue() {
        DexValueBlock<?> valueBlock = getValueBlock();
        if (valueBlock != null) {
            return valueBlock.getKey();
        }
        return null;
    }

    public void setValue(Key key) {
        DexValueBlock<?> newInstance = DexValueType.forKey(key).newInstance();
        setValue(newInstance);
        newInstance.setKey(key);
    }

    public DexValueBlock<?> getValueBlock() {
        return (DexValueBlock) getChildes()[1];
    }

    public <T1 extends DexValueBlock<?>> T1 getOrCreateValue(DexValueType<T1> dexValueType) {
        DexValueBlock<?> valueBlock = getValueBlock();
        if (valueBlock == null || valueBlock == NullValue.PLACE_HOLDER || valueBlock.getValueType() != dexValueType) {
            valueBlock = dexValueType.newInstance();
            setValue(valueBlock);
        }
        return (T1) ObjectsUtil.cast(valueBlock);
    }

    public void setValue(DexValueBlock<?> dexValueBlock) {
        addChild(1, dexValueBlock);
    }

    /* renamed from: is */
    public boolean m122is(DexValueType<?> dexValueType) {
        return getValueType() == dexValueType;
    }

    /* renamed from: is */
    public boolean m121is(MethodKey methodKey) {
        return methodKey != null && methodKey.equalsIgnoreReturnType(getMethodKey());
    }

    public DexValueType<?> getValueType() {
        DexValueBlock<?> valueBlock = getValueBlock();
        if (valueBlock != null) {
            return valueBlock.getValueType();
        }
        return null;
    }

    public String getName() {
        return this.elementName.getString();
    }

    public StringKey getNameKey() {
        return this.elementName.getKey();
    }

    public void setName(String str) {
        this.elementName.setString(str);
    }

    public void setName(StringKey stringKey) {
        this.elementName.setKey(stringKey);
    }

    public StringId getNameId() {
        return (StringId) this.elementName.getItem();
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        this.elementName.onReadBytes(blockReader);
        DexValueBlock<?> create = DexValueType.create(blockReader);
        setValue(create);
        create.onReadBytes(blockReader);
    }

    public void replaceKeys(Key key, Key key2) {
        getValueBlock().replaceKeys(key, key2);
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return CombiningIterator.singleOne(getNameId(), getValueBlock().usedIds());
    }

    public void merge(AnnotationElement annotationElement) {
        if (annotationElement == this) {
            return;
        }
        setName(annotationElement.getNameKey());
        DexValueBlock<?> valueBlock = annotationElement.getValueBlock();
        getOrCreateValue(valueBlock.getValueType()).merge(valueBlock);
    }

    public void fromSmali(SmaliAnnotationElement smaliAnnotationElement) {
        setName(smaliAnnotationElement.getName());
        SmaliValue value = smaliAnnotationElement.getValue();
        getOrCreateValue(value.getValueType()).fromSmali(value);
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        StringKey nameKey = getNameKey();
        if (nameKey == null) {
            smaliWriter.appendComment("Error: null element name");
            return;
        }
        DexValueBlock<?> valueBlock = getValueBlock();
        if (valueBlock == null) {
            smaliWriter.appendComment("Error: null element value block");
            return;
        }
        nameKey.appendSimpleName(smaliWriter);
        smaliWriter.append(" = ");
        valueBlock.append(smaliWriter);
    }

    @Override // java.lang.Comparable
    public int compareTo(AnnotationElement annotationElement) {
        if (annotationElement == null) {
            return -1;
        }
        if (annotationElement == this) {
            return 0;
        }
        return SectionTool.compareIdx(getNameId(), annotationElement.getNameId());
    }

    public TypeKey getDataTypeKey() {
        DexValueBlock<?> valueBlock = getValueBlock();
        if (valueBlock != null) {
            return valueBlock.getDataTypeKey();
        }
        return null;
    }

    public TypeKey getParentType() {
        AnnotationItem annotationItem = (AnnotationItem) getParentInstance(AnnotationItem.class);
        if (annotationItem != null) {
            return annotationItem.getType();
        }
        return null;
    }

    public MethodKey getMethodKey() {
        return MethodKey.create(getParentType(), getName(), ProtoKey.emptyParameters(getDataTypeKey()));
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public Iterator<Key> usedKeys() {
        return CombiningIterator.singleOne(getMethodKey(), super.usedKeys());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getNameKey(), getValueBlock());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AnnotationElement)) {
            return false;
        }
        AnnotationElement annotationElement = (AnnotationElement) obj;
        return ObjectsUtil.equals(getNameKey(), annotationElement.getNameKey()) && ObjectsUtil.equals(getValueBlock(), annotationElement.getValueBlock());
    }

    public String toString() {
        return getName() + " = " + getValueBlock();
    }
}
