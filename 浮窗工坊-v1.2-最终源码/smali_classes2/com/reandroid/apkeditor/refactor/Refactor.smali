.class public Lcom/reandroid/apkeditor/refactor/Refactor;
.super Lcom/reandroid/apkeditor/CommandExecutor;
.source "Refactor.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apkeditor/CommandExecutor<",
        "Lcom/reandroid/apkeditor/refactor/RefactorOptions;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/refactor/RefactorOptions;)V
    .locals 1

    .line 27
    const-string v0, "[REFACTOR] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public runCommand()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/Refactor;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;

    .line 32
    iget-object v1, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/refactor/Refactor;->delete(Ljava/io/File;)V

    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Loading apk: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 34
    iget-object v1, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->inputFile:Ljava/io/File;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/io/File;

    invoke-static {p0, v1, v2}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Lcom/reandroid/apk/APKLogger;Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    .line 35
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 38
    invoke-static {v1}, Lcom/reandroid/apkeditor/Util;->isProtected(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 40
    iget-object v0, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 41
    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    return-void

    .line 44
    :cond_0
    iget-boolean v2, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->fixTypeNames:Z

    if-eqz v2, :cond_1

    .line 45
    new-instance v2, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;

    invoke-direct {v2, v1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;-><init>(Lcom/reandroid/apk/ApkModule;)V

    .line 46
    invoke-virtual {v2, p0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->setApkLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 47
    invoke-virtual {v2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactor()V

    .line 49
    :cond_1
    iget-object v2, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->publicXml:Ljava/io/File;

    if-eqz v2, :cond_2

    .line 50
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Renaming from: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->publicXml:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 51
    new-instance v2, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;

    iget-object v3, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->publicXml:Ljava/io/File;

    invoke-direct {v2, v1, v3}, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;-><init>(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V

    .line 53
    invoke-virtual {v2}, Lcom/reandroid/apkeditor/refactor/PublicXmlRefactor;->refactor()V

    goto :goto_0

    .line 55
    :cond_2
    const-string v2, "Auto refactoring ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 56
    new-instance v2, Lcom/reandroid/apkeditor/refactor/AutoRefactor;

    invoke-direct {v2, v1}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;-><init>(Lcom/reandroid/apk/ApkModule;)V

    .line 57
    invoke-virtual {v2}, Lcom/reandroid/apkeditor/refactor/AutoRefactor;->refactor()V

    .line 58
    const-string v2, "Auto renamed entries"

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 59
    new-instance v2, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 60
    invoke-virtual {v2}, Lcom/reandroid/apkeditor/refactor/StringValueNameGenerator;->refactor()V

    .line 62
    :goto_0
    iget-boolean v2, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->cleanMeta:Z

    if-eqz v2, :cond_3

    .line 63
    const-string v2, "Clearing META-INF ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 64
    invoke-static {v1}, Lcom/reandroid/apkeditor/refactor/Refactor;->clearMeta(Lcom/reandroid/apk/ApkModule;)V

    .line 66
    :cond_3
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->refreshTable()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 68
    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 70
    :cond_4
    const-string v2, "Writing apk ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    .line 71
    iget-object v2, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->writeApk(Ljava/io/File;)V

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saved to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/refactor/Refactor;->logMessage(Ljava/lang/String;)V

    return-void

    .line 36
    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Don\'t have "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
