.class public Lcom/reandroid/apkeditor/smali/SmaliCompiler;
.super Ljava/lang/Object;
.source "SmaliCompiler.java"

# interfaces
.implements Lcom/reandroid/apk/DexEncoder;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final buildOptions:Lcom/reandroid/apkeditor/compile/BuildOptions;

.field private minSdkVersion:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/compile/BuildOptions;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->buildOptions:Lcom/reandroid/apkeditor/compile/BuildOptions;

    return-void
.end method

.method public static apiToDexVersion(I)I
    .locals 1

    const/16 v0, 0x17

    if-gt p0, v0, :cond_0

    const/16 p0, 0x23

    return p0

    :cond_0
    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/16 p0, 0x27

    return p0

    :pswitch_1
    const/16 p0, 0x29

    return p0

    :pswitch_2
    const/16 p0, 0x28

    return p0

    :pswitch_3
    const/16 p0, 0x26

    return p0

    :pswitch_4
    const/16 p0, 0x25

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private build(Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->toDexCache(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 74
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->isModified(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->build(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0

    .line 77
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "Cached: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->logMessage(Ljava/lang/String;)V

    .line 78
    new-instance p0, Lcom/reandroid/archive/FileInputSource;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method private build(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Lcom/reandroid/archive/InputSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->buildOptions:Lcom/reandroid/apkeditor/compile/BuildOptions;

    iget-object v0, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->dexLib:Ljava/lang/String;

    const-string v1, "internal"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->buildWithInternalLib(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0

    .line 85
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->buildWithJesusFreke(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0
.end method

.method private buildWithInternalLib(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Lcom/reandroid/archive/InputSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "Smali<INTERNAL>: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->logMessage(Ljava/lang/String;)V

    .line 110
    invoke-static {}, Lcom/reandroid/dex/model/DexFile;->createDefault()Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    .line 111
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    .line 113
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->minSdkVersion:Ljava/lang/Integer;

    if-eqz p0, :cond_0

    .line 114
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 116
    :goto_0
    invoke-static {p0}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->apiToDexVersion(I)I

    move-result p0

    .line 117
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexFile;->setVersion(I)V

    .line 118
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/model/DexFile;->parseSmaliDirectory(Ljava/io/File;)V

    .line 119
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->refreshFull()V

    .line 120
    invoke-virtual {p1, p3}, Lcom/reandroid/dex/model/DexFile;->write(Ljava/io/File;)V

    .line 121
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->close()V

    .line 122
    new-instance p0, Lcom/reandroid/archive/FileInputSource;

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method private buildWithJesusFreke(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)Lcom/reandroid/archive/InputSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "Smali<JF>: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->logMessage(Ljava/lang/String;)V

    .line 89
    new-instance p1, Lorg/jf/smali/SmaliOptions;

    invoke-direct {p1}, Lorg/jf/smali/SmaliOptions;-><init>()V

    .line 90
    invoke-static {p3}, Lcom/reandroid/utils/io/FileUtil;->ensureParentDirectory(Ljava/io/File;)V

    .line 91
    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lorg/jf/smali/SmaliOptions;->outputDexFile:Ljava/lang/String;

    .line 92
    new-instance v0, Ljava/io/File;

    const-string v1, "markers.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 93
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 94
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lorg/jf/smali/SmaliOptions;->markersListFile:Ljava/lang/String;

    .line 96
    :cond_0
    iget v0, p1, Lorg/jf/smali/SmaliOptions;->jobs:I

    const/4 v1, 0x1

    if-gtz v0, :cond_1

    .line 97
    iput v1, p1, Lorg/jf/smali/SmaliOptions;->jobs:I

    .line 99
    :cond_1
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->minSdkVersion:Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 100
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    iput p0, p1, Lorg/jf/smali/SmaliOptions;->apiLevel:I

    .line 102
    :cond_2
    new-array p0, v1, [Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p0, v0

    invoke-static {p1, p0}, Lorg/jf/smali/Smali;->assemble(Lorg/jf/smali/SmaliOptions;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 106
    new-instance p0, Lcom/reandroid/archive/FileInputSource;

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0

    .line 104
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Failed to build smali, check the logs"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private isModified(Ljava/io/File;J)Z
    .locals 5

    .line 133
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    cmp-long v0, v0, p2

    const/4 v1, 0x1

    if-lez v0, :cond_0

    return v1

    .line 136
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    .line 139
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    return v2

    .line 143
    :cond_2
    array-length v0, p1

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_4

    aget-object v4, p1, v3

    .line 144
    invoke-direct {p0, v4, p2, p3}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->isModified(Ljava/io/File;J)Z

    move-result v4

    if-eqz v4, :cond_3

    return v1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v2
.end method

.method private isModified(Ljava/io/File;Ljava/io/File;)Z
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->buildOptions:Lcom/reandroid/apkeditor/compile/BuildOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/compile/BuildOptions;->noCache:Z

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 130
    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->isModified(Ljava/io/File;J)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private listClassesDirectories(Ljava/io/File;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 156
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 157
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 160
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    return-object v0

    .line 164
    :cond_1
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 165
    invoke-static {v3}, Lcom/reandroid/apkeditor/smali/SmaliUtil;->isClassesDir(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 166
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "WARN: Ignore: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->logMessage(Ljava/lang/String;)V

    goto :goto_1

    .line 169
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 171
    :cond_3
    invoke-static {v0}, Lcom/reandroid/apkeditor/smali/SmaliUtil;->sortDexFiles(Ljava/util/List;)V

    return-object v0
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    .line 178
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 180
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private toDexCache(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 151
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 152
    new-instance v0, Ljava/io/File;

    const-string v1, ".cache"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 153
    new-instance p0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/apkeditor/smali/SmaliUtil;->getDexNumber(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/apkeditor/smali/SmaliUtil;->getDexFileName(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public buildDexFiles(Lcom/reandroid/apk/ApkModuleEncoder;Ljava/io/File;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/apk/ApkModuleEncoder;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    new-instance v0, Ljava/io/File;

    const-string v1, "smali"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 50
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 53
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModuleEncoder;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMinSdkVersion()Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->minSdkVersion:Ljava/lang/Integer;

    .line 57
    :cond_1
    iget-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->minSdkVersion:Ljava/lang/Integer;

    if-nez p1, :cond_2

    const/16 p1, 0x18

    .line 58
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->minSdkVersion:Ljava/lang/Integer;

    .line 60
    :cond_2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 61
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->listClassesDirectories(Ljava/io/File;)Ljava/util/List;

    move-result-object p2

    .line 63
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 64
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    add-int/lit8 v1, v1, 0x1

    .line 66
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-long v4, v1

    int-to-long v6, v0

    invoke-static {v4, v5, v6, v7}, Lcom/reandroid/utils/StringsUtil;->formatNumber(JJ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 67
    invoke-direct {p0, v3, v2}, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->build(Ljava/lang/String;Ljava/io/File;)Lcom/reandroid/archive/InputSource;

    move-result-object v2

    .line 68
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object p1
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliCompiler;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
