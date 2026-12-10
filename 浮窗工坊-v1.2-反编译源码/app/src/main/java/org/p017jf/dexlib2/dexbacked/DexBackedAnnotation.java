package org.p017jf.dexlib2.dexbacked;

import java.util.Set;
import org.p017jf.dexlib2.base.BaseAnnotation;
import org.p017jf.dexlib2.dexbacked.util.VariableSizeSet;

/* loaded from: classes3.dex */
public class DexBackedAnnotation extends BaseAnnotation {
    public final DexBackedDexFile dexFile;
    private final int elementsOffset;
    public final int typeIndex;
    public final int visibility;

    public DexBackedAnnotation(DexBackedDexFile dexBackedDexFile, int i) {
        this.dexFile = dexBackedDexFile;
        DexReader<? extends DexBuffer> readerAt = dexBackedDexFile.getDataBuffer().readerAt(i);
        this.visibility = readerAt.readUbyte();
        this.typeIndex = readerAt.readSmallUleb128();
        this.elementsOffset = readerAt.getOffset();
    }

    @Override // org.p017jf.dexlib2.iface.Annotation
    public int getVisibility() {
        return this.visibility;
    }

    @Override // org.p017jf.dexlib2.iface.Annotation, org.p017jf.dexlib2.iface.BasicAnnotation
    public String getType() {
        return this.dexFile.getTypeSection().get(this.typeIndex);
    }

    @Override // org.p017jf.dexlib2.iface.Annotation, org.p017jf.dexlib2.iface.BasicAnnotation
    public Set<? extends DexBackedAnnotationElement> getElements() {
        DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(this.elementsOffset);
        return new VariableSizeSet<DexBackedAnnotationElement>(this.dexFile.getDataBuffer(), readerAt.getOffset(), readerAt.readSmallUleb128()) { // from class: org.jf.dexlib2.dexbacked.DexBackedAnnotation.1
            @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeSet
            protected /* bridge */ /* synthetic */ DexBackedAnnotationElement readNextItem(DexReader dexReader, int i) {
                return readNextItem2((DexReader<?>) dexReader, i);
            }

            @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeSet
            /* renamed from: readNextItem, reason: avoid collision after fix types in other method */
            protected DexBackedAnnotationElement readNextItem2(DexReader<?> dexReader, int i) {
                return new DexBackedAnnotationElement(DexBackedAnnotation.this.dexFile, dexReader);
            }
        };
    }
}
