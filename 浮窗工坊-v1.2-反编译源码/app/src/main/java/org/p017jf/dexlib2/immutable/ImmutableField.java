package org.p017jf.dexlib2.immutable;

import java.util.Collection;
import java.util.Set;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.base.reference.BaseFieldReference;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.Field;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.immutable.value.ImmutableEncodedValue;
import org.p017jf.dexlib2.immutable.value.ImmutableEncodedValueFactory;
import org.p017jf.util.ImmutableConverter;
import org.p017jf.util.ImmutableUtils;
import org.p017jf.util.collection.ArraySet;
import org.p017jf.util.collection.SetUtil;

/* loaded from: classes3.dex */
public class ImmutableField extends BaseFieldReference implements Field {
    private static final ImmutableConverter<ImmutableField, Field> CONVERTER = new ImmutableConverter<ImmutableField, Field>() { // from class: org.jf.dexlib2.immutable.ImmutableField.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.p017jf.util.ImmutableConverter
        public boolean isImmutable(Field field) {
            return field instanceof ImmutableField;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.p017jf.util.ImmutableConverter
        public ImmutableField makeImmutable(Field field) {
            return ImmutableField.m274of(field);
        }
    };
    protected final int accessFlags;
    protected final Set<? extends ImmutableAnnotation> annotations;
    protected final String definingClass;
    protected final Set<HiddenApiRestriction> hiddenApiRestrictions;
    protected final ImmutableEncodedValue initialValue;
    protected final String name;
    protected final String type;

    public ImmutableField(String str, String str2, String str3, int i, EncodedValue encodedValue, Collection<? extends Annotation> collection, Set<HiddenApiRestriction> set) {
        this.definingClass = str;
        this.name = str2;
        this.type = str3;
        this.accessFlags = i;
        this.initialValue = ImmutableEncodedValueFactory.ofNullable(encodedValue);
        this.annotations = ImmutableAnnotation.immutableSetOf(collection);
        this.hiddenApiRestrictions = set == null ? SetUtil.m371of() : ArraySet.copyOf((Collection) set);
    }

    public ImmutableField(String str, String str2, String str3, int i, ImmutableEncodedValue immutableEncodedValue, Set<? extends ImmutableAnnotation> set, Set<HiddenApiRestriction> set2) {
        this.definingClass = str;
        this.name = str2;
        this.type = str3;
        this.accessFlags = i;
        this.initialValue = immutableEncodedValue;
        this.annotations = ImmutableUtils.nullToEmptySet(set);
        this.hiddenApiRestrictions = ImmutableUtils.nullToEmptySet(set2);
    }

    /* renamed from: of */
    public static ImmutableField m274of(Field field) {
        if (field instanceof ImmutableField) {
            return (ImmutableField) field;
        }
        return new ImmutableField(field.getDefiningClass(), field.getName(), field.getType(), field.getAccessFlags(), field.getInitialValue(), field.getAnnotations(), field.getHiddenApiRestrictions());
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public String getDefiningClass() {
        return this.definingClass;
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public String getName() {
        return this.name;
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field
    public String getType() {
        return this.type;
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public int getAccessFlags() {
        return this.accessFlags;
    }

    @Override // org.p017jf.dexlib2.iface.Field
    public EncodedValue getInitialValue() {
        return this.initialValue;
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Annotatable
    public Set<? extends ImmutableAnnotation> getAnnotations() {
        return this.annotations;
    }

    @Override // org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
    public Set<HiddenApiRestriction> getHiddenApiRestrictions() {
        return this.hiddenApiRestrictions;
    }

    public static Set<ImmutableField> immutableSetOf(Iterable<? extends Field> iterable) {
        return CONVERTER.toSortedSet(iterable);
    }
}
