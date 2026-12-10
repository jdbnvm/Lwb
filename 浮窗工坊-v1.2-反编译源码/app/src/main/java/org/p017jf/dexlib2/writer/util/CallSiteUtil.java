package org.p017jf.dexlib2.writer.util;

import java.util.ArrayList;
import java.util.List;
import org.p017jf.dexlib2.base.value.BaseArrayEncodedValue;
import org.p017jf.dexlib2.base.value.BaseMethodHandleEncodedValue;
import org.p017jf.dexlib2.base.value.BaseMethodTypeEncodedValue;
import org.p017jf.dexlib2.iface.reference.CallSiteReference;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.dexlib2.iface.value.ArrayEncodedValue;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.immutable.value.ImmutableStringEncodedValue;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class CallSiteUtil {
    public static ArrayEncodedValue getEncodedCallSite(final CallSiteReference callSiteReference) {
        return new BaseArrayEncodedValue() { // from class: org.jf.dexlib2.writer.util.CallSiteUtil.1
            @Override // org.p017jf.dexlib2.iface.value.ArrayEncodedValue
            public List<? extends EncodedValue> getValue() {
                ArrayList newArrayList = ListUtil.newArrayList();
                newArrayList.add(new BaseMethodHandleEncodedValue() { // from class: org.jf.dexlib2.writer.util.CallSiteUtil.1.1
                    @Override // org.p017jf.dexlib2.iface.value.MethodHandleEncodedValue
                    public MethodHandleReference getValue() {
                        return CallSiteReference.this.getMethodHandle();
                    }
                });
                newArrayList.add(new ImmutableStringEncodedValue(CallSiteReference.this.getMethodName()));
                newArrayList.add(new BaseMethodTypeEncodedValue() { // from class: org.jf.dexlib2.writer.util.CallSiteUtil.1.2
                    @Override // org.p017jf.dexlib2.iface.value.MethodTypeEncodedValue
                    public MethodProtoReference getValue() {
                        return CallSiteReference.this.getMethodProto();
                    }
                });
                newArrayList.addAll(CallSiteReference.this.getExtraArguments());
                return newArrayList;
            }
        };
    }
}
