.class public Lcom/reandroid/archive/ZipAlign;
.super Ljava/lang/Object;
.source "ZipAlign.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static align(Ljava/io/File;Ljava/io/File;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    new-instance v0, Lcom/reandroid/archive/writer/ZipAligner;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/ZipAligner;-><init>()V

    .line 47
    invoke-virtual {v0, p2}, Lcom/reandroid/archive/writer/ZipAligner;->setDefaultAlignment(I)V

    .line 48
    invoke-static {p0, p1, v0}, Lcom/reandroid/archive/ZipAlign;->align(Ljava/io/File;Ljava/io/File;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method

.method public static align(Ljava/io/File;Ljava/io/File;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    new-instance v0, Lcom/reandroid/archive/ArchiveFile;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    .line 55
    new-instance p0, Lcom/reandroid/archive/writer/ApkFileWriter;

    invoke-virtual {v0}, Lcom/reandroid/archive/ArchiveFile;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/archive/writer/ApkFileWriter;-><init>(Ljava/io/File;[Lcom/reandroid/archive/InputSource;)V

    .line 56
    invoke-virtual {p0, p2}, Lcom/reandroid/archive/writer/ApkFileWriter;->setZipAligner(Lcom/reandroid/archive/writer/ZipAligner;)V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkFileWriter;->write()V

    return-void

    .line 52
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Input and output are equal: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static alignApk(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 31
    invoke-static {p0}, Lcom/reandroid/archive/ZipAlign;->toTmpFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 33
    :try_start_0
    invoke-static {p0, v0}, Lcom/reandroid/archive/ZipAlign;->alignApk(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 39
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return-void

    :catch_0
    move-exception p0

    .line 35
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 36
    throw p0

    .line 29
    :cond_0
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No such file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static alignApk(Ljava/io/File;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-static {}, Lcom/reandroid/archive/writer/ZipAligner;->apkAligner()Lcom/reandroid/archive/writer/ZipAligner;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/reandroid/archive/ZipAlign;->align(Ljava/io/File;Ljava/io/File;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method

.method private static toTmpFile(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".align.tmp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 62
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    .line 64
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 66
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method
