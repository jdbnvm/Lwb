.class public Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;
.super Ljava/lang/Object;
.source "DexProfileDecoderImpl.java"

# interfaces
.implements Lcom/reandroid/apk/DexProfileDecoder;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final options:Lcom/reandroid/apkeditor/decompile/DecompileOptions;


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/decompile/DecompileOptions;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->options:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    return-void
.end method

.method private isEnabled(Lcom/reandroid/apk/ApkModule;)Z
    .locals 1

    .line 49
    iget-object p0, p0, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->options:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean p0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->dexProfile:Z

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 52
    :cond_0
    sget-object p0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROF:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROFM:Ljava/lang/String;

    .line 53
    invoke-virtual {p1, p0}, Lcom/reandroid/apk/ApkModule;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 62
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public decodeDexProfile(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->isEnabled(Lcom/reandroid/apk/ApkModule;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    const-string v0, "Decoding assets/dexopt ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->logMessage(Ljava/lang/String;)V

    .line 42
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDirectory;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;-><init>()V

    .line 43
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->readApk(Lcom/reandroid/archive/ZipEntryMap;)V

    .line 44
    const-string v1, "Scanning dex files for profile ..."

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->logMessage(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->linkApk(Lcom/reandroid/archive/ZipEntryMap;)V

    .line 46
    new-instance p0, Ljava/io/File;

    sget-object p1, Lcom/reandroid/dex/dexopt/ProfileFile;->DECODE_DIR_NAME:Ljava/lang/String;

    invoke-direct {p0, p2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->decodeToJsonDir(Ljava/io/File;)V

    return-void
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/reandroid/apkeditor/decompile/DexProfileDecoderImpl;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
