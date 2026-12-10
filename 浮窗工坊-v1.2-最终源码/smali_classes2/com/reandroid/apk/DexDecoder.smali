.class public interface abstract Lcom/reandroid/apk/DexDecoder;
.super Ljava/lang/Object;
.source "DexDecoder.java"


# static fields
.field public static final DEX_DIRECTORY_NAME:Ljava/lang/String;

.field public static final SMALI_DIRECTORY_NAME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    sget-object v0, Lcom/reandroid/apk/DexFileInputSource;->DEX_DIRECTORY_NAME:Ljava/lang/String;

    sput-object v0, Lcom/reandroid/apk/DexDecoder;->DEX_DIRECTORY_NAME:Ljava/lang/String;

    .line 33
    const-string v0, "smali"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apk/DexDecoder;->SMALI_DIRECTORY_NAME:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public decodeDex(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object p1

    .line 28
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apk/DexFileInputSource;

    .line 29
    invoke-interface {p0, v0, p2}, Lcom/reandroid/apk/DexDecoder;->decodeDex(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract decodeDex(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
