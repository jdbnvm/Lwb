package com.reandroid.common;

/* loaded from: classes2.dex */
public interface DiagnosticsReporter {
    default boolean isDebugEnabled() {
        return false;
    }

    default boolean isReportEnabled() {
        return true;
    }

    default boolean isVerboseEnabled() {
        return false;
    }

    void report(DiagnosticMessage diagnosticMessage);
}
