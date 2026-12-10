.class public Lcom/reandroid/apkeditor/refactor/AutoRefactor;
.super Ljava/lang/Object;
.source "AutoRefactor.java"


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final mApkModule:Lcom/reandroid/apk/ApkModule;


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->mApkModule:Lcom/reandroid/apk/ApkModule;

    .line 35
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method private refactorResourceNames()V
    .locals 5

    .line 56
    const-string v0, "Validating resource names ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->logMessage(Ljava/lang/String;)V

    .line 57
    new-instance v0, Lcom/reandroid/identifiers/TableIdentifier;

    invoke-direct {v0}, Lcom/reandroid/identifiers/TableIdentifier;-><init>()V

    .line 58
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->mApkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    .line 59
    invoke-virtual {v0, v1}, Lcom/reandroid/identifiers/TableIdentifier;->load(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 60
    invoke-virtual {v0}, Lcom/reandroid/identifiers/TableIdentifier;->validateSpecNames()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 62
    const-string v0, "All resource names are valid"

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->logMessage(Ljava/lang/String;)V

    return-void

    .line 66
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/identifiers/TableIdentifier;->getPackages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/PackageIdentifier;

    .line 67
    invoke-virtual {v2}, Lcom/reandroid/identifiers/PackageIdentifier;->list()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/identifiers/TypeIdentifier;

    .line 68
    new-instance v4, Lcom/reandroid/apkeditor/refactor/EntryRefactor;

    invoke-direct {v4, v3}, Lcom/reandroid/apkeditor/refactor/EntryRefactor;-><init>(Lcom/reandroid/identifiers/TypeIdentifier;)V

    .line 69
    invoke-virtual {v4}, Lcom/reandroid/apkeditor/refactor/EntryRefactor;->refactorAll()I

    goto :goto_0

    .line 72
    :cond_2
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->logMessage(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    .line 88
    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 80
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 93
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public refactor()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->refactorResourceNames()V

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->refactorFilePaths()I

    return-void
.end method

.method public refactorFilePaths()I
    .locals 4

    .line 42
    const-string v0, "Validating file paths ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->logMessage(Ljava/lang/String;)V

    .line 44
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->mApkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object p0

    .line 45
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    .line 46
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ResFile;->buildPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 47
    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 50
    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
