package com.reandroid.dex.smali.model;

import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.collection.FilterIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class SmaliMethodSet extends SmaliDefSet<SmaliMethod> {
    public Iterator<SmaliMethod> getDirectMethods() {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.smali.model.SmaliMethodSet$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((SmaliMethod) obj).isDirect();
            }
        });
    }

    public Iterator<SmaliMethod> getVirtualMethods() {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.smali.model.SmaliMethodSet$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((SmaliMethod) obj).isVirtual();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.dex.smali.model.SmaliDefSet
    public SmaliMethod createNew() {
        return new SmaliMethod();
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.METHOD;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public SmaliMethod get(MethodKey methodKey) {
        int size = size();
        for (int i = 0; i < size; i++) {
            SmaliMethod smaliMethod = (SmaliMethod) get(i);
            if (smaliMethod.matches(methodKey)) {
                return smaliMethod;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public SmaliMethod get(String str, ProtoKey protoKey) {
        int size = size();
        for (int i = 0; i < size; i++) {
            SmaliMethod smaliMethod = (SmaliMethod) get(i);
            if (smaliMethod.matches(str, protoKey)) {
                return smaliMethod;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public SmaliMethod get(String str, TypeListKey typeListKey, TypeKey typeKey) {
        int size = size();
        for (int i = 0; i < size; i++) {
            SmaliMethod smaliMethod = (SmaliMethod) get(i);
            if (smaliMethod.matches(str, typeListKey, typeKey)) {
                return smaliMethod;
            }
        }
        return null;
    }

    @Override // com.reandroid.dex.smali.model.SmaliDefSet, com.reandroid.dex.smali.model.SmaliSet, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        Iterator<SmaliMethod> directMethods = getDirectMethods();
        boolean z = false;
        boolean z2 = false;
        while (directMethods.hasNext()) {
            smaliWriter.newLineDouble();
            if (!z2) {
                smaliWriter.appendComment("direct methods");
                smaliWriter.newLine();
            }
            directMethods.next().append(smaliWriter);
            z2 = true;
        }
        Iterator<SmaliMethod> virtualMethods = getVirtualMethods();
        while (virtualMethods.hasNext()) {
            smaliWriter.newLineDouble();
            if (!z) {
                smaliWriter.appendComment("virtual methods");
                smaliWriter.newLine();
            }
            virtualMethods.next().append(smaliWriter);
            z = true;
        }
    }

    public static SmaliMethodSet read(SmaliReader smaliReader) throws IOException {
        SmaliMethodSet smaliMethodSet = new SmaliMethodSet();
        smaliMethodSet.parse(smaliReader);
        if (smaliMethodSet.isEmpty()) {
            return null;
        }
        return smaliMethodSet;
    }
}
