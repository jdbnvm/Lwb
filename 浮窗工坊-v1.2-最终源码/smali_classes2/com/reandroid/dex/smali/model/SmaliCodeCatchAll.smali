.class public Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;
.super Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;
.source "SmaliCodeCatchAll.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 28
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH_ALL:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method
