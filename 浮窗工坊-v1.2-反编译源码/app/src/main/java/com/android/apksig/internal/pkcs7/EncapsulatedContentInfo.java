package com.android.apksig.internal.pkcs7;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.android.apksig.internal.asn1.Asn1Class;
import com.android.apksig.internal.asn1.Asn1Field;
import com.android.apksig.internal.asn1.Asn1Tagging;
import com.android.apksig.internal.asn1.Asn1Type;
import java.nio.ByteBuffer;

@Asn1Class(type = Asn1Type.SEQUENCE)
/* loaded from: classes2.dex */
public class EncapsulatedContentInfo {

    @Asn1Field(index = 1, optional = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, tagNumber = 0, tagging = Asn1Tagging.EXPLICIT, type = Asn1Type.OCTET_STRING)
    public ByteBuffer content;

    @Asn1Field(index = 0, type = Asn1Type.OBJECT_IDENTIFIER)
    public String contentType;

    public EncapsulatedContentInfo() {
    }

    public EncapsulatedContentInfo(String contentTypeOid) {
        this.contentType = contentTypeOid;
    }
}
