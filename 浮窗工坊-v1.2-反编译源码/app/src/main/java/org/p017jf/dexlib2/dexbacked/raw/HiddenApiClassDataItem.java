package org.p017jf.dexlib2.dexbacked.raw;

import java.util.Iterator;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.dexbacked.DexBackedClassDef;
import org.p017jf.dexlib2.dexbacked.DexBuffer;
import org.p017jf.dexlib2.dexbacked.DexReader;
import org.p017jf.dexlib2.dexbacked.raw.util.DexAnnotator;
import org.p017jf.dexlib2.iface.Field;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.util.AnnotatedBytes;

/* loaded from: classes3.dex */
public class HiddenApiClassDataItem {
    public static final int OFFSETS_LIST_OFFSET = 4;
    public static final int OFFSET_ITEM_SIZE = 4;
    public static final int SIZE_OFFSET = 0;

    public static SectionAnnotator makeAnnotator(DexAnnotator dexAnnotator, MapItem mapItem) {
        return new SectionAnnotator(dexAnnotator, mapItem) { // from class: org.jf.dexlib2.dexbacked.raw.HiddenApiClassDataItem.1
            @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
            public String getItemName() {
                return "hiddenapi_class_data_item";
            }

            @Override // org.p017jf.dexlib2.dexbacked.raw.SectionAnnotator
            protected void annotateItem(AnnotatedBytes annotatedBytes, int i, String str) {
                int cursor = annotatedBytes.getCursor();
                annotatedBytes.annotate(4, "size = 0x%x", Integer.valueOf(this.dexFile.getDataBuffer().readSmallUint(annotatedBytes.getCursor())));
                int i2 = 0;
                for (DexBackedClassDef dexBackedClassDef : this.dexFile.getClasses()) {
                    annotatedBytes.annotate(0, "[%d] %s", Integer.valueOf(i2), dexBackedClassDef);
                    annotatedBytes.indent();
                    int readSmallUint = this.dexFile.getDataBuffer().readSmallUint(annotatedBytes.getCursor());
                    if (readSmallUint == 0) {
                        annotatedBytes.annotate(4, "offset = 0x%x", Integer.valueOf(readSmallUint));
                    } else {
                        annotatedBytes.annotate(4, "offset = 0x%x (absolute offset: 0x%x)", Integer.valueOf(readSmallUint), Integer.valueOf(cursor + readSmallUint));
                    }
                    int cursor2 = annotatedBytes.getCursor();
                    if (readSmallUint > 0) {
                        annotatedBytes.deindent();
                        annotatedBytes.moveTo(readSmallUint + cursor);
                        DexReader<? extends DexBuffer> readerAt = this.dexFile.getBuffer().readerAt(annotatedBytes.getCursor());
                        Iterator<? extends Field> it = dexBackedClassDef.getStaticFields().iterator();
                        while (it.hasNext()) {
                            annotatedBytes.annotate(0, "%s:", it.next());
                            annotatedBytes.indent();
                            int readSmallUleb128 = readerAt.readSmallUleb128();
                            annotatedBytes.annotateTo(readerAt.getOffset(), "restriction = 0x%x: %s", Integer.valueOf(readSmallUleb128), HiddenApiRestriction.formatHiddenRestrictions(readSmallUleb128));
                            annotatedBytes.deindent();
                        }
                        Iterator<? extends Field> it2 = dexBackedClassDef.getInstanceFields().iterator();
                        while (it2.hasNext()) {
                            annotatedBytes.annotate(0, "%s:", it2.next());
                            annotatedBytes.indent();
                            int readSmallUleb1282 = readerAt.readSmallUleb128();
                            annotatedBytes.annotateTo(readerAt.getOffset(), "restriction = 0x%x: %s", Integer.valueOf(readSmallUleb1282), HiddenApiRestriction.formatHiddenRestrictions(readSmallUleb1282));
                            annotatedBytes.deindent();
                        }
                        Iterator<? extends Method> it3 = dexBackedClassDef.getDirectMethods().iterator();
                        while (it3.hasNext()) {
                            annotatedBytes.annotate(0, "%s:", it3.next());
                            annotatedBytes.indent();
                            int readSmallUleb1283 = readerAt.readSmallUleb128();
                            annotatedBytes.annotateTo(readerAt.getOffset(), "restriction = 0x%x: %s", Integer.valueOf(readSmallUleb1283), HiddenApiRestriction.formatHiddenRestrictions(readSmallUleb1283));
                            annotatedBytes.deindent();
                        }
                        Iterator<? extends Method> it4 = dexBackedClassDef.getVirtualMethods().iterator();
                        while (it4.hasNext()) {
                            annotatedBytes.annotate(0, "%s:", it4.next());
                            annotatedBytes.indent();
                            int readSmallUleb1284 = readerAt.readSmallUleb128();
                            annotatedBytes.annotateTo(readerAt.getOffset(), "restriction = 0x%x: %s", Integer.valueOf(readSmallUleb1284), HiddenApiRestriction.formatHiddenRestrictions(readSmallUleb1284));
                            annotatedBytes.deindent();
                        }
                        annotatedBytes.indent();
                    }
                    annotatedBytes.moveTo(cursor2);
                    annotatedBytes.deindent();
                    i2++;
                }
            }
        };
    }
}
