.class public abstract Lcom/reandroid/apk/ApkModuleCoder;
.super Ljava/lang/Object;
.source "ApkModuleCoder.java"


# static fields
.field public static final ROOT_DIRECTORY_NAME:Ljava/lang/String; = "root"

.field public static final SIGNATURE_DIRECTORY_NAME:Ljava/lang/String; = "signatures"


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method getApkLogger()Lcom/reandroid/apk/APKLogger;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleCoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-object p0
.end method

.method public abstract getApkModule()Lcom/reandroid/apk/ApkModule;
.end method

.method logError(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleCoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    .line 42
    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/reandroid/apk/APKLogger;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleCoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 34
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/apk/ApkModuleCoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 47
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/reandroid/apk/ApkModuleCoder;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
