.class public Lcom/reandroid/apkeditor/protect/Protector;
.super Lcom/reandroid/apkeditor/CommandExecutor;
.source "Protector.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apkeditor/CommandExecutor<",
        "Lcom/reandroid/apkeditor/protect/ProtectorOptions;",
        ">;"
    }
.end annotation


# instance fields
.field private mApkModule:Lcom/reandroid/apk/ApkModule;


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/protect/ProtectorOptions;)V
    .locals 1

    .line 29
    const-string v0, "[PROTECT] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getApkModule()Lcom/reandroid/apk/ApkModule;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/Protector;->mApkModule:Lcom/reandroid/apk/ApkModule;

    return-object p0
.end method

.method public bridge synthetic getOptions()Lcom/reandroid/apkeditor/Options;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Protector;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object p0

    return-object p0
.end method

.method public getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/apkeditor/CommandExecutor;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object p0

    check-cast p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    return-object p0
.end method

.method public runCommand()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Protector;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object v0

    .line 48
    iget-object v1, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/protect/Protector;->delete(Ljava/io/File;)V

    .line 49
    iget-object v1, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->inputFile:Ljava/io/File;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/io/File;

    invoke-static {p0, v1, v3}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Lcom/reandroid/apk/APKLogger;Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    .line 50
    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    .line 51
    invoke-static {v1}, Lcom/reandroid/apkeditor/Util;->isProtected(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 53
    iget-object v0, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/Protector;->logMessage(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/protect/Protector;->logMessage(Ljava/lang/String;)V

    return-void

    .line 57
    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/protect/Protector;->setApkModule(Lcom/reandroid/apk/ApkModule;)V

    .line 58
    new-instance v2, Lcom/reandroid/apkeditor/protect/ManifestConfuser;

    invoke-direct {v2, p0}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;)V

    invoke-virtual {v2}, Lcom/reandroid/apkeditor/protect/ManifestConfuser;->confuse()V

    .line 59
    new-instance v2, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;

    invoke-direct {v2, p0}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;)V

    invoke-virtual {v2}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->confuse()V

    .line 60
    new-instance v2, Lcom/reandroid/apkeditor/protect/FileNameConfuser;

    invoke-direct {v2, p0}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;)V

    invoke-virtual {v2}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->confuse()V

    .line 61
    new-instance v2, Lcom/reandroid/apkeditor/protect/TableConfuser;

    invoke-direct {v2, p0}, Lcom/reandroid/apkeditor/protect/TableConfuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;)V

    invoke-virtual {v2}, Lcom/reandroid/apkeditor/protect/TableConfuser;->confuse()V

    .line 62
    new-instance v2, Lcom/reandroid/apkeditor/protect/DexConfuser;

    invoke-direct {v2, p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;)V

    invoke-virtual {v2}, Lcom/reandroid/apkeditor/protect/DexConfuser;->confuse()V

    .line 63
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    .line 64
    const-string v2, "Writing apk ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/protect/Protector;->logMessage(Ljava/lang/String;)V

    .line 65
    iget-boolean v2, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->confuse_zip:Z

    if-eqz v2, :cond_1

    .line 66
    const-string v2, "Confusing zip structure ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/protect/Protector;->logMessage(Ljava/lang/String;)V

    .line 67
    new-instance v2, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;

    iget-object v3, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->outputFile:Ljava/io/File;

    invoke-direct {v2, v1, v3}, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;-><init>(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V

    invoke-virtual {v2}, Lcom/reandroid/apkeditor/protect/ProtectedFileWriter;->write()V

    goto :goto_0

    .line 69
    :cond_1
    iget-object v2, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Lcom/reandroid/apk/ApkModule;->writeApk(Ljava/io/File;)V

    .line 71
    :goto_0
    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->close()V

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saved to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->outputFile:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/Protector;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public setApkModule(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/Protector;->mApkModule:Lcom/reandroid/apk/ApkModule;

    return-void
.end method
