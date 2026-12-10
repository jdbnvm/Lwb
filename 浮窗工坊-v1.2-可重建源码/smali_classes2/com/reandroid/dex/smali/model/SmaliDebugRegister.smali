.class public abstract Lcom/reandroid/dex/smali/model/SmaliDebugRegister;
.super Lcom/reandroid/dex/smali/model/SmaliDebugElement;
.source "SmaliDebugRegister.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# instance fields
.field private final registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;-><init>()V

    .line 30
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    .line 31
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public abstract getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation
.end method

.method public getRegister()Lcom/reandroid/dex/common/Register;
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->getRegister(I)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->registerSet:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugRegister;->getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method
