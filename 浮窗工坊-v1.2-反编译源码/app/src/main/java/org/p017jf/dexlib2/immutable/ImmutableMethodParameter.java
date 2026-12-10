package org.p017jf.dexlib2.immutable;

import java.util.List;
import java.util.Set;
import org.p017jf.dexlib2.base.BaseMethodParameter;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.MethodParameter;
import org.p017jf.util.ImmutableConverter;

/* loaded from: classes3.dex */
public class ImmutableMethodParameter extends BaseMethodParameter {
    private static final ImmutableConverter<ImmutableMethodParameter, MethodParameter> CONVERTER = new ImmutableConverter<ImmutableMethodParameter, MethodParameter>() { // from class: org.jf.dexlib2.immutable.ImmutableMethodParameter.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.p017jf.util.ImmutableConverter
        public boolean isImmutable(MethodParameter methodParameter) {
            return methodParameter instanceof ImmutableMethodParameter;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.p017jf.util.ImmutableConverter
        public ImmutableMethodParameter makeImmutable(MethodParameter methodParameter) {
            return ImmutableMethodParameter.m277of(methodParameter);
        }
    };
    protected final Set<? extends ImmutableAnnotation> annotations;
    protected final String name;
    protected final String type;

    @Override // org.p017jf.dexlib2.base.BaseMethodParameter, org.p017jf.dexlib2.iface.MethodParameter, org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getSignature() {
        return null;
    }

    public ImmutableMethodParameter(String str, Set<? extends Annotation> set, String str2) {
        this.type = str;
        this.annotations = ImmutableAnnotation.immutableSetOf(set);
        this.name = str2;
    }

    /* renamed from: of */
    public static ImmutableMethodParameter m277of(MethodParameter methodParameter) {
        if (methodParameter instanceof ImmutableMethodParameter) {
            return (ImmutableMethodParameter) methodParameter;
        }
        return new ImmutableMethodParameter(methodParameter.getType(), methodParameter.getAnnotations(), methodParameter.getName());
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

    public static List<ImmutableMethodParameter> immutableListOf(Iterable<? extends MethodParameter> iterable) {
        return CONVERTER.toList(iterable);
    }
}
