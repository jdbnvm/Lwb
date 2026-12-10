.class public interface abstract Lcom/reandroid/dex/model/DexSource;
.super Ljava/lang/Object;
.source "DexSource.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/model/DexSource$ZipDexSource;,
        Lcom/reandroid/dex/model/DexSource$FileDexSource;,
        Lcom/reandroid/dex/model/DexSource$DexSourceImpl;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/model/DexSource<",
        "*>;>;",
        "Ljava/io/Closeable;"
    }
.end annotation


# direct methods
.method public static create(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)Lcom/reandroid/dex/model/DexSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/reandroid/archive/ZipEntryMap;",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/model/DexSource<",
            "TT;>;"
        }
    .end annotation

    .line 63
    new-instance v0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;-><init>(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    return-object v0
.end method

.method public static create(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/dex/model/DexSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/reandroid/archive/ZipEntryMap;",
            "Ljava/lang/String;",
            "TT;)",
            "Lcom/reandroid/dex/model/DexSource<",
            "TT;>;"
        }
    .end annotation

    .line 66
    new-instance v0, Lcom/reandroid/dex/model/DexSource$ZipDexSource;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/model/DexSource$ZipDexSource;-><init>(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static create(Ljava/io/File;)Lcom/reandroid/dex/model/DexSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/File;",
            ")",
            "Lcom/reandroid/dex/model/DexSource<",
            "TT;>;"
        }
    .end annotation

    .line 69
    new-instance v0, Lcom/reandroid/dex/model/DexSource$FileDexSource;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexSource$FileDexSource;-><init>(Ljava/io/File;)V

    return-object v0
.end method


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public compareTo(Lcom/reandroid/dex/model/DexSource;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexSource<",
            "*>;)I"
        }
    .end annotation

    .line 59
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexSource;->getDexFileNumber()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->getDexFileNumber()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 25
    check-cast p1, Lcom/reandroid/dex/model/DexSource;

    invoke-interface {p0, p1}, Lcom/reandroid/dex/model/DexSource;->compareTo(Lcom/reandroid/dex/model/DexSource;)I

    move-result p0

    return p0
.end method

.method public createNext()Lcom/reandroid/dex/model/DexSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource<",
            "TT;>;"
        }
    .end annotation

    .line 52
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Method not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract delete()Z
.end method

.method public abstract get()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public getDexFileNumber()I
    .locals 0

    .line 38
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexSource;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 1

    .line 41
    invoke-interface {p0}, Lcom/reandroid/dex/model/DexSource;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    .line 42
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/16 v0, 0x5c

    .line 44
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    :cond_0
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 47
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public initializeNew()Lcom/reandroid/dex/model/DexSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource<",
            "TT;>;"
        }
    .end annotation

    .line 55
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Method not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract isClosed()Z
.end method

.method public abstract openStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract set(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public abstract write([B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
