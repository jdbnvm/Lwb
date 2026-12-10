package org.p017jf.dexlib2.writer.builder;

import java.util.Set;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.base.reference.BaseFieldReference;
import org.p017jf.dexlib2.iface.Field;
import org.p017jf.dexlib2.writer.builder.BuilderEncodedValues;

/* loaded from: classes3.dex */
public class BuilderField extends BaseFieldReference implements Field {
    final int accessFlags;
    final BuilderAnnotationSet annotations;
    final BuilderFieldReference fieldReference;
    Set<HiddenApiRestriction> hiddenApiRestrictions;
    final BuilderEncodedValues.BuilderEncodedValue initialValue;

    BuilderField(BuilderFieldReference builderFieldReference, int i, BuilderEncodedValues.BuilderEncodedValue builderEncodedValue, BuilderAnnotationSet builderAnnotationSet, Set<HiddenApiRestriction> set) {
        this.fieldReference = builderFieldReference;
        this.accessFlags = i;
        this.initialValue = builderEncodedValue;
        this.annotations = builderAnnotationSet;
        this.hiddenApiRestrictions = set;
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public int getAccessFlags() {
        return this.accessFlags;
    }

    @Override // org.p017jf.dexlib2.iface.Field
    public BuilderEncodedValues.BuilderEncodedValue getInitialValue() {
        return this.initialValue;
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Annotatable
    public BuilderAnnotationSet getAnnotations() {
        return this.annotations;
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public String getDefiningClass() {
        return this.fieldReference.definingClass.getType();
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public String getName() {
        return this.fieldReference.name.getString();
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field
    public String getType() {
        return this.fieldReference.fieldType.getType();
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public Set<HiddenApiRestriction> getHiddenApiRestrictions() {
        return this.hiddenApiRestrictions;
    }
}
