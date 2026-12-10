package com.reandroid.dex.debug;

import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.StringId;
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
public class DebugStartLocalExtended extends DebugStartLocalBlock {
    private final Base1Ule128IdItemReference<StringId> mSignature;

    public DebugStartLocalExtended() {
        super(1, DebugElementType.START_LOCAL_EXTENDED);
        Base1Ule128IdItemReference<StringId> base1Ule128IdItemReference = new Base1Ule128IdItemReference<>(SectionType.STRING_ID);
        this.mSignature = base1Ule128IdItemReference;
        addChild(4, base1Ule128IdItemReference);
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugElementBlock
    public boolean isValid() {
        return (isRemoved() || this.mSignature.getItem() == null) ? false : true;
    }

    public String getSignature() {
        StringId item = this.mSignature.getItem();
        if (item != null) {
            return item.getString();
        }
        return null;
    }

    public StringKey getSignatureKey() {
        return (StringKey) this.mSignature.getKey();
    }

    public void setSignature(String str) {
        this.mSignature.setKey(StringKey.create(str));
    }

    public void setSignature(StringKey stringKey) {
        this.mSignature.setKey(stringKey);
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        if (isValid()) {
            super.appendLabelName(smaliWriter);
            smaliWriter.append(", ");
            this.mSignature.append(smaliWriter);
        }
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugStartLocalExtended> getElementType() {
        return DebugElementType.START_LOCAL_EXTENDED;
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugElementBlock
    public Iterator<IdItem> usedIds() {
        return CombiningIterator.two(super.usedIds(), SingleIterator.m208of(this.mSignature.getItem()));
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public void merge(DebugElementBlock debugElementBlock) {
        super.merge(debugElementBlock);
        this.mSignature.setKey(((DebugStartLocalExtended) debugElementBlock).mSignature.getKey());
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public void fromSmali(Smali smali) {
        super.fromSmali(smali);
        setSignature(((SmaliDebugLocal) smali).getSignature());
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    int compareDetailElement(DebugElementBlock debugElementBlock) {
        int compareDetailElement = super.compareDetailElement(debugElementBlock);
        return compareDetailElement != 0 ? compareDetailElement : CompareUtil.compare(getSignatureKey(), ((DebugStartLocalExtended) debugElementBlock).getSignatureKey());
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            DebugStartLocalExtended debugStartLocalExtended = (DebugStartLocalExtended) obj;
            if (getFlag() == debugStartLocalExtended.getFlag() && getRegisterNumber() == debugStartLocalExtended.getRegisterNumber() && ObjectsUtil.equals(getName(), debugStartLocalExtended.getName()) && ObjectsUtil.equals(getType(), debugStartLocalExtended.getType()) && ObjectsUtil.equals(getSignature(), debugStartLocalExtended.getSignature())) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public int hashCode() {
        return ((((getFlag() + 31) * 31) + getRegisterNumber()) * 31) + ObjectsUtil.hash(getName(), getType(), getSignature());
    }

    @Override // com.reandroid.dex.debug.DebugStartLocalBlock, com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public String toString() {
        return super.toString() + ", " + this.mSignature;
    }
}
