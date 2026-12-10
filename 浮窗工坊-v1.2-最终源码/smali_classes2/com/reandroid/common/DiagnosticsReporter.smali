.class public interface abstract Lcom/reandroid/common/DiagnosticsReporter;
.super Ljava/lang/Object;
.source "DiagnosticsReporter.java"


# virtual methods
.method public isDebugEnabled()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isReportEnabled()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isVerboseEnabled()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public abstract report(Lcom/reandroid/common/DiagnosticMessage;)V
.end method
