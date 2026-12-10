package com.reandroid.dex.model;

import com.reandroid.dex.dalvik.DalvikMemberClass;
import com.reandroid.dex.key.TypeKey;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DalvikUtil {
    public static int cleanMissingMembers(DexClassRepository dexClassRepository) {
        Iterator<DexClass> dexClasses = dexClassRepository.getDexClasses();
        int i = 0;
        while (dexClasses.hasNext()) {
            i += cleanMissingMembers(dexClasses.next());
        }
        return i;
    }

    public static int cleanMissingMembers(DexClass dexClass) {
        DalvikMemberClass m117of = DalvikMemberClass.m117of(dexClass);
        if (m117of != null) {
            final DexClassRepository classRepository = dexClass.getClassRepository();
            m117of.removeIf(new Predicate() { // from class: com.reandroid.dex.model.DalvikUtil$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return DalvikUtil.lambda$cleanMissingMembers$0(DexClassRepository.this, (TypeKey) obj);
                }
            });
            if (m117of.isEmpty()) {
                dexClass.removeAnnotation(m117of.getAnnotationType());
            }
        }
        return 0;
    }

    static /* synthetic */ boolean lambda$cleanMissingMembers$0(DexClassRepository dexClassRepository, TypeKey typeKey) {
        return !dexClassRepository.containsClass(typeKey);
    }
}
