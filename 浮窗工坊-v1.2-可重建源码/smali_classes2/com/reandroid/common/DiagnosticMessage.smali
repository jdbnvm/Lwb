.class public interface abstract Lcom/reandroid/common/DiagnosticMessage;
.super Ljava/lang/Object;
.source "DiagnosticMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/common/DiagnosticMessage$Type;,
        Lcom/reandroid/common/DiagnosticMessage$StringMessage;
    }
.end annotation


# virtual methods
.method public getSource()Lcom/reandroid/common/Origin;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract type()Lcom/reandroid/common/DiagnosticMessage$Type;
.end method
