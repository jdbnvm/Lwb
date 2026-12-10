.class final Lcom/reandroid/dex/smali/model/SmaliRegisterSet$1;
.super Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
.source "SmaliRegisterSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/common/RegisterFormat;)V
    .locals 0

    .line 160
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Lcom/reandroid/dex/smali/model/Smali;)Z
    .locals 0

    .line 160
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliRegister;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet$1;->add(Lcom/reandroid/dex/smali/model/SmaliRegister;)Z

    move-result p0

    return p0
.end method

.method public add(Lcom/reandroid/dex/smali/model/SmaliRegister;)Z
    .locals 0

    .line 163
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "NO_REGISTER_SET"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliRegister;",
            ">;"
        }
    .end annotation

    .line 167
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegisterSet$1;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object p0

    return-object p0
.end method

.method public parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliRegister;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public setRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    return-void
.end method

.method public size()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 188
    const-string p0, ""

    return-object p0
.end method
