.class public final Lcom/bo/injector/core/Injector;
.super Ljava/lang/Object;
.source "Injector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bo/injector/core/Injector$Info;
    }
.end annotation


# static fields
.field private static final ATTR_AUTHORITIES:I = 0x1010018

.field private static final ATTR_EXPORTED:I = 0x1010010

.field private static final ATTR_NAME:I = 0x1010003

.field public static final CFG_ASSET:Ljava/lang/String; = "assets/bo_inject.json"

.field public static final MEM_LIB:Ljava/lang/String; = "lib/arm64-v8a/libbomem.so"

.field public static final MEM_LIB32:Ljava/lang/String; = "lib/armeabi-v7a/libbomem.so"

.field private static final PACKER_LIBS:[Ljava/lang/String;

.field public static final PERM_OVERLAY:Ljava/lang/String; = "android.permission.SYSTEM_ALERT_WINDOW"

.field public static final PROVIDER_CLASS:Ljava/lang/String; = "com.inject.OverlayInit"

.field public static volatile lastHookInfo:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xc

    .line 33
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "libjiagu"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "libshell"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "libDexHelper"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "libmobisec"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "libSecShell"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "libnesec"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "libbaiduprotect"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "libkwscmm"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "libmetasec"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "pairipcore"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "libexec.so"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "libsecexe"

    aput-object v2, v0, v1

    sput-object v0, Lcom/bo/injector/core/Injector;->PACKER_LIBS:[Ljava/lang/String;

    .line 40
    const-string v0, ""

    sput-object v0, Lcom/bo/injector/core/Injector;->lastHookInfo:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSo(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;[B)V
    .locals 1

    if-eqz p2, :cond_0

    .line 260
    array-length v0, p2

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->containsFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 261
    new-instance v0, Lcom/reandroid/archive/ByteInputSource;

    invoke-direct {v0, p2, p1}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    const/4 p2, 0x1

    .line 262
    invoke-virtual {v0, p2}, Lcom/reandroid/archive/ByteInputSource;->setUncompressed(Z)V

    .line 263
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/UncompressedFiles;->addPath(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static analyze(Ljava/io/File;)Lcom/bo/injector/core/Injector$Info;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-static {p0}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 71
    :try_start_0
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 73
    new-instance v2, Lcom/bo/injector/core/Injector$Info;

    invoke-direct {v2}, Lcom/bo/injector/core/Injector$Info;-><init>()V

    .line 74
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/bo/injector/core/Injector$Info;->pkg:Ljava/lang/String;

    .line 75
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationLabelString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/bo/injector/core/Injector$Info;->label:Ljava/lang/String;

    .line 76
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/bo/injector/core/Injector$Info;->versionName:Ljava/lang/String;

    .line 77
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionCode()Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lcom/bo/injector/core/Injector$Info;->versionCode:Ljava/lang/Integer;

    .line 78
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMinSdkVersion()Ljava/lang/Integer;

    move-result-object v3

    if-nez v3, :cond_0

    const/16 v3, 0x15

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_0
    iput v3, v2, Lcom/bo/injector/core/Injector$Info;->minSdk:I

    .line 80
    invoke-static {v0}, Lcom/bo/injector/core/Injector;->countDex(Lcom/reandroid/apk/ApkModule;)I

    move-result v3

    iput v3, v2, Lcom/bo/injector/core/Injector$Info;->dexCount:I

    .line 81
    const-string v3, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getUsesPermission(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    iput-boolean v3, v2, Lcom/bo/injector/core/Injector$Info;->hasOverlay:Z

    .line 82
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/bo/injector/core/Injector$Info;->size:J

    .line 83
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listInputSources()Ljava/util/List;

    move-result-object p0

    .line 84
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    iput v3, v2, Lcom/bo/injector/core/Injector$Info;->entryCount:I

    .line 85
    invoke-static {v1, p0}, Lcom/bo/injector/core/Injector;->detectPacker(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/bo/injector/core/Injector$Info;->packer:Ljava/lang/String;

    .line 86
    invoke-static {p0}, Lcom/bo/injector/core/Injector;->describeAbi(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/bo/injector/core/Injector$Info;->abi:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 90
    :try_start_1
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-object v2

    .line 72
    :cond_2
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    const-string v1, "\u6e05\u5355\u89e3\u6790\u5931\u8d25\uff08\u53ef\u80fd\u88ab\u52a0\u56fa/\u635f\u574f\uff09"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    .line 90
    :try_start_3
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 93
    :catchall_2
    throw p0
.end method

.method private static countDex(Lcom/reandroid/apk/ApkModule;)I
    .locals 5

    const/4 v0, 0x1

    move v1, v0

    .line 305
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "classes"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".dex"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apk/ApkModule;->containsFile(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v1, v3

    goto :goto_0

    .line 306
    :cond_0
    const-string v2, "classes.dex"

    invoke-virtual {p0, v2}, Lcom/reandroid/apk/ApkModule;->containsFile(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    sub-int/2addr v1, v0

    return v1
.end method

.method private static describeAbi(Ljava/util/List;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 203
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/archive/InputSource;

    .line 204
    invoke-virtual {v4}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 205
    const-string v5, "lib/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 206
    const-string v5, "lib/armeabi-v7a/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    move v2, v6

    goto :goto_0

    .line 207
    :cond_1
    const-string v5, "lib/arm64-v8a/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v0, v6

    goto :goto_0

    .line 208
    :cond_2
    const-string v5, "lib/x86/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v3, v6

    goto :goto_0

    .line 209
    :cond_3
    const-string v5, "lib/x86_64/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v1, v6

    goto :goto_0

    :cond_4
    if-nez v0, :cond_6

    if-nez v1, :cond_6

    if-nez v2, :cond_5

    if-nez v3, :cond_5

    .line 213
    const-string p0, "\u7eaf Java\uff0864 \u4f4d\uff09"

    return-object p0

    .line 212
    :cond_5
    const-string p0, "32 \u4f4d"

    return-object p0

    .line 211
    :cond_6
    const-string p0, "64 \u4f4d"

    return-object p0
.end method

.method private static detectPacker(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;Ljava/util/List;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationClassName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 283
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 284
    const-string v1, "stubapp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "jiagu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "shell"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "mobisec"

    .line 285
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pairip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return-object p0

    .line 289
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 290
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    .line 291
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 292
    const-string v2, "lib/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 293
    sget-object v2, Lcom/bo/injector/core/Injector;->PACKER_LIBS:[Ljava/lang/String;

    array-length v3, v2

    :goto_1
    if-ge v1, v3, :cond_2

    aget-object v4, v2, v1

    .line 294
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 295
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 300
    :cond_4
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p0, 0x0

    return-object p0

    :cond_5
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static findProvider(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 5

    .line 188
    const-string v0, "provider"

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->listElements(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 189
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v1

    .line 190
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 191
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 192
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "name"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "com.inject.OverlayInit"

    .line 193
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static has32OnlyLibs(Lcom/reandroid/apk/ApkModule;)Z
    .locals 8

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listInputSources()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    move v4, v3

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/archive/InputSource;

    .line 270
    invoke-virtual {v5}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 271
    const-string v7, "lib/"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 272
    const-string v7, "lib/armeabi-v7a/"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v1, v6

    goto :goto_0

    .line 273
    :cond_1
    const-string v7, "lib/arm64-v8a/"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    move v3, v6

    goto :goto_0

    .line 274
    :cond_2
    const-string v7, "lib/x86/"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    move v2, v6

    goto :goto_0

    .line 275
    :cond_3
    const-string v7, "lib/x86_64/"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v4, v6

    goto :goto_0

    :cond_4
    if-nez v1, :cond_5

    if-eqz v2, :cond_6

    :cond_5
    if-nez v3, :cond_6

    if-nez v4, :cond_6

    return v6

    :cond_6
    return v0
.end method

.method private static hasAnyLib(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)Z
    .locals 1

    .line 252
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listInputSources()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    .line 253
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 254
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[B)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 98
    invoke-static/range {v0 .. v7}, Lcom/bo/injector/core/Injector;->inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[B[BLjava/util/Map;)V

    return-void
.end method

.method public static inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[BLjava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "[B[B[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, p6

    .line 104
    invoke-static/range {v0 .. v7}, Lcom/bo/injector/core/Injector;->inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[B[BLjava/util/Map;)V

    return-void
.end method

.method public static inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[B[BLjava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "[B[B[B[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    .line 111
    invoke-static/range {v0 .. v8}, Lcom/bo/injector/core/Injector;->inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[B[BLjava/util/Map;Z)V

    return-void
.end method

.method public static inject(Ljava/io/File;Ljava/io/File;Ljava/lang/String;[B[B[B[BLjava/util/Map;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "[B[B[B[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    const-string v0, "lib/armeabi-v7a/"

    const-string v1, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-static {p0}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    const/4 v2, 0x0

    .line 121
    :try_start_0
    invoke-virtual {p0, v2}, Lcom/reandroid/apk/ApkModule;->setLoadDefaultFramework(Z)V

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 125
    invoke-virtual {v3, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getUsesPermission(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v4

    if-nez v4, :cond_0

    .line 126
    invoke-virtual {v3, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->addUsesPermission(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 130
    :cond_0
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 132
    invoke-static {v1}, Lcom/bo/injector/core/Injector;->findProvider(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v4

    if-nez v4, :cond_1

    .line 134
    const-string v4, "provider"

    invoke-virtual {v1, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    .line 135
    const-string v4, "name"

    const v5, 0x1010003

    invoke-virtual {v1, v4, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v4

    const-string v5, "com.inject.OverlayInit"

    invoke-virtual {v4, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    .line 136
    const-string v4, "authorities"

    const v5, 0x1010018

    invoke-virtual {v1, v4, v5}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v4

    invoke-virtual {v4, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    .line 137
    const-string p2, "exported"

    const v4, 0x1010010

    invoke-virtual {v1, p2, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p2

    invoke-virtual {p2, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsBoolean(Z)V

    .line 139
    :cond_1
    invoke-virtual {v3}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refreshFull()V

    .line 141
    new-instance p2, Lcom/reandroid/archive/ByteInputSource;

    invoke-static {p0}, Lcom/bo/injector/core/Injector;->nextDexName(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, p3, v1}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    .line 142
    new-instance p2, Lcom/reandroid/archive/ByteInputSource;

    const-string p3, "assets/bo_inject.json"

    invoke-direct {p2, p4, p3}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    .line 143
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ApkModule;->containsFile(Ljava/lang/String;)Z

    move-result p2

    const/4 p3, 0x1

    if-nez p2, :cond_2

    invoke-static {p0, v0}, Lcom/bo/injector/core/Injector;->hasAnyLib(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_2

    move p2, v2

    goto :goto_0

    :cond_2
    move p2, p3

    .line 144
    :goto_0
    const-string p4, "lib/arm64-v8a/"

    invoke-static {p0, p4}, Lcom/bo/injector/core/Injector;->hasAnyLib(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)Z

    move-result p4

    .line 145
    const-string v0, "lib/x86/"

    invoke-static {p0, v0}, Lcom/bo/injector/core/Injector;->hasAnyLib(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez p4, :cond_3

    if-nez p2, :cond_3

    move v2, p3

    :cond_3
    if-eqz p2, :cond_4

    .line 147
    const-string p3, "lib/armeabi-v7a/libbomem.so"

    invoke-static {p0, p3, p6}, Lcom/bo/injector/core/Injector;->addSo(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;[B)V

    :cond_4
    if-nez p4, :cond_5

    if-nez p2, :cond_6

    if-nez v2, :cond_6

    .line 149
    :cond_5
    invoke-static {p0}, Lcom/bo/injector/core/Injector;->has32OnlyLibs(Lcom/reandroid/apk/ApkModule;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 150
    const-string p2, "lib/arm64-v8a/libbomem.so"

    invoke-static {p0, p2, p5}, Lcom/bo/injector/core/Injector;->addSo(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;[B)V

    :cond_6
    if-eqz p7, :cond_8

    .line 154
    invoke-interface {p7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_7
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 155
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p4

    if-eqz p4, :cond_7

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    if-eqz p4, :cond_7

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, [B

    array-length p4, p4

    if-eqz p4, :cond_7

    .line 156
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {p0, p4}, Lcom/reandroid/apk/ApkModule;->containsFile(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_7

    .line 157
    new-instance p4, Lcom/reandroid/archive/ByteInputSource;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, [B

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-direct {p4, p5, p3}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    invoke-virtual {p0, p4}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    goto :goto_1

    :cond_8
    if-eqz p8, :cond_9

    .line 162
    invoke-static {p0, p1}, Lcom/bo/injector/core/Injector;->patchDex(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V

    goto :goto_2

    .line 164
    :cond_9
    const-string p2, "\u7f51\u7edc\u76d1\u542c\uff1a\u672a\u5f00\u542f"

    sput-object p2, Lcom/bo/injector/core/Injector;->lastHookInfo:Ljava/lang/String;

    .line 167
    :goto_2
    invoke-virtual {p0, p1}, Lcom/reandroid/apk/ApkModule;->createApkFileWriter(Ljava/io/File;)Lcom/reandroid/archive/writer/ApkFileWriter;

    move-result-object p1

    .line 168
    new-instance p2, Lcom/reandroid/archive/writer/ZipAligner;

    invoke-direct {p2}, Lcom/reandroid/archive/writer/ZipAligner;-><init>()V

    const/4 p3, 0x4

    .line 169
    invoke-virtual {p2, p3}, Lcom/reandroid/archive/writer/ZipAligner;->setDefaultAlignment(I)V

    .line 170
    sget-object p3, Lcom/reandroid/archive/writer/ZipAligner;->PREDICATE_NATIVE_LIBS:Ljava/util/function/Predicate;

    const/16 p4, 0x4000

    invoke-virtual {p2, p3, p4}, Lcom/reandroid/archive/writer/ZipAligner;->setFileAlignment(Ljava/util/function/Predicate;I)V

    .line 171
    invoke-virtual {p1, p2}, Lcom/reandroid/archive/writer/ApkFileWriter;->setZipAligner(Lcom/reandroid/archive/writer/ZipAligner;)V

    .line 172
    invoke-virtual {p1}, Lcom/reandroid/archive/writer/ApkFileWriter;->write()V

    .line 173
    invoke-virtual {p1}, Lcom/reandroid/archive/writer/ApkFileWriter;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 176
    :try_start_1
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    .line 131
    :cond_a
    :try_start_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u627e\u4e0d\u5230 <application>"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 123
    :cond_b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u6e05\u5355\u89e3\u6790\u5931\u8d25"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    .line 176
    :try_start_3
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 179
    :catchall_2
    throw p1
.end method

.method public static newAuthority(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 183
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".boovl."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x8

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static nextDexName(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x2

    .line 311
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "classes"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".dex"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ApkModule;->containsFile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 312
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static patchDex(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V
    .locals 9

    .line 218
    const-string v0, ");"

    .line 220
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 221
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    .line 222
    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->listInputSources()Ljava/util/List;

    move-result-object v2

    .line 223
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/archive/InputSource;

    .line 224
    invoke-virtual {v5}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 225
    const-string v7, ".dex"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "classes"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    add-int/lit8 v4, v4, 0x1

    .line 228
    :try_start_0
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 229
    invoke-virtual {v5, v7}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/OutputStream;)J

    .line 230
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    .line 231
    invoke-static {v5, p1}, Lcom/bo/injector/core/DexHook;->patch([BLjava/io/File;)[B

    move-result-object v5

    if-nez v5, :cond_1

    .line 233
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ":skip("

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v7, Lcom/bo/injector/core/DexHook;->debugInfo:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 236
    :cond_1
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":ok;"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    invoke-virtual {p0, v6}, Lcom/reandroid/apk/ApkModule;->removeInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    .line 238
    new-instance v7, Lcom/reandroid/archive/ByteInputSource;

    invoke-direct {v7, v5, v6}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    .line 239
    invoke-virtual {p0, v7}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception v5

    .line 242
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ":err("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 245
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    if-lez v3, :cond_3

    .line 246
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u7f51\u7edc\u76d1\u542c\uff1a\u5df2\u6302\u94a9 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u4e2a dex"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 247
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u7f51\u7edc\u76d1\u542c\uff1a\u672a\u6302\u94a9\uff08"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " dex\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff5c"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bo/injector/core/Injector;->lastHookInfo:Ljava/lang/String;

    return-void
.end method
