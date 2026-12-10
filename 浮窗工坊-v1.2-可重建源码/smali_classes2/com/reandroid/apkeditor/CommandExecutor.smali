.class public Lcom/reandroid/apkeditor/CommandExecutor;
.super Ljava/lang/Object;
.source "CommandExecutor.java"

# interfaces
.implements Lcom/reandroid/apk/APKLogger;
.implements Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/apkeditor/Options;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/apk/APKLogger;",
        "Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;"
    }
.end annotation


# instance fields
.field private mEnableLog:Z

.field private mLogTag:Ljava/lang/String;

.field private final options:Lcom/reandroid/apkeditor/Options;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/apkeditor/CommandExecutor;->options:Lcom/reandroid/apkeditor/Options;

    .line 37
    iput-object p2, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    const/4 p1, 0x1

    .line 38
    iput-boolean p1, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mEnableLog:Z

    return-void
.end method

.method protected static clearMeta(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    .line 140
    invoke-static {p0}, Lcom/reandroid/apkeditor/CommandExecutor;->removeSignature(Lcom/reandroid/apk/ApkModule;)V

    const/4 v0, 0x0

    .line 141
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    return-void
.end method

.method protected static removeSignature(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    .line 145
    const-string v0, "^META-INF/.+\\.(([MS]F)|(RSA))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->removeIf(Ljava/util/regex/Pattern;)V

    .line 146
    const-string v0, "stamp-cert-sha256"

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    return-void
.end method


# virtual methods
.method protected applyExtractNativeLibs(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)V
    .locals 2

    if-eqz p2, :cond_3

    .line 68
    const-string v0, "manifest"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasAndroidManifest()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 70
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->isExtractNativeLibs()Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_0

    .line 74
    :cond_0
    const-string v0, "true"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 75
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    .line 76
    :cond_1
    const-string v0, "false"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 77
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 81
    :cond_2
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Applying: extractNativeLibs="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/apkeditor/CommandExecutor;->logMessage(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p1, v1}, Lcom/reandroid/apk/ApkModule;->setExtractNativeLibs(Ljava/lang/Boolean;)V

    :cond_3
    return-void
.end method

.method protected delete(Ljava/io/File;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 51
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Delete: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/CommandExecutor;->logMessage(Ljava/lang/String;)V

    .line 55
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 56
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return-void

    .line 57
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 58
    invoke-static {p1}, Lcom/reandroid/apkeditor/Util;->deleteDir(Ljava/io/File;)V

    :cond_1
    return-void
.end method

.method protected getOptions()Lcom/reandroid/apkeditor/Options;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 62
    iget-object p0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->options:Lcom/reandroid/apkeditor/Options;

    return-object p0
.end method

.method public logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 104
    iget-boolean v0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mEnableLog:Z

    if-nez v0, :cond_0

    return-void

    .line 107
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/reandroid/commons/utils/log/Logger;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public logMessage(Ljava/lang/String;)V
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mEnableLog:Z

    if-nez v0, :cond_0

    return-void

    .line 100
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/commons/utils/log/Logger;->i(Ljava/lang/String;)V

    return-void
.end method

.method public logMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 118
    iget-boolean p1, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mEnableLog:Z

    if-nez p1, :cond_0

    return-void

    .line 121
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/commons/utils/log/Logger;->sameLine(Ljava/lang/String;)V

    return-void
.end method

.method public logVerbose(Ljava/lang/String;)V
    .locals 1

    .line 111
    iget-boolean v0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mEnableLog:Z

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/commons/utils/log/Logger;->sameLine(Ljava/lang/String;)V

    return-void
.end method

.method public logVerbose(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 126
    iget-boolean p1, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mEnableLog:Z

    if-nez p1, :cond_0

    return-void

    .line 129
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/commons/utils/log/Logger;->sameLine(Ljava/lang/String;)V

    return-void
.end method

.method public logVersion()V
    .locals 3

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Using: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " version "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/CommandExecutor;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method public logWarn(Ljava/lang/String;)V
    .locals 1

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/commons/utils/log/Logger;->e(Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/CommandExecutor;->runCommand()V

    return-void
.end method

.method public runCommand()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Method not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setEnableLog(Z)V
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mEnableLog:Z

    return-void
.end method

.method protected setLogTag(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 88
    const-string p1, ""

    .line 90
    :cond_0
    iput-object p1, p0, Lcom/reandroid/apkeditor/CommandExecutor;->mLogTag:Ljava/lang/String;

    return-void
.end method
