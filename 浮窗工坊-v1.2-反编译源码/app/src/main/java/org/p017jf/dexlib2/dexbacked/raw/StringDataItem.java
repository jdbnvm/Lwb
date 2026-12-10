package org.p017jf.dexlib2.dexbacked.raw;

import org.p017jf.dexlib2.dexbacked.DexBuffer;
import org.p017jf.dexlib2.dexbacked.DexReader;
import org.p017jf.dexlib2.dexbacked.raw.util.DexAnnotator;
import org.p017jf.dexlib2.util.AnnotatedBytes;
import org.p017jf.util.StringUtils;

/* loaded from: classes3.dex */
public class StringDataItem {
    public static SectionAnnotator makeAnnotator(DexAnnotator dexAnnotator, MapItem mapItem) {
        return new SectionAnnotator(dexAnnotator, mapItem) { // from class: org.jf.dexlib2.dexbacked.raw.StringDataItem.1
            @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
            public String getItemName() {
                return "string_data_item";
            }

            @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
            protected void annotateItem(AnnotatedBytes annotatedBytes, int i, String str) {
                DexReader<? extends DexBuffer> readerAt = this.dexFile.getBuffer().readerAt(annotatedBytes.getCursor());
                int readSmallUleb128 = readerAt.readSmallUleb128();
                annotatedBytes.annotateTo(readerAt.getOffset(), "utf16_size = %d", Integer.valueOf(readSmallUleb128));
                annotatedBytes.annotateTo(readerAt.getOffset() + 1, "data = \"%s\"", StringUtils.escapeString(readerAt.readString(readSmallUleb128)));
            }
        };
    }
}
