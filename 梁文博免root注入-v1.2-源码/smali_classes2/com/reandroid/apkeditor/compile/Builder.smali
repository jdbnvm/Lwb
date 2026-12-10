.class public Lcom/reandroid/apkeditor/compile/Builder;
.super Lcom/reandroid/apkeditor/CommandExecutor;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apkeditor/CommandExecutor<",
        "Lcom/reandroid/apkeditor/compile/BuildOptions;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/compile/BuildOptions;)V
    .locals 1

    const-string v0, "[BUILD] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    return-void
.end method

.method private getDexProfileEncoder()Lcom/reandroid/apk/DexProfileEncoder;
    .locals 2

    new-instance v0, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apkeditor/compile/BuildOptions;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;-><init>(Lcom/reandroid/apkeditor/compile/BuildOptions;)V

    invoke-virtual {v0, p0}, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    return-object v0
.end method

.method private getSmaliCompiler()Lcom/reandroid/apkeditor/smali/SmaliCompiler;
    .locals 2

    new-instance v0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apkeditor/compile/BuildOptions;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;-><init>(Lcom/reandroid/apkeditor/compile/BuildOptions;)V

    invoke-virtual {v0, p0}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    return-object v0
.end method

.method private restoreSignatures()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Restoring signatures ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/compile/BuildOptions;

    new-instance v1, Lcom/reandroid/archive/ArchiveFile;

    iget-object v2, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->inputFile:Ljava/io/File;

    invoke-direct {v1, v2}, Lcom/reandroid/archive/ArchiveFile;-><init>(Ljava/io/File;)V

    new-instance v2, Lcom/reandroid/archive/writer/ApkFileWriter;

    iget-object v3, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1}, Lcom/reandroid/archive/ArchiveFile;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/reandroid/archive/writer/ApkFileWriter;-><init>(Ljava/io/File;[Lcom/reandroid/archive/InputSource;)V

    invoke-virtual {v2, p0}, Lcom/reandroid/archive/writer/ApkFileWriter;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    new-instance v1, Lcom/reandroid/archive/block/ApkSignatureBlock;

    invoke-direct {v1}, Lcom/reandroid/archive/block/ApkSignatureBlock;-><init>()V

    iget-object v3, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->signaturesDirectory:Ljava/io/File;

    invoke-virtual {v1, v3}, Lcom/reandroid/archive/block/ApkSignatureBlock;->scanSplitFiles(Ljava/io/File;)V

    invoke-virtual {v2, v1}, Lcom/reandroid/archive/writer/ApkFileWriter;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    const-string v1, "Writing apk..."

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/reandroid/archive/writer/ApkFileWriter;->write()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Saved to: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/reandroid/archive/writer/ApkFileWriter;->close()V

    return-void
.end method

.method private writeApk(Lcom/reandroid/apk/ApkModule;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/compile/BuildOptions;

    const-string v1, "raw"

    iget-object v2, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "sig"

    iget-object v2, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/apkeditor/compile/BuildOptions;->getExtractNativeLibs()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/apkeditor/compile/Builder;->applyExtractNativeLibs(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)V

    :cond_0
    const-string v1, "Writing apk..."

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->outputFile:Ljava/io/File;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/apk/ApkModule;->writeApk(Ljava/io/File;Lcom/reandroid/archive/WriteProgress;)V

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->close()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Saved to: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public buildJson()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Scanning JSON directory ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/apk/ApkModuleJsonEncoder;

    invoke-direct {v0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apkeditor/compile/BuildOptions;

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getSmaliCompiler()Lcom/reandroid/apkeditor/smali/SmaliCompiler;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->setDexEncoder(Lcom/reandroid/apk/DexEncoder;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getDexProfileEncoder()Lcom/reandroid/apk/DexProfileEncoder;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->setDexProfileEncoder(Lcom/reandroid/apk/DexProfileEncoder;)V

    iget-object v2, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->scanDirectory(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModuleJsonEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    iget-object v2, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->resDirName:Ljava/lang/String;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Renaming resources root dir: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->resDirName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->resDirName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModule;->setResourcesRootDir(Ljava/lang/String;)V

    :cond_0
    iget-boolean v1, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->validateResDir:Z

    if-eqz v1, :cond_1

    const-string v1, "Validating resources dir ..."

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->validateResourcesDir()V

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/ZipEntryMap;->autoSortApkFiles()V

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->writeApk(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method public buildRaw()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Scanning Raw directory ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/apk/ApkModuleRawEncoder;

    invoke-direct {v0}, Lcom/reandroid/apk/ApkModuleRawEncoder;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apkeditor/compile/BuildOptions;

    iget-boolean v2, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->validateResDir:Z

    if-nez v2, :cond_0

    iget-object v2, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->resDirName:Ljava/lang/String;

    if-nez v2, :cond_0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleRawEncoder;->setKeepOriginal(Z)V

    const-string v2, "Keep original binaries"

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getSmaliCompiler()Lcom/reandroid/apkeditor/smali/SmaliCompiler;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleRawEncoder;->setDexEncoder(Lcom/reandroid/apk/DexEncoder;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getDexProfileEncoder()Lcom/reandroid/apk/DexProfileEncoder;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleRawEncoder;->setDexProfileEncoder(Lcom/reandroid/apk/DexProfileEncoder;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    iget-object v3, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->frameworkVersion:Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Lcom/reandroid/apk/ApkModule;->setPreferredFramework(Ljava/lang/Integer;)V

    iget-object v3, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->frameworks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v2, v4}, Lcom/reandroid/apk/ApkModule;->addExternalFramework(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    iget-object v1, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModuleRawEncoder;->scanDirectory(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModuleRawEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->writeApk(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method public buildXml()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Scanning XML directory ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->logMessage(Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/coder/CoderSetting;->setLogger(Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;)V

    new-instance v0, Lcom/reandroid/apk/ApkModuleXmlEncoder;

    invoke-direct {v0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apkeditor/compile/BuildOptions;

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getSmaliCompiler()Lcom/reandroid/apkeditor/smali/SmaliCompiler;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->setDexEncoder(Lcom/reandroid/apk/DexEncoder;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getDexProfileEncoder()Lcom/reandroid/apk/DexProfileEncoder;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->setDexProfileEncoder(Lcom/reandroid/apk/DexProfileEncoder;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    iget-object v3, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->frameworkVersion:Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Lcom/reandroid/apk/ApkModule;->setPreferredFramework(Ljava/lang/Integer;)V

    iget-object v3, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->frameworks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v2, v4}, Lcom/reandroid/apk/ApkModule;->addExternalFramework(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    iget-object v1, v1, Lcom/reandroid/apkeditor/compile/BuildOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->scanDirectory(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModuleXmlEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/compile/Builder;->writeApk(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method public runCommand()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/compile/BuildOptions;

    iget-object v1, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/compile/Builder;->delete(Ljava/io/File;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->type:Ljava/lang/String;

    const-string v1, "sig"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/compile/Builder;->restoreSignatures()V

    return-void

    :cond_0
    const-string v1, "raw"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->buildRaw()V

    return-void

    :cond_1
    const-string v1, "xml"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->buildXml()V

    return-void

    :cond_2
    const-string v1, "json"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/compile/Builder;->buildJson()V

    :cond_3
    return-void
.end method
