.class public interface abstract Lcom/reandroid/apk/DexEncoder;
.super Ljava/lang/Object;
.source "DexEncoder.java"


# virtual methods
.method public abstract buildDexFiles(Lcom/reandroid/apk/ApkModuleEncoder;Ljava/io/File;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/apk/ApkModuleEncoder;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
