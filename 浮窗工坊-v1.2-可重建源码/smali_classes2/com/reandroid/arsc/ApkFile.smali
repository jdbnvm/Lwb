.class public interface abstract Lcom/reandroid/arsc/ApkFile;
.super Ljava/lang/Object;
.source "ApkFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/ApkFile$ApkType;
    }
.end annotation


# virtual methods
.method public abstract add(Lcom/reandroid/archive/InputSource;)V
.end method

.method public addAll(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 44
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    .line 45
    invoke-interface {p0, v0}, Lcom/reandroid/arsc/ApkFile;->add(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract containsFile(Ljava/lang/String;)Z
.end method

.method public abstract getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
.end method

.method public abstract getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;
.end method

.method public abstract getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
.end method

.method public abstract getResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
.end method

.method public abstract getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
.end method

.method public abstract loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-virtual {p1, p2, p0, p3}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->mergeFileWithName(Lcom/reandroid/arsc/ApkFile;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)V

    return-void
.end method
