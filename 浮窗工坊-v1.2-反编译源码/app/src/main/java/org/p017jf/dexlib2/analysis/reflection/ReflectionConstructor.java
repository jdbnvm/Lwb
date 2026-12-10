package org.p017jf.dexlib2.analysis.reflection;

import java.lang.reflect.Constructor;
import java.util.AbstractList;
import java.util.List;
import java.util.Set;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.analysis.reflection.util.ReflectionUtils;
import org.p017jf.dexlib2.base.BaseMethodParameter;
import org.p017jf.dexlib2.base.reference.BaseMethodReference;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.MethodImplementation;
import org.p017jf.dexlib2.iface.MethodParameter;
import org.p017jf.util.collection.EmptySet;

/* loaded from: classes3.dex */
public class ReflectionConstructor extends BaseMethodReference implements Method {
    private final Constructor constructor;

    @Override // org.p017jf.dexlib2.iface.Method
    public MethodImplementation getImplementation() {
        return null;
    }

    public ReflectionConstructor(Constructor constructor) {
        this.constructor = constructor;
    }

    @Override // org.p017jf.dexlib2.iface.Method
    public List<? extends MethodParameter> getParameters() {
        return new AbstractList<MethodParameter>(this.constructor) { // from class: org.jf.dexlib2.analysis.reflection.ReflectionConstructor.1
            private final Class[] parameters;
            final /* synthetic */ Constructor val$method;

            {
                this.val$method = r2;
                this.parameters = r2.getParameterTypes();
            }

            @Override // java.util.AbstractList, java.util.List
            public MethodParameter get(final int i) {
                return new BaseMethodParameter() { // from class: org.jf.dexlib2.analysis.reflection.ReflectionConstructor.1.1
                    @Override // org.p017jf.dexlib2.iface.MethodParameter, org.p017jf.dexlib2.iface.debug.LocalInfo
                    public String getName() {
                        return null;
                    }

                    @Override // org.p017jf.dexlib2.iface.MethodParameter
                    public Set<? extends Annotation> getAnnotations() {
                        return EmptySet.m368of();
                    }

                    @Override // org.p017jf.dexlib2.iface.reference.TypeReference, org.p017jf.dexlib2.iface.ClassDef
                    public String getType() {
                        return ReflectionUtils.javaToDexName(C13141.this.parameters[i].getName());
                    }
                };
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
            public int size() {
                return this.parameters.length;
            }
        };
    }

    @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public int getAccessFlags() {
        return this.constructor.getModifiers();
    }

    @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Annotatable
    public Set<? extends Annotation> getAnnotations() {
        return EmptySet.m368of();
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public String getDefiningClass() {
        return ReflectionUtils.javaToDexName(this.constructor.getDeclaringClass().getName());
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public String getName() {
        return this.constructor.getName();
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference
    public List<String> getParameterTypes() {
        return new AbstractList<String>() { // from class: org.jf.dexlib2.analysis.reflection.ReflectionConstructor.2
            private final List<? extends MethodParameter> parameters;

            {
                this.parameters = ReflectionConstructor.this.getParameters();
            }

            @Override // java.util.AbstractList, java.util.List
            public String get(int i) {
                return this.parameters.get(i).getType();
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
            public int size() {
                return this.parameters.size();
            }
        };
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method
    public String getReturnType() {
        return "V";
    }

    @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public Set<HiddenApiRestriction> getHiddenApiRestrictions() {
        return EmptySet.m368of();
    }
}
