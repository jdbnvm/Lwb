.class public Lcom/reandroid/dex/smali/model/SmaliDebugRestartLocal;
.super Lcom/reandroid/dex/smali/model/SmaliDebugRegister;
.source "SmaliDebugRestartLocal.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;-><init>()V

    return-void
.end method


# virtual methods
.method public getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugRestartLocalBlock;",
            ">;"
        }
    .end annotation

    .line 29
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->RESTART_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method
