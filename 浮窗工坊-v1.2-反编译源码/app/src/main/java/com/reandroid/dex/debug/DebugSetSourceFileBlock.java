package com.reandroid.dex.debug;

import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.reference.Base1Ule128IdItemReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDebugSetSourceFile;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class DebugSetSourceFileBlock extends DebugElementBlock {
    private final Base1Ule128IdItemReference<StringId> mName;

    public DebugSetSourceFileBlock() {
        super(1, DebugElementType.SET_SOURCE_FILE);
        Base1Ule128IdItemReference<StringId> base1Ule128IdItemReference = new Base1Ule128IdItemReference<>(SectionType.STRING_ID);
        this.mName = base1Ule128IdItemReference;
        addChild(1, base1Ule128IdItemReference);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public boolean isValid() {
        return (isRemoved() || this.mName.getItem() == null) ? false : true;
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
        this.mName.setKey(StringKey.create(str));
    }

    public void setName(StringKey stringKey) {
        this.mName.setKey(stringKey);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugSetSourceFileBlock> getElementType() {
        return DebugElementType.SET_SOURCE_FILE;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public Iterator<IdItem> usedIds() {
        return SingleIterator.m208of(this.mName.getItem());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void merge(DebugElementBlock debugElementBlock) {
        super.merge(debugElementBlock);
        this.mName.setKey(((DebugSetSourceFileBlock) debugElementBlock).mName.getKey());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void fromSmali(Smali smali) {
        super.fromSmali(smali);
        setName(((SmaliDebugSetSourceFile) smali).getName());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        super.appendLabelName(smaliWriter);
        this.mName.append(smaliWriter);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public String toString() {
        return super.toString() + ", " + this.mName;
    }
}
