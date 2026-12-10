package org.p017jf.dexlib2.dexbacked.util;

import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.p017jf.dexlib2.base.BaseMethodParameter;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.MethodParameter;
import org.p017jf.util.collection.EmptySet;

/* loaded from: classes3.dex */
public class ParameterIterator implements Iterator<MethodParameter> {
    private final Iterator<? extends Set<? extends Annotation>> parameterAnnotations;
    private final Iterator<String> parameterNames;
    private final Iterator<? extends CharSequence> parameterTypes;

    public ParameterIterator(List<? extends CharSequence> list, List<? extends Set<? extends Annotation>> list2, Iterator<String> it) {
        this.parameterTypes = list.iterator();
        this.parameterAnnotations = list2.iterator();
        this.parameterNames = it;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.parameterTypes.hasNext();
    }

    @Override // java.util.Iterator
    public MethodParameter next() {
        final Set<? extends Annotation> m368of;
        final String obj = this.parameterTypes.next().toString();
        if (this.parameterAnnotations.hasNext()) {
            m368of = this.parameterAnnotations.next();
        } else {
            m368of = EmptySet.m368of();
        }
        final String next = this.parameterNames.hasNext() ? this.parameterNames.next() : null;
        return new BaseMethodParameter() { // from class: org.jf.dexlib2.dexbacked.util.ParameterIterator.1
            @Override // org.p017jf.dexlib2.iface.MethodParameter
            public Set<? extends Annotation> getAnnotations() {
                return m368of;
            }

            @Override // org.p017jf.dexlib2.iface.MethodParameter, org.p017jf.dexlib2.iface.debug.LocalInfo
            public String getName() {
                return next;
            }

            @Override // org.p017jf.dexlib2.iface.reference.TypeReference, org.p017jf.dexlib2.iface.ClassDef
            public String getType() {
                return obj;
            }
        };
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }
}
