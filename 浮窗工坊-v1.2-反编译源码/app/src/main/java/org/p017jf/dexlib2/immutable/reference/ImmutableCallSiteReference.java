package org.p017jf.dexlib2.immutable.reference;

import java.util.List;
import org.p017jf.dexlib2.base.reference.BaseCallSiteReference;
import org.p017jf.dexlib2.iface.reference.CallSiteReference;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.immutable.value.ImmutableEncodedValue;
import org.p017jf.dexlib2.immutable.value.ImmutableEncodedValueFactory;
import org.p017jf.util.ImmutableUtils;

/* loaded from: classes3.dex */
public class ImmutableCallSiteReference extends BaseCallSiteReference implements ImmutableReference {
    protected final List<? extends ImmutableEncodedValue> extraArguments;
    protected final ImmutableMethodHandleReference methodHandle;
    protected final String methodName;
    protected final ImmutableMethodProtoReference methodProto;
    protected final String name;

    public ImmutableCallSiteReference(String str, MethodHandleReference methodHandleReference, String str2, MethodProtoReference methodProtoReference, Iterable<? extends EncodedValue> iterable) {
        this.name = str;
        this.methodHandle = ImmutableMethodHandleReference.m328of(methodHandleReference);
        this.methodName = str2;
        this.methodProto = ImmutableMethodProtoReference.m329of(methodProtoReference);
        this.extraArguments = ImmutableEncodedValueFactory.immutableListOf(iterable);
    }

    public ImmutableCallSiteReference(String str, ImmutableMethodHandleReference immutableMethodHandleReference, String str2, ImmutableMethodProtoReference immutableMethodProtoReference, List<? extends ImmutableEncodedValue> list) {
        this.name = str;
        this.methodHandle = immutableMethodHandleReference;
        this.methodName = str2;
        this.methodProto = immutableMethodProtoReference;
        this.extraArguments = ImmutableUtils.nullToEmptyList(list);
    }

    /* renamed from: of */
    public static ImmutableCallSiteReference m326of(CallSiteReference callSiteReference) {
        if (callSiteReference instanceof ImmutableCallSiteReference) {
            return (ImmutableCallSiteReference) callSiteReference;
        }
        return new ImmutableCallSiteReference(callSiteReference.getName(), ImmutableMethodHandleReference.m328of(callSiteReference.getMethodHandle()), callSiteReference.getMethodName(), ImmutableMethodProtoReference.m329of(callSiteReference.getMethodProto()), (List<? extends ImmutableEncodedValue>) ImmutableEncodedValueFactory.immutableListOf(callSiteReference.getExtraArguments()));
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public String getName() {
        return this.name;
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public MethodHandleReference getMethodHandle() {
        return this.methodHandle;
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public String getMethodName() {
        return this.methodName;
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public MethodProtoReference getMethodProto() {
        return this.methodProto;
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public List<? extends EncodedValue> getExtraArguments() {
        return this.extraArguments;
    }
}
