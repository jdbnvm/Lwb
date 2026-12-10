package org.p017jf.dexlib2.writer.builder;

import org.p017jf.dexlib2.base.BaseAnnotationElement;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.writer.builder.BuilderEncodedValues;

/* loaded from: classes3.dex */
public class BuilderAnnotationElement extends BaseAnnotationElement {
    final BuilderStringReference name;
    final BuilderEncodedValues.BuilderEncodedValue value;

    public BuilderAnnotationElement(BuilderStringReference builderStringReference, BuilderEncodedValues.BuilderEncodedValue builderEncodedValue) {
        this.name = builderStringReference;
        this.value = builderEncodedValue;
    }

    @Override // org.p017jf.dexlib2.iface.AnnotationElement
    public String getName() {
        return this.name.getString();
    }

    @Override // org.p017jf.dexlib2.iface.AnnotationElement
    public EncodedValue getValue() {
        return this.value;
    }
}
