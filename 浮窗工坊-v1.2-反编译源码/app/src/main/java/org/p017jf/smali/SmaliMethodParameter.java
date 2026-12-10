package org.p017jf.smali;

import java.util.Comparator;
import java.util.Set;
import org.p017jf.dexlib2.base.BaseMethodParameter;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.util.collection.EmptySet;

/* loaded from: classes3.dex */
public class SmaliMethodParameter extends BaseMethodParameter implements WithRegister {
    public static final Comparator<WithRegister> COMPARATOR = new Comparator<WithRegister>() { // from class: org.jf.smali.SmaliMethodParameter.1
        @Override // java.util.Comparator
        public int compare(WithRegister withRegister, WithRegister withRegister2) {
            return Integer.compare(withRegister.getRegister(), withRegister2.getRegister());
        }
    };
    public Set<? extends Annotation> annotations = EmptySet.m368of();
    public String name;
    public final int register;
    public final String type;

    @Override // org.p017jf.dexlib2.base.BaseMethodParameter, org.p017jf.dexlib2.iface.MethodParameter, org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getSignature() {
        return null;
    }

    public SmaliMethodParameter(int i, String str) {
        this.register = i;
        this.type = str;
    }

    @Override // org.p017jf.smali.WithRegister
    public int getRegister() {
        return this.register;
    }

    @Override // org.p017jf.dexlib2.iface.reference.TypeReference, org.p017jf.dexlib2.iface.ClassDef
    public String getType() {
        return this.type;
    }

    @Override // org.p017jf.dexlib2.iface.MethodParameter
    public Set<? extends Annotation> getAnnotations() {
        return this.annotations;
    }

    @Override // org.p017jf.dexlib2.iface.MethodParameter, org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getName() {
        return this.name;
    }
}
