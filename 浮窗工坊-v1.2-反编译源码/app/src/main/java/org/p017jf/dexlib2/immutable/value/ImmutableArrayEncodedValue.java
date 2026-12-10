package org.p017jf.dexlib2.immutable.value;

import java.util.Collection;
import java.util.List;
import org.p017jf.dexlib2.base.value.BaseArrayEncodedValue;
import org.p017jf.dexlib2.iface.value.ArrayEncodedValue;
import org.p017jf.dexlib2.iface.value.EncodedValue;

/* loaded from: classes3.dex */
public class ImmutableArrayEncodedValue extends BaseArrayEncodedValue implements ImmutableEncodedValue {
    protected final List<? extends ImmutableEncodedValue> value;

    public ImmutableArrayEncodedValue(Collection<? extends EncodedValue> collection) {
        this.value = ImmutableEncodedValueFactory.immutableListOf(collection);
    }

    public ImmutableArrayEncodedValue(List<ImmutableEncodedValue> list) {
        this.value = list;
    }

    /* renamed from: of */
    public static ImmutableArrayEncodedValue m336of(ArrayEncodedValue arrayEncodedValue) {
        if (arrayEncodedValue instanceof ImmutableArrayEncodedValue) {
            return (ImmutableArrayEncodedValue) arrayEncodedValue;
        }
        return new ImmutableArrayEncodedValue(arrayEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.ArrayEncodedValue
    public List<? extends ImmutableEncodedValue> getValue() {
        return this.value;
    }
}
