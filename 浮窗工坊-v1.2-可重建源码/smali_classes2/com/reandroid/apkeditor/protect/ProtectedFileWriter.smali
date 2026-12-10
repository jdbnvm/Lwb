.class public Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;
.super Ljava/lang/Object;
.source "ProtectedFileWriter.java"

# interfaces
.implements Lcom/reandroid/archive/writer/HeaderInterceptor;


# instance fields
.field private final apkModule:Lcom/reandroid/apk/ApkModule;

.field private final file:Ljava/io/File;

.field private final mProtectedFiles:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->apkModule:Lcom/reandroid/apk/ApkModule;

    .line 41
    iput-object p2, p0, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->file:Ljava/io/File;

    .line 42
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->mProtectedFiles:Ljava/util/Set;

    return-void
.end method

.method private needsProtection(Ljava/lang/String;)Z
    .locals 1

    .line 73
    sget-object p0, Lcom/reandroid/app/AndroidManifest;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    return v0

    .line 76
    :cond_0
    sget-object p0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    .line 79
    :cond_1
    const-string p0, "lib/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, ".so"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    .line 82
    :cond_2
    invoke-static {p1}, Lcom/reandroid/apk/DexFileInputSource;->isDexName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public onWriteCeh(Lcom/reandroid/archive/block/CentralEntryHeader;)V
    .locals 1

    .line 67
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->mProtectedFiles:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 68
    invoke-virtual {p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setEncryption(Z)V

    :cond_0
    return-void
.end method

.method public onWriteDD(Lcom/reandroid/archive/block/DataDescriptor;)V
    .locals 0

    return-void
.end method

.method public onWriteLfh(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 2

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->needsProtection(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 56
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->mProtectedFiles:Ljava/util/Set;

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 57
    invoke-virtual {p1}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->setEncryption(Z)V

    :cond_0
    return-void
.end method

.method public write()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->apkModule:Lcom/reandroid/apk/ApkModule;

    iget-object v1, p0, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->file:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModule;->createApkFileWriter(Ljava/io/File;)Lcom/reandroid/archive/writer/ApkFileWriter;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lcom/reandroid/archive/writer/ApkFileWriter;->getInterceptorChain()Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V

    .line 48
    invoke-virtual {v0}, Lcom/reandroid/archive/writer/ApkFileWriter;->write()V

    .line 49
    invoke-virtual {v0}, Lcom/reandroid/archive/writer/ApkFileWriter;->close()V

    return-void
.end method
