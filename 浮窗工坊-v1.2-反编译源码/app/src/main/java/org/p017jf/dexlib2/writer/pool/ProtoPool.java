package org.p017jf.dexlib2.writer.pool;

import java.util.Collection;
import java.util.List;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.dexlib2.util.MethodUtil;
import org.p017jf.dexlib2.writer.ProtoSection;
import org.p017jf.dexlib2.writer.pool.TypeListPool;

/* loaded from: classes3.dex */
public class ProtoPool extends BaseIndexPool<MethodProtoReference> implements ProtoSection<CharSequence, CharSequence, MethodProtoReference, TypeListPool.Key<? extends Collection<? extends CharSequence>>> {
    public ProtoPool(DexPool dexPool) {
        super(dexPool);
    }

    public void intern(MethodProtoReference methodProtoReference) {
        if (((Integer) this.internedItems.put(methodProtoReference, 0)) == null) {
            ((StringPool) this.dexPool.stringSection).intern(getShorty(methodProtoReference));
            ((TypePool) this.dexPool.typeSection).intern(methodProtoReference.getReturnType());
            ((TypeListPool) this.dexPool.typeListSection).intern(methodProtoReference.getParameterTypes());
        }
    }

    @Override // org.p017jf.dexlib2.writer.ProtoSection
    public CharSequence getShorty(MethodProtoReference methodProtoReference) {
        return MethodUtil.getShorty(methodProtoReference.getParameterTypes(), methodProtoReference.getReturnType());
    }

    @Override // org.p017jf.dexlib2.writer.ProtoSection
    public CharSequence getReturnType(MethodProtoReference methodProtoReference) {
        return methodProtoReference.getReturnType();
    }

    @Override // org.p017jf.dexlib2.writer.ProtoSection
    public TypeListPool.Key<List<? extends CharSequence>> getParameters(MethodProtoReference methodProtoReference) {
        return new TypeListPool.Key<>(methodProtoReference.getParameterTypes());
    }
}
