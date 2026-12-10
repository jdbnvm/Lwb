package org.p017jf.dexlib2.dexbacked;

import java.util.Objects;
import java.util.function.Predicate;
import org.p017jf.dexlib2.dexbacked.OatFile;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes3.dex */
public final /* synthetic */ class OatFile$$ExternalSyntheticLambda0 implements Predicate {
    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        boolean nonNull;
        nonNull = Objects.nonNull((OatFile.OatDexEntry) obj);
        return nonNull;
    }
}
