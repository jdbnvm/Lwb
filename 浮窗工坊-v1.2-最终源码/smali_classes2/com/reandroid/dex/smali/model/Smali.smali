.class public abstract Lcom/reandroid/dex/smali/model/Smali;
.super Ljava/lang/Object;
.source "Smali.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/dex/smali/SmaliParser;


# instance fields
.field private origin:Lcom/reandroid/common/Origin;

.field private parent:Lcom/reandroid/dex/smali/model/Smali;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    return-void
.end method

.method public getOrigin()Lcom/reandroid/common/Origin;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/Smali;->origin:Lcom/reandroid/common/Origin;

    if-eqz v0, :cond_0

    return-object v0

    .line 39
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->getParent()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->getOrigin()Lcom/reandroid/common/Origin;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParent()Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/Smali;->parent:Lcom/reandroid/dex/smali/model/Smali;

    return-object p0
.end method

.method public getParent(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/smali/model/Smali;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->getParent()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 58
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    if-ne v0, p1, :cond_1

    return-object p0

    .line 61
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/Smali;->getParent(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    return-object p0
.end method

.method public getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/smali/model/Smali;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->getParent()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 69
    :cond_0
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    .line 72
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/Smali;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    return-object p0
.end method

.method public programType()Lcom/reandroid/dex/program/ProgramType;
    .locals 0

    .line 83
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->SMALI:Lcom/reandroid/dex/program/ProgramType;

    return-object p0
.end method

.method public setOrigin(Lcom/reandroid/common/Origin;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/Smali;->origin:Lcom/reandroid/common/Origin;

    return-void
.end method

.method setParent(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    if-eq p1, p0, :cond_0

    .line 79
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/Smali;->parent:Lcom/reandroid/dex/smali/model/Smali;

    return-void

    .line 77
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Cyclic parent set"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toDebugString()Ljava/lang/String;
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->getOrigin()Lcom/reandroid/common/Origin;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Lcom/reandroid/common/Origin;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 96
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 98
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toSmaliString()Ljava/lang/String;
    .locals 0

    .line 102
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 106
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
