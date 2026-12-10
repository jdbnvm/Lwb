package com.reandroid.archive.block;

import com.reandroid.archive.block.p008v2.SchemeV2;
import com.reandroid.archive.block.p009v3.SchemeV3;
import com.reandroid.archive.block.p009v3.SchemeV31;
import com.reandroid.archive.block.pad.SchemePadding;
import com.reandroid.archive.block.stamp.SchemeStampV1;
import com.reandroid.archive.block.stamp.SchemeStampV2;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.container.SingleBlockContainer;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.p011io.BlockLoad;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class SignatureInfo extends LengthPrefixedBlock implements BlockLoad {
    private final IntegerItem idItem;
    private final SingleBlockContainer<SignatureScheme> schemeContainer;

    public SignatureInfo() {
        super(2, true);
        IntegerItem integerItem = new IntegerItem();
        this.idItem = integerItem;
        SingleBlockContainer<SignatureScheme> singleBlockContainer = new SingleBlockContainer<>();
        this.schemeContainer = singleBlockContainer;
        addChild(integerItem);
        addChild(singleBlockContainer);
        integerItem.setBlockLoad(this);
    }

    public Iterator<CertificateBlock> getCertificates() {
        SignatureScheme signatureScheme = getSignatureScheme();
        if (signatureScheme != null) {
            return signatureScheme.getCertificates();
        }
        return EmptyIterator.m187of();
    }

    public int getIdValue() {
        return this.idItem.get();
    }

    public SignatureId getId() {
        return SignatureId.valueOf(getIdValue());
    }

    public void setId(int i) {
        this.idItem.set(i);
    }

    public void setId(SignatureId signatureId) {
        setId(signatureId == null ? 0 : signatureId.getId());
    }

    public SignatureScheme getSignatureScheme() {
        return this.schemeContainer.getItem();
    }

    public void setSignatureScheme(SignatureScheme signatureScheme) {
        this.schemeContainer.setItem(signatureScheme);
    }

    @Override // com.reandroid.arsc.p011io.BlockLoad
    public void onBlockLoaded(BlockReader blockReader, Block block) throws IOException {
        if (block == this.idItem) {
            onIdLoaded();
        }
    }

    private void onIdLoaded() {
        SignatureScheme unknownScheme;
        SignatureId id = getId();
        if (id == SignatureId.f309V2) {
            unknownScheme = new SchemeV2();
        } else if (id == SignatureId.f310V3) {
            unknownScheme = new SchemeV3();
        } else if (id == SignatureId.V31) {
            unknownScheme = new SchemeV31();
        } else if (id == SignatureId.STAMP_V1) {
            unknownScheme = new SchemeStampV1();
        } else if (id == SignatureId.STAMP_V2) {
            unknownScheme = new SchemeStampV2();
        } else if (id == SignatureId.PADDING) {
            unknownScheme = new SchemePadding();
        } else {
            unknownScheme = new UnknownScheme(id);
        }
        this.schemeContainer.setItem(unknownScheme);
    }

    public void writeRaw(File file) throws IOException {
        File parentFile = file.getParentFile();
        if (parentFile != null && !parentFile.exists()) {
            parentFile.mkdirs();
        }
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        writeBytes(fileOutputStream);
        fileOutputStream.close();
    }

    public File writeRawToDirectory(File file) throws IOException {
        File file2 = new File(file, getIndex() + "_" + getId().toFileName());
        writeRaw(file2);
        return file2;
    }

    public void read(File file) throws IOException {
        super.readBytes(new BlockReader(file));
    }

    @Override // com.reandroid.archive.block.LengthPrefixedBlock
    public String toString() {
        return getId() + ", scheme: " + getSignatureScheme();
    }
}
