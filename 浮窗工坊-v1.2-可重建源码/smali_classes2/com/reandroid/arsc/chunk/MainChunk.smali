.class public interface abstract Lcom/reandroid/arsc/chunk/MainChunk;
.super Ljava/lang/Object;
.source "MainChunk.java"


# virtual methods
.method public abstract getApkFile()Lcom/reandroid/arsc/ApkFile;
.end method

.method public abstract getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;"
        }
    .end annotation
.end method

.method public abstract getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
.end method

.method public abstract setApkFile(Lcom/reandroid/arsc/ApkFile;)V
.end method
