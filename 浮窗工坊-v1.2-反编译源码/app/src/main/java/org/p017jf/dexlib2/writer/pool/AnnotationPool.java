package org.p017jf.dexlib2.writer.pool;

import java.util.Collection;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.AnnotationElement;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.writer.AnnotationSection;

/* loaded from: classes3.dex */
public class AnnotationPool extends BaseOffsetPool<Annotation> implements AnnotationSection<CharSequence, CharSequence, Annotation, AnnotationElement, EncodedValue> {
    public AnnotationPool(DexPool dexPool) {
        super(dexPool);
    }

    public void intern(Annotation annotation) {
        if (((Integer) this.internedItems.put(annotation, 0)) == null) {
            ((TypePool) this.dexPool.typeSection).intern(annotation.getType());
            for (AnnotationElement annotationElement : annotation.getElements()) {
                ((StringPool) this.dexPool.stringSection).intern(annotationElement.getName());
                this.dexPool.internEncodedValue(annotationElement.getValue());
            }
        }
    }

    @Override // org.p017jf.dexlib2.writer.AnnotationSection
    public int getVisibility(Annotation annotation) {
        return annotation.getVisibility();
    }

    @Override // org.p017jf.dexlib2.writer.AnnotationSection
    public CharSequence getType(Annotation annotation) {
        return annotation.getType();
    }

    @Override // org.p017jf.dexlib2.writer.AnnotationSection
    public Collection<? extends AnnotationElement> getElements(Annotation annotation) {
        return annotation.getElements();
    }

    @Override // org.p017jf.dexlib2.writer.AnnotationSection
    public CharSequence getElementName(AnnotationElement annotationElement) {
        return annotationElement.getName();
    }

    @Override // org.p017jf.dexlib2.writer.AnnotationSection
    public EncodedValue getElementValue(AnnotationElement annotationElement) {
        return annotationElement.getValue();
    }
}
