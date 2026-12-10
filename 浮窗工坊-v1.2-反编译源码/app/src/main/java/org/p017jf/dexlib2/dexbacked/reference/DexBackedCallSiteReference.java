package org.p017jf.dexlib2.dexbacked.reference;

import java.util.ArrayList;
import java.util.List;
import org.p017jf.dexlib2.base.reference.BaseCallSiteReference;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.iface.value.MethodHandleEncodedValue;
import org.p017jf.dexlib2.iface.value.MethodTypeEncodedValue;
import org.p017jf.dexlib2.iface.value.StringEncodedValue;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public class DexBackedCallSiteReference extends BaseCallSiteReference {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public final int callSiteIdOffset;
    public final int callSiteIndex;
    private int callSiteOffset = -1;
    public final DexBackedDexFile dexFile;

    public DexBackedCallSiteReference(DexBackedDexFile dexBackedDexFile, int i) {
        this.dexFile = dexBackedDexFile;
        this.callSiteIndex = i;
        this.callSiteIdOffset = dexBackedDexFile.getCallSiteSection().getOffset(i);
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public String getName() {
        return String.format("call_site_%d", Integer.valueOf(this.callSiteIndex));
    }

    public int getIndex() {
        return this.callSiteIndex;
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public MethodHandleReference getMethodHandle() {
        EncodedArrayItemIterator callSiteIterator = getCallSiteIterator();
        if (callSiteIterator.getItemCount() < 3) {
            throw new ExceptionWithContext("Invalid call site item: must contain at least 3 entries.", new Object[0]);
        }
        EncodedValue nextOrNull = callSiteIterator.getNextOrNull();
        if (nextOrNull.getValueType() != 22) {
            throw new ExceptionWithContext("Invalid encoded value type (%d) for the first item in call site %d", Integer.valueOf(nextOrNull.getValueType()), Integer.valueOf(this.callSiteIndex));
        }
        return ((MethodHandleEncodedValue) nextOrNull).getValue();
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public String getMethodName() {
        EncodedArrayItemIterator callSiteIterator = getCallSiteIterator();
        if (callSiteIterator.getItemCount() < 3) {
            throw new ExceptionWithContext("Invalid call site item: must contain at least 3 entries.", new Object[0]);
        }
        callSiteIterator.skipNext();
        EncodedValue nextOrNull = callSiteIterator.getNextOrNull();
        if (nextOrNull.getValueType() != 23) {
            throw new ExceptionWithContext("Invalid encoded value type (%d) for the second item in call site %d", Integer.valueOf(nextOrNull.getValueType()), Integer.valueOf(this.callSiteIndex));
        }
        return ((StringEncodedValue) nextOrNull).getValue();
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public MethodProtoReference getMethodProto() {
        EncodedArrayItemIterator callSiteIterator = getCallSiteIterator();
        if (callSiteIterator.getItemCount() < 3) {
            throw new ExceptionWithContext("Invalid call site item: must contain at least 3 entries.", new Object[0]);
        }
        callSiteIterator.skipNext();
        callSiteIterator.skipNext();
        EncodedValue nextOrNull = callSiteIterator.getNextOrNull();
        if (nextOrNull.getValueType() != 21) {
            throw new ExceptionWithContext("Invalid encoded value type (%d) for the second item in call site %d", Integer.valueOf(nextOrNull.getValueType()), Integer.valueOf(this.callSiteIndex));
        }
        return ((MethodTypeEncodedValue) nextOrNull).getValue();
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public List<? extends EncodedValue> getExtraArguments() {
        ArrayList arrayList = new ArrayList();
        EncodedArrayItemIterator callSiteIterator = getCallSiteIterator();
        if (callSiteIterator.getItemCount() < 3) {
            throw new ExceptionWithContext("Invalid call site item: must contain at least 3 entries.", new Object[0]);
        }
        if (callSiteIterator.getItemCount() != 3) {
            callSiteIterator.skipNext();
            callSiteIterator.skipNext();
            callSiteIterator.skipNext();
            for (EncodedValue nextOrNull = callSiteIterator.getNextOrNull(); nextOrNull != null; nextOrNull = callSiteIterator.getNextOrNull()) {
                arrayList.add(nextOrNull);
            }
        }
        return arrayList;
    }

    private EncodedArrayItemIterator getCallSiteIterator() {
        return EncodedArrayItemIterator.newOrEmpty(this.dexFile, getCallSiteOffset());
    }

    private int getCallSiteOffset() {
        int i = this.callSiteOffset;
        if (i >= 0) {
            return i;
        }
        int readSmallUint = this.dexFile.getBuffer().readSmallUint(this.callSiteIdOffset);
        this.callSiteOffset = readSmallUint;
        return readSmallUint;
    }

    @Override // org.p017jf.dexlib2.base.reference.BaseReference, org.p017jf.dexlib2.iface.reference.Reference
    public void validateReference() throws Reference.InvalidReferenceException {
        int i = this.callSiteIndex;
        if (i < 0 || i >= this.dexFile.getCallSiteSection().size()) {
            throw new Reference.InvalidReferenceException("callsite@" + this.callSiteIndex);
        }
    }
}
