package org.p017jf.dexlib2.writer.builder;

import java.util.List;
import org.p017jf.dexlib2.base.reference.BaseCallSiteReference;
import org.p017jf.dexlib2.iface.value.StringEncodedValue;
import org.p017jf.dexlib2.writer.builder.BuilderEncodedValues;
import org.p017jf.util.collection.EmptyList;

/* loaded from: classes3.dex */
public class BuilderCallSiteReference extends BaseCallSiteReference implements BuilderReference {
    final BuilderEncodedValues.BuilderArrayEncodedValue encodedCallSite;
    int index = -1;
    final String name;

    public BuilderCallSiteReference(String str, BuilderEncodedValues.BuilderArrayEncodedValue builderArrayEncodedValue) {
        this.name = str;
        this.encodedCallSite = builderArrayEncodedValue;
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public String getName() {
        return this.name;
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public BuilderMethodHandleReference getMethodHandle() {
        return ((BuilderEncodedValues.BuilderMethodHandleEncodedValue) this.encodedCallSite.elements.get(0)).getValue();
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public String getMethodName() {
        return ((StringEncodedValue) this.encodedCallSite.elements.get(1)).getValue();
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public BuilderMethodProtoReference getMethodProto() {
        return ((BuilderEncodedValues.BuilderMethodTypeEncodedValue) this.encodedCallSite.elements.get(2)).getValue();
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public List<? extends BuilderEncodedValues.BuilderEncodedValue> getExtraArguments() {
        if (this.encodedCallSite.elements.size() <= 3) {
            return EmptyList.m367of();
        }
        return this.encodedCallSite.elements.subList(3, this.encodedCallSite.elements.size());
    }

    @Override // org.p017jf.dexlib2.writer.builder.BuilderReference
    public int getIndex() {
        return this.index;
    }

    @Override // org.p017jf.dexlib2.writer.builder.BuilderReference
    public void setIndex(int i) {
        this.index = i;
    }
}
