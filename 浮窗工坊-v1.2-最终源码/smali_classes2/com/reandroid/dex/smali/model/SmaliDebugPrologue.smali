.class public Lcom/reandroid/dex/smali/model/SmaliDebugPrologue;
.super Lcom/reandroid/dex/smali/model/SmaliDebugElement;
.source "SmaliDebugPrologue.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;-><init>()V

    return-void
.end method


# virtual methods
.method public getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugPrologueBlock;",
            ">;"
        }
    .end annotation

    .line 30
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->PROLOGUE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method
