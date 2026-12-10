package org.p017jf.dexlib2.analysis.reflection;

import java.util.Set;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.analysis.reflection.util.ReflectionUtils;
import org.p017jf.dexlib2.base.reference.BaseFieldReference;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.Field;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.util.collection.EmptySet;

/* loaded from: classes3.dex */
public class ReflectionField extends BaseFieldReference implements Field {
    private final java.lang.reflect.Field field;

    @Override // org.p017jf.dexlib2.iface.Field
    public EncodedValue getInitialValue() {
        return null;
    }

    public ReflectionField(java.lang.reflect.Field field) {
        this.field = field;
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public int getAccessFlags() {
        return this.field.getModifiers();
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Annotatable
    public Set<? extends Annotation> getAnnotations() {
        return EmptySet.m368of();
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public String getDefiningClass() {
        return ReflectionUtils.javaToDexName(this.field.getDeclaringClass().getName());
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public String getName() {
        return this.field.getName();
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field
    public String getType() {
        return ReflectionUtils.javaToDexName(this.field.getType().getName());
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public Set<HiddenApiRestriction> getHiddenApiRestrictions() {
        return EmptySet.m368of();
    }
}
