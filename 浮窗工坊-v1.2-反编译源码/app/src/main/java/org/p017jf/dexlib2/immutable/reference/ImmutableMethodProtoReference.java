package org.p017jf.dexlib2.immutable.reference;

import java.util.List;
import org.p017jf.dexlib2.base.reference.BaseMethodProtoReference;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.dexlib2.immutable.util.CharSequenceConverter;
import org.p017jf.util.ImmutableUtils;

/* loaded from: classes3.dex */
public class ImmutableMethodProtoReference extends BaseMethodProtoReference implements ImmutableReference {
    protected final List<String> parameters;
    protected final String returnType;

    public ImmutableMethodProtoReference(List<String> list, String str) {
        this.parameters = ImmutableUtils.nullToEmptyList(list);
        this.returnType = str;
    }

    public ImmutableMethodProtoReference(Iterable<? extends CharSequence> iterable, String str) {
        this.parameters = CharSequenceConverter.immutableStringList(iterable);
        this.returnType = str;
    }

    /* renamed from: of */
    public static ImmutableMethodProtoReference m329of(MethodProtoReference methodProtoReference) {
        if (methodProtoReference instanceof ImmutableMethodProtoReference) {
            return (ImmutableMethodProtoReference) methodProtoReference;
        }
        return new ImmutableMethodProtoReference(methodProtoReference.getParameterTypes(), methodProtoReference.getReturnType());
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodProtoReference
    public List<? extends CharSequence> getParameterTypes() {
        return this.parameters;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodProtoReference
    public String getReturnType() {
        return this.returnType;
    }
}
