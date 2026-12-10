package com.reandroid.dex.debug;

import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.reference.Base1Ule128IdItemReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDebugLocal;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class DebugStartLocalBlock extends DebugRegisterNumber {
    private final Base1Ule128IdItemReference<StringId> mName;
    private final Base1Ule128IdItemReference<TypeId> mType;

    @Override // com.reandroid.dex.debug.DebugRegisterNumber
    public /* bridge */ /* synthetic */ int getRegisterNumber() {
        return super.getRegisterNumber();
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber
    public /* bridge */ /* synthetic */ void setRegister(int i) {
        super.setRegister(i);
    }

    DebugStartLocalBlock(int i, int i2) {
        super(i + 2, i2);
        Base1Ule128IdItemReference<StringId> base1Ule128IdItemReference = new Base1Ule128IdItemReference<>(SectionType.STRING_ID);
        this.mName = base1Ule128IdItemReference;
        Base1Ule128IdItemReference<TypeId> base1Ule128IdItemReference2 = new Base1Ule128IdItemReference<>(SectionType.TYPE_ID);
        this.mType = base1Ule128IdItemReference2;
        addChild(2, base1Ule128IdItemReference);
        addChild(3, base1Ule128IdItemReference2);
    }

    DebugStartLocalBlock(int i, DebugElementType<?> debugElementType) {
        this(i, debugElementType.getFlag());
    }

    public DebugStartLocalBlock() {
        this(0, DebugElementType.START_LOCAL.getFlag());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public boolean isValid() {
        return (isRemoved() || this.mName.getItem() == null || this.mType.getItem() == null) ? false : true;
    }

    public String getName() {
        StringId item = this.mName.getItem();
        if (item != null) {
            return item.getString();
        }
        return null;
    }

    public StringKey getNameKey() {
        return (StringKey) this.mName.getKey();
    }

    public void setName(String str) {
        setName(StringKey.create(str));
    }

    public void setName(StringKey stringKey) {
        this.mName.setKey(stringKey);
    }

    public String getType() {
        TypeId item = this.mType.getItem();
        if (item != null) {
            return item.getName();
        }
        return null;
    }

    public TypeId getTypeId() {
        return this.mType.getItem();
    }

    public TypeKey getTypeKey() {
        return (TypeKey) this.mType.getKey();
    }

    public void setType(String str) {
        this.mType.setKey(TypeKey.create(str));
    }

    public void setType(TypeKey typeKey) {
        this.mType.setKey(typeKey);
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        if (isValid()) {
            getSmaliDirective().append(smaliWriter);
            smaliWriter.appendRegister(getRegisterNumber());
            smaliWriter.append(", ");
            this.mName.append(smaliWriter);
            smaliWriter.append(':');
            this.mType.append(smaliWriter);
        }
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<? extends DebugStartLocalBlock> getElementType() {
        return DebugElementType.START_LOCAL;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public Iterator<IdItem> usedIds() {
        return CombiningIterator.two(SingleIterator.m208of(this.mName.getItem()), SingleIterator.m208of(this.mType.getItem()));
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public void merge(DebugElementBlock debugElementBlock) {
        super.merge(debugElementBlock);
        DebugStartLocalBlock debugStartLocalBlock = (DebugStartLocalBlock) debugElementBlock;
        this.mName.setKey(debugStartLocalBlock.mName.getKey());
        this.mType.setKey(debugStartLocalBlock.mType.getKey());
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public void fromSmali(Smali smali) {
        super.fromSmali(smali);
        SmaliDebugLocal smaliDebugLocal = (SmaliDebugLocal) smali;
        setName(smaliDebugLocal.getName());
        setType(smaliDebugLocal.getType());
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    int compareDetailElement(DebugElementBlock debugElementBlock) {
        int compareDetailElement = super.compareDetailElement(debugElementBlock);
        if (compareDetailElement != 0) {
            return compareDetailElement;
        }
        DebugStartLocalBlock debugStartLocalBlock = (DebugStartLocalBlock) debugElementBlock;
        int compare = CompareUtil.compare(getNameKey(), debugStartLocalBlock.getNameKey());
        return compare != 0 ? compare : CompareUtil.compare(getTypeKey(), debugStartLocalBlock.getTypeKey());
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            DebugStartLocalBlock debugStartLocalBlock = (DebugStartLocalBlock) obj;
            if (getFlag() == debugStartLocalBlock.getFlag() && getRegisterNumber() == debugStartLocalBlock.getRegisterNumber() && ObjectsUtil.equals(getName(), debugStartLocalBlock.getName()) && ObjectsUtil.equals(getType(), debugStartLocalBlock.getType())) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public int hashCode() {
        return ((((getFlag() + 31) * 31) + getRegisterNumber()) * 31) + ObjectsUtil.hash(getName(), getType());
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public String toString() {
        return super.toString() + ", " + this.mName + ':' + this.mType;
    }
}
