.class public Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;
.super Ljava/lang/Object;
.source "PublicXmlRefactor.java"


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final apkModule:Lcom/reandroid/apk/ApkModule;

.field private final pubXmlFile:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    .line 32
    iput-object p2, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->pubXmlFile:Ljava/io/File;

    .line 33
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method


# virtual methods
.method logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    .line 66
    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 58
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 71
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public refactor()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Loading: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->pubXmlFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->logMessage(Ljava/lang/String;)V

    .line 37
    new-instance v0, Lcom/reandroid/identifiers/TableIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/TableIdentifier;-><init>()V

    .line 39
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->pubXmlFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/reandroid/identifiers/TableIdentifier;->loadPublicXml(Ljava/io/File;)Lcom/reandroid/identifiers/PackageIdentifier;
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    const-string v1, "Applying from public xml ..."

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->logMessage(Ljava/lang/String;)V

    .line 44
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/identifiers/TableIdentifier;->setTableBlock(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 45
    invoke-virtual {v0}, Lcom/reandroid/identifiers/TableIdentifier;->renameSpecs()I

    move-result v0

    if-nez v0, :cond_0

    .line 47
    const-string v1, "Nothing renamed !"

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->logMessage(Ljava/lang/String;)V

    .line 49
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Renamed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->logMessage(Ljava/lang/String;)V

    .line 50
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->removeUnusedSpecs()Z

    return-void

    :catch_0
    move-exception p0

    .line 41
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
