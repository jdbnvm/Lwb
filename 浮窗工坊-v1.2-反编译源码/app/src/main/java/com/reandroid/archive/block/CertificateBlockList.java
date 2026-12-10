package com.reandroid.archive.block;

/* loaded from: classes2.dex */
public class CertificateBlockList extends LengthPrefixedList<CertificateBlockV2> {
    public CertificateBlockList() {
        super(false);
    }

    @Override // com.reandroid.arsc.base.BlockCreator
    public CertificateBlockV2 newInstance() {
        return new CertificateBlockV2();
    }
}
