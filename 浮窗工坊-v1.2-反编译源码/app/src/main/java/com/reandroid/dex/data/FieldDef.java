package com.reandroid.dex.data;

import com.reandroid.dex.base.DexException;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.NullValueKey;
import com.reandroid.dex.key.PrimitiveKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.FieldId;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.FieldProgram;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliField;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class FieldDef extends Def<FieldId> implements FieldProgram {
    private Key cachedStaticValue;

    public FieldDef() {
        super(0, SectionType.FIELD_ID);
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public FieldKey getKey() {
        FieldId id = getId();
        if (id != null) {
            return id.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.FieldProgram
    public Key getStaticValue() {
        StaticFieldDefArray staticFieldDefArray = (StaticFieldDefArray) getParentInstance(StaticFieldDefArray.class);
        if (staticFieldDefArray != null) {
            return staticFieldDefArray.getStaticValue(this);
        }
        return null;
    }

    public void setStaticValue(Key key) {
        StaticFieldDefArray staticFieldDefArray = (StaticFieldDefArray) getParentInstance(StaticFieldDefArray.class);
        if (staticFieldDefArray == null) {
            throw new DexException("Not a member of StaticFieldDefArray: " + Modifier.toString(getModifiers()) + getKey());
        }
        staticFieldDefArray.setStaticValue(this, key);
        validateStaticValue();
    }

    Key cachedStaticValue() {
        return this.cachedStaticValue;
    }

    void cachedStaticValue(Key key) {
        this.cachedStaticValue = key;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        FieldKey key = getKey();
        if (key == null) {
            throw new IOException("Null FieldKey");
        }
        smaliWriter.newLine();
        getSmaliDirective().append(smaliWriter);
        smaliWriter.appendModifiers(getModifiers());
        key.appendDefinition(smaliWriter);
        appendStaticValue(smaliWriter);
        AnnotationSetKey annotation = getAnnotation();
        if (annotation.isEmpty()) {
            return;
        }
        smaliWriter.indentPlus();
        annotation.append(smaliWriter);
        smaliWriter.indentMinus();
        getSmaliDirective().appendEnd(smaliWriter);
    }

    private void appendStaticValue(SmaliWriter smaliWriter) throws IOException {
        Key staticValue = getStaticValue();
        if (staticValue != null) {
            if (isNonDefaultValue(staticValue) || !isInitializedInStaticConstructor()) {
                smaliWriter.append(" = ");
                staticValue.append(smaliWriter);
            }
        }
    }

    private boolean isNonDefaultValue(Key key) {
        if (key instanceof PrimitiveKey) {
            return ((PrimitiveKey) key).getValueAsLong() != 0;
        }
        return !(key instanceof NullValueKey);
    }

    public boolean isInitializedInStaticConstructor() {
        StaticFieldDefArray staticFieldDefArray = (StaticFieldDefArray) getParentInstance(StaticFieldDefArray.class);
        if (staticFieldDefArray != null) {
            return staticFieldDefArray.isInitializedInStaticConstructor(this);
        }
        return false;
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return SingleIterator.m208of(getId());
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.common.IdDefinition, com.reandroid.dex.common.IdUsageIterator
    public boolean uses(Key key) {
        FieldKey key2 = getKey();
        if (key.equals(key2)) {
            return false;
        }
        if (key2.uses(key)) {
            return true;
        }
        return key.equals(getStaticValue());
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public Iterator<Key> usedKeys() {
        return CombiningIterator.singleOne(getKey(), SingleIterator.m208of(getStaticValue()));
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        validateStaticValue();
    }

    public void validateStaticValue() {
        Key staticValue = getStaticValue();
        if (staticValue != null) {
            FieldKey key = getKey();
            if (!isStatic()) {
                throw new DexException("Instance field could not have initial value: " + Modifier.toString(getAccessFlags()) + " " + key + " = " + SmaliWriter.toStringSafe(staticValue));
            }
            TypeKey type = key.getType();
            boolean z = staticValue instanceof PrimitiveKey;
            if (type.isPrimitive() != z) {
                throw new DexException("Mismatch in type object vs primitive for value: " + SmaliWriter.toStringSafe(staticValue) + ", in field: " + key + "\n");
            }
            if (z) {
                TypeKey valueType = ((PrimitiveKey) staticValue).valueType();
                if (!type.equals(valueType)) {
                    throw new DexException("Mismatch in type: " + type + " vs " + valueType + ", for value: " + SmaliWriter.toStringSafe(staticValue) + ", in field: " + key);
                }
            } else if (type.isPrimitive()) {
                throw new DexException("Mismatch in type: " + type + " vs L , for value: " + SmaliWriter.toStringSafe(staticValue) + ", in field: " + key);
            }
        }
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.FIELD;
    }

    @Override // com.reandroid.dex.data.Def
    public void merge(Def<?> def) {
        super.merge(def);
        Key staticValue = ((FieldDef) def).getStaticValue();
        if (staticValue != null) {
            setStaticValue(staticValue);
        }
    }

    @Override // com.reandroid.dex.data.Def
    public void fromSmali(Smali smali) {
        SmaliField smaliField = (SmaliField) smali;
        setKey(smaliField.getKey());
        setAccessFlagsValue(smaliField.getAccessFlagsValue());
        addHiddenApiFlags(smaliField.getHiddenApiFlags());
        if (smaliField.hasAnnotation()) {
            setAnnotation(smaliField.getAnnotationSetKey());
        }
        Key staticValue = smaliField.getStaticValue();
        if (staticValue != null) {
            setStaticValue(staticValue);
        }
    }

    @Override // com.reandroid.dex.data.Def
    public SmaliField toSmali() {
        SmaliField smaliField = new SmaliField();
        smaliField.setKey(getKey());
        smaliField.setAccessFlagsValue(getAccessFlagsValue());
        smaliField.setHiddenApiFlagsValue(getHiddenApiFlagsValue());
        smaliField.setStaticValue(getStaticValue());
        smaliField.setAnnotation(getAnnotation());
        return smaliField;
    }

    public String toString() {
        return SmaliWriter.toStringSafe(this);
    }
}
