.class public Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/apk/DexProfileEncoder;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final options:Lcom/reandroid/apkeditor/compile/BuildOptions;


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/compile/BuildOptions;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->options:Lcom/reandroid/apkeditor/compile/BuildOptions;

    return-void
.end method

.method private isEnabled(Ljava/io/File;)Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->options:Lcom/reandroid/apkeditor/compile/BuildOptions;

    iget-boolean p0, p0, Lcom/reandroid/apkeditor/compile/BuildOptions;->dexProfile:Z

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    return p0
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private toDexOptDir(Ljava/io/File;)Ljava/io/File;
    .locals 1

    new-instance p0, Ljava/io/File;

    const-string v0, "root"

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/File;

    const-string v0, "assets"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    const-string v0, "dexopt"

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public encodeDexProfile(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/dexopt/ProfileFile;->DECODE_DIR_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->isEnabled(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v1, "Encoding assets/dexopt ..."

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->logMessage(Ljava/lang/String;)V

    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileDirectory;

    invoke-direct {v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;-><init>()V

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->encodeJsonDir(Ljava/io/File;)V

    new-instance v0, Ljava/io/File;

    const-string v2, ".cache"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v2, "dex"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->syncDexDirectory(Ljava/io/File;)V

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->updateDexDirectory(Ljava/io/File;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->refresh()V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->toDexOptDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Writing: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x3

    invoke-static {p1, v2}, Lcom/reandroid/utils/io/FileUtil;->shortPath(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->logMessage(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->writeTo(Ljava/io/File;)V

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileDirectory;->close()V

    return-void
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/apkeditor/compile/DexProfileEncoderImpl;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
