.class public Lcom/reandroid/apkeditor/decompile/Decompiler;
.super Lcom/reandroid/apkeditor/CommandExecutor;
.source "Decompiler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apkeditor/CommandExecutor<",
        "Lcom/reandroid/apkeditor/decompile/DecompileOptions;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/decompile/DecompileOptions;)V
    .locals 1

    .line 32
    const-string v0, "[DECOMPILE] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    return-void
.end method

.method private dumpSignatureBlock()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    const-string v0, "Dumping signature blocks ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    .line 157
    new-instance v1, Lcom/reandroid/archive/ArchiveFile;

    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->inputFile:Ljava/io/File;

    invoke-direct {v1, v2}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    .line 158
    invoke-virtual {v1}, Lcom/reandroid/archive/ArchiveFile;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object v1

    if-nez v1, :cond_0

    .line 160
    const-string v0, "Don\'t have signature block"

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    return-void

    .line 163
    :cond_0
    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->signaturesDirectory:Ljava/io/File;

    invoke-virtual {v1, v2}, Lcom/reandroid/archive/block/ApkSignatureBlock;->writeSplitRawToDirectory(Ljava/io/File;)Ljava/util/List;

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Signatures dumped to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->signaturesDirectory:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method private getApkModuleDecoder(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/apk/ApkModuleDecoder;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    .line 69
    const-string v1, "json"

    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 70
    new-instance v1, Lcom/reandroid/apk/ApkModuleJsonDecoder;

    iget-boolean v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->splitJson:Z

    invoke-direct {v1, p1, v2}, Lcom/reandroid/apk/ApkModuleJsonDecoder;-><init>(Lcom/reandroid/apk/ApkModule;Z)V

    goto :goto_0

    .line 71
    :cond_0
    const-string v1, "raw"

    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 72
    new-instance v1, Lcom/reandroid/apk/ApkModuleRawDecoder;

    invoke-direct {v1, p1}, Lcom/reandroid/apk/ApkModuleRawDecoder;-><init>(Lcom/reandroid/apk/ApkModule;)V

    goto :goto_0

    .line 74
    :cond_1
    new-instance v1, Lcom/reandroid/apk/ApkModuleXmlDecoder;

    invoke-direct {v1, p1}, Lcom/reandroid/apk/ApkModuleXmlDecoder;-><init>(Lcom/reandroid/apk/ApkModule;)V

    .line 75
    iget-boolean v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->keepResPath:Z

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModuleXmlDecoder;->setKeepResPath(Z)V

    .line 77
    invoke-static {}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/reandroid/arsc/coder/CoderSetting;->setLogger(Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;)V

    .line 79
    :goto_0
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModuleDecoder;->sanitizeFilePaths()V

    .line 80
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getSmaliDecompiler(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/apkeditor/smali/SmaliDecompiler;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->setDexDecoder(Lcom/reandroid/apk/DexDecoder;)V

    .line 81
    new-instance p1, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;

    invoke-direct {p1, v0}, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;-><init>(Lcom/reandroid/apkeditor/decompile/DecompileOptions;)V

    .line 82
    invoke-virtual {p1, p0}, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 83
    invoke-virtual {v1, p1}, Lcom/reandroid/apk/ApkModuleDecoder;->setDexProfileDecoder(Lcom/reandroid/apk/DexProfileDecoder;)V

    return-object v1
.end method

.method private getInternalFrameworkForDexComment()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 3

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    .line 139
    iget-object v1, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->frameworkVersion:Ljava/lang/Integer;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 140
    iget-object v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->frameworkVersion:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/apk/AndroidFrameworks;->getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    .line 143
    invoke-static {}, Lcom/reandroid/apk/AndroidFrameworks;->getCurrent()Lcom/reandroid/apk/FrameworkApk;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    .line 146
    invoke-static {}, Lcom/reandroid/apk/AndroidFrameworks;->getLatest()Lcom/reandroid/apk/FrameworkApk;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Using internal framework: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/FrameworkApk;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v2
.end method

.method private getSmaliDecompiler(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/apkeditor/smali/SmaliDecompiler;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->dex:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 90
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getTableBlockForDexComment(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    .line 91
    new-instance v0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    invoke-direct {v0, p1, v1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/apkeditor/decompile/DecompileOptions;)V

    .line 92
    invoke-virtual {v0, p0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    return-object v0
.end method

.method private getTableBlockForDexComment(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 99
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0

    .line 102
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getUserFrameworkForDexComment()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    if-nez p1, :cond_2

    .line 104
    invoke-direct {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getInternalFrameworkForDexComment()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p1
.end method

.method private getUserFrameworkForDexComment()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    .line 111
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->getFrameworks()[Ljava/io/File;

    move-result-object v1

    .line 112
    array-length v2, v1

    const/4 v3, 0x1

    const-string v4, "Loading framework: "

    const/4 v5, 0x0

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->frameworkVersion:Ljava/lang/Integer;

    if-nez v2, :cond_0

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v1, v5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 114
    aget-object p0, v1, v5

    invoke-static {p0}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0

    .line 117
    :cond_0
    array-length v2, v1

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 118
    invoke-static {}, Lcom/reandroid/arsc/chunk/TableBlock;->createEmpty()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    .line 119
    array-length v6, v1

    :goto_0
    if-ge v5, v6, :cond_2

    aget-object v7, v1, v5

    .line 120
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 121
    invoke-static {v7}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object v7

    .line 122
    invoke-virtual {v7}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v7

    .line 121
    invoke-virtual {v2, v7}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    move-object v2, v3

    :cond_2
    if-eqz v2, :cond_4

    .line 126
    iget-object p0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->frameworkVersion:Ljava/lang/Integer;

    if-eqz p0, :cond_3

    .line 127
    iget-object p0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->frameworkVersion:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/apk/AndroidFrameworks;->getBestMatch(I)Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/reandroid/arsc/chunk/TableBlock;->addFramework(Lcom/reandroid/arsc/chunk/TableBlock;)V

    :cond_3
    return-object v2

    :cond_4
    return-object v3
.end method


# virtual methods
.method public runCommand()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    .line 37
    iget-object v1, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/decompile/Decompiler;->delete(Ljava/io/File;)V

    .line 38
    const-string v1, "Loading ..."

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 39
    iget-object v1, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->inputFile:Ljava/io/File;

    .line 40
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->getFrameworks()[Ljava/io/File;

    move-result-object v2

    .line 39
    invoke-static {p0, v1, v2}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Lcom/reandroid/apk/APKLogger;Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    .line 41
    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->frameworkVersion:Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->setPreferredFramework(Ljava/lang/Integer;)V

    .line 42
    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->signaturesDirectory:Ljava/io/File;

    if-eqz v2, :cond_0

    .line 43
    invoke-direct {p0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->dumpSignatureBlock()V

    return-void

    .line 46
    :cond_0
    invoke-static {v1}, Lcom/reandroid/apkeditor/Util;->isProtected(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 48
    iget-object v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    return-void

    .line 52
    :cond_1
    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->resDirName:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Renaming resources root dir: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->resDirName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 54
    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->resDirName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->setResourcesRootDir(Ljava/lang/String;)V

    .line 56
    :cond_2
    iget-boolean v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->validateResDir:Z

    if-eqz v2, :cond_3

    .line 57
    const-string v2, "Validating resources dir ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->validateResourcesDir()V

    .line 60
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Decompiling to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    .line 62
    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/decompile/Decompiler;->getApkModuleDecoder(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/apk/ApkModuleDecoder;

    move-result-object v1

    .line 63
    iget-object v2, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModuleDecoder;->decode(Ljava/io/File;)V

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saved to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/decompile/Decompiler;->logMessage(Ljava/lang/String;)V

    return-void
.end method
