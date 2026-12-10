package org.p017jf.dexlib2.analysis;

import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public class UnresolvedClassException extends ExceptionWithContext {
    public UnresolvedClassException(Throwable th) {
        super(th);
    }

    public UnresolvedClassException(Throwable th, String str, Object... objArr) {
        super(th, str, objArr);
    }

    public UnresolvedClassException(String str, Object... objArr) {
        super(str, objArr);
    }
}
