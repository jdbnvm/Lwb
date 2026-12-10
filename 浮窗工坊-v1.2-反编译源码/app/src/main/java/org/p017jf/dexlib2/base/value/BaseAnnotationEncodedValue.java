package org.p017jf.dexlib2.base.value;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.value.AnnotationEncodedValue;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.util.CollectionUtils;

/* loaded from: classes3.dex */
public abstract class BaseAnnotationEncodedValue implements AnnotationEncodedValue {
    @Override // org.p017jf.dexlib2.iface.value.EncodedValue
    public int getValueType() {
        return 29;
    }

    @Override // org.p017jf.dexlib2.iface.value.AnnotationEncodedValue
    public int hashCode() {
        return (getType().hashCode() * 31) + getElements().hashCode();
    }

    @Override // org.p017jf.dexlib2.iface.value.AnnotationEncodedValue
    public boolean equals(Object obj) {
        if (obj instanceof AnnotationEncodedValue) {
            AnnotationEncodedValue annotationEncodedValue = (AnnotationEncodedValue) obj;
            if (getType().equals(annotationEncodedValue.getType()) && getElements().equals(annotationEncodedValue.getElements())) {
                return true;
            }
        }
        return false;
    }

    @Override // org.p017jf.dexlib2.iface.value.AnnotationEncodedValue, java.lang.Comparable
    public int compareTo(EncodedValue encodedValue) {
        int compare = Integer.compare(getValueType(), encodedValue.getValueType());
        if (compare != 0) {
            return compare;
        }
        AnnotationEncodedValue annotationEncodedValue = (AnnotationEncodedValue) encodedValue;
        int compareTo = getType().compareTo(annotationEncodedValue.getType());
        return compareTo != 0 ? compareTo : CollectionUtils.compareAsSet(getElements(), annotationEncodedValue.getElements());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getEncodedValue(this);
    }
}
