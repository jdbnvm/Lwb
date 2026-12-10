.class public Lorg/jf/dexlib2/analysis/ClassPathResolver;
.super Ljava/lang/Object;
.source "ClassPathResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;,
        Lorg/jf/dexlib2/analysis/ClassPathResolver$NotFoundException;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final classPathDirs:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final pathEntryLoader:Lorg/jf/dexlib2/analysis/PathEntryLoader;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    const-string v0, "Neither %s nor %s contain a dex file"

    const-string v1, ".odex"

    const-string v2, ".jar"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    invoke-interface {p4}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getDexFile()Lorg/jf/dexlib2/iface/DexFile;

    move-result-object v3

    .line 79
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassPathResolver;->classPathDirs:Ljava/lang/Iterable;

    .line 80
    new-instance p1, Lorg/jf/dexlib2/analysis/PathEntryLoader;

    invoke-interface {p4}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getDexFile()Lorg/jf/dexlib2/iface/DexFile;

    move-result-object v4

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v4

    invoke-direct {p1, v4}, Lorg/jf/dexlib2/analysis/PathEntryLoader;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassPathResolver;->pathEntryLoader:Lorg/jf/dexlib2/analysis/PathEntryLoader;

    if-nez p2, :cond_0

    .line 83
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object p1

    iget p1, p1, Lorg/jf/dexlib2/Opcodes;->api:I

    invoke-static {p4, p1}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->getDefaultBootClassPath(Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;I)Ljava/util/List;

    move-result-object p2

    .line 86
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const/4 v3, 0x0

    .line 88
    :try_start_0
    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->loadLocalOrDeviceBootClassPathEntry(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/jf/dexlib2/analysis/PathEntryLoader$NoDexException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lorg/jf/dexlib2/analysis/ClassPathResolver$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 103
    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 104
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x5

    invoke-virtual {p2, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 106
    :try_start_1
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->loadLocalOrDeviceBootClassPathEntry(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/jf/dexlib2/analysis/PathEntryLoader$NoDexException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/jf/dexlib2/analysis/ClassPathResolver$NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 110
    :catch_1
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    invoke-direct {p0, v4}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    .line 108
    :catch_2
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 113
    :cond_1
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    invoke-direct {p0, v4}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    :catch_3
    move-exception v4

    .line 90
    invoke-virtual {p2, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 91
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {p2, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 93
    :try_start_2
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->loadLocalOrDeviceBootClassPathEntry(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/jf/dexlib2/analysis/PathEntryLoader$NoDexException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Lorg/jf/dexlib2/analysis/ClassPathResolver$NotFoundException; {:try_start_2 .. :try_end_2} :catch_4

    goto :goto_0

    .line 97
    :catch_4
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    invoke-direct {p0, v4}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    .line 95
    :catch_5
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 100
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    invoke-direct {p0, v4}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    .line 118
    :cond_3
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 122
    :try_start_3
    invoke-direct {p0, p2}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->loadLocalClassPathEntry(Ljava/lang/String;)Z
    :try_end_3
    .catch Lorg/jf/dexlib2/analysis/PathEntryLoader$NoDexException; {:try_start_3 .. :try_end_3} :catch_6

    goto :goto_1

    :catch_6
    move-exception p0

    .line 124
    new-instance p1, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    invoke-direct {p1, p0}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 128
    :cond_4
    invoke-interface {p4}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getContainer()Lorg/jf/dexlib2/iface/MultiDexContainer;

    move-result-object p1

    .line 129
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/MultiDexContainer;->getDexEntryNames()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 130
    invoke-interface {p1, p3}, Lorg/jf/dexlib2/iface/MultiDexContainer;->getEntry(Ljava/lang/String;)Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object p3

    .line 132
    iget-object p4, p0, Lorg/jf/dexlib2/analysis/ClassPathResolver;->pathEntryLoader:Lorg/jf/dexlib2/analysis/PathEntryLoader;

    invoke-virtual {p4}, Lorg/jf/dexlib2/analysis/PathEntryLoader;->getClassProviders()Ljava/util/List;

    move-result-object p4

    new-instance v0, Lorg/jf/dexlib2/analysis/DexClassProvider;

    invoke-interface {p3}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getDexFile()Lorg/jf/dexlib2/iface/DexFile;

    move-result-object p3

    invoke-direct {v0, p3}, Lorg/jf/dexlib2/analysis/DexClassProvider;-><init>(Lorg/jf/dexlib2/iface/DexFile;)V

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 153
    invoke-direct {p0, p1, v0, p2, p3}, Lorg/jf/dexlib2/analysis/ClassPathResolver;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;)V

    return-void
.end method

.method private static bootClassPathForOat(Lorg/jf/dexlib2/dexbacked/OatFile;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/OatFile;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 376
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile;->getBootClassPath()Ljava/util/List;

    move-result-object p0

    .line 377
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    .line 378
    new-array p0, p0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "boot.oat"

    aput-object v1, p0, v0

    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    .line 380
    :cond_0
    const-string v0, ".art"

    const-string v1, ".oat"

    invoke-static {p0, v0, v1}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->replaceElementsSuffix(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getDefaultBootClassPath(Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;I)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry<",
            "*>;I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move/from16 v0, p1

    .line 237
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getContainer()Lorg/jf/dexlib2/iface/MultiDexContainer;

    move-result-object v1

    .line 239
    instance-of v2, v1, Lorg/jf/dexlib2/dexbacked/OatFile;

    if-eqz v2, :cond_0

    .line 240
    check-cast v1, Lorg/jf/dexlib2/dexbacked/OatFile;

    invoke-static {v1}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->bootClassPathForOat(Lorg/jf/dexlib2/dexbacked/OatFile;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 243
    :cond_0
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/MultiDexContainer$DexEntry;->getDexFile()Lorg/jf/dexlib2/iface/DexFile;

    move-result-object v1

    .line 245
    instance-of v2, v1, Lorg/jf/dexlib2/dexbacked/DexBackedOdexFile;

    if-eqz v2, :cond_1

    .line 246
    check-cast v1, Lorg/jf/dexlib2/dexbacked/DexBackedOdexFile;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedOdexFile;->getDependencies()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 249
    :cond_1
    const-string v1, "/system/framework/services.jar"

    const-string v2, "/system/framework/core.jar"

    const-string v3, "/system/framework/android.policy.jar"

    const/16 v4, 0x8

    const/4 v5, 0x4

    const/4 v6, 0x3

    const-string v7, "/system/framework/framework.jar"

    const/4 v8, 0x2

    const-string v9, "/system/framework/ext.jar"

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x5

    if-gt v0, v4, :cond_2

    .line 250
    new-array v0, v12, [Ljava/lang/String;

    aput-object v2, v0, v11

    aput-object v9, v0, v10

    aput-object v7, v0, v8

    aput-object v3, v0, v6

    aput-object v1, v0, v5

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_2
    const/16 v13, 0xb

    .line 256
    const-string v14, "/system/framework/core-junit.jar"

    const/4 v15, 0x6

    const-string v16, "/system/framework/bouncycastle.jar"

    move/from16 p0, v5

    const/4 v5, 0x7

    if-gt v0, v13, :cond_3

    .line 257
    new-array v0, v5, [Ljava/lang/String;

    aput-object v2, v0, v11

    aput-object v16, v0, v10

    aput-object v9, v0, v8

    aput-object v7, v0, v6

    aput-object v3, v0, p0

    aput-object v1, v0, v12

    aput-object v14, v0, v15

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_3
    move/from16 v17, v5

    const/16 v5, 0xd

    .line 265
    const-string v18, "/system/framework/apache-xml.jar"

    if-gt v0, v5, :cond_4

    .line 266
    new-array v0, v4, [Ljava/lang/String;

    aput-object v2, v0, v11

    aput-object v18, v0, v10

    aput-object v16, v0, v8

    aput-object v9, v0, v6

    aput-object v7, v0, p0

    aput-object v3, v0, v12

    aput-object v1, v0, v15

    aput-object v14, v0, v17

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_4
    const/16 v5, 0xf

    move/from16 v19, v4

    const/16 v4, 0x9

    if-gt v0, v5, :cond_5

    .line 276
    new-array v0, v4, [Ljava/lang/String;

    aput-object v2, v0, v11

    aput-object v14, v0, v10

    aput-object v16, v0, v8

    aput-object v9, v0, v6

    aput-object v7, v0, p0

    aput-object v3, v0, v12

    aput-object v1, v0, v15

    aput-object v18, v0, v17

    const-string v1, "/system/framework/filterfw.jar"

    aput-object v1, v0, v19

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_5
    const/16 v5, 0x11

    .line 286
    const-string v20, "/system/framework/telephony-common.jar"

    move/from16 v21, v4

    const/16 v4, 0xa

    if-gt v0, v5, :cond_6

    .line 288
    new-array v0, v4, [Ljava/lang/String;

    aput-object v2, v0, v11

    aput-object v14, v0, v10

    aput-object v16, v0, v8

    aput-object v9, v0, v6

    aput-object v7, v0, p0

    aput-object v20, v0, v12

    const-string v2, "/system/framework/mms-common.jar"

    aput-object v2, v0, v15

    aput-object v3, v0, v17

    aput-object v1, v0, v19

    aput-object v18, v0, v21

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_6
    const/16 v5, 0x12

    .line 299
    const-string v22, "/system/framework/voip-common.jar"

    if-gt v0, v5, :cond_7

    .line 300
    new-array v0, v13, [Ljava/lang/String;

    aput-object v2, v0, v11

    aput-object v14, v0, v10

    aput-object v16, v0, v8

    aput-object v9, v0, v6

    aput-object v7, v0, p0

    aput-object v20, v0, v12

    aput-object v22, v0, v15

    const-string v2, "/system/framework/mms-common.jar"

    aput-object v2, v0, v17

    aput-object v3, v0, v19

    aput-object v1, v0, v21

    aput-object v18, v0, v4

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_7
    const/16 v5, 0x13

    if-gt v0, v5, :cond_8

    const/16 v0, 0xe

    .line 313
    new-array v0, v0, [Ljava/lang/String;

    aput-object v2, v0, v11

    const-string v2, "/system/framework/conscrypt.jar"

    aput-object v2, v0, v10

    aput-object v14, v0, v8

    aput-object v16, v0, v6

    aput-object v9, v0, p0

    aput-object v7, v0, v12

    const-string v2, "/system/framework/framework2.jar"

    aput-object v2, v0, v15

    aput-object v20, v0, v17

    aput-object v22, v0, v19

    const-string v2, "/system/framework/mms-common.jar"

    aput-object v2, v0, v21

    aput-object v3, v0, v4

    aput-object v1, v0, v13

    const/16 v1, 0xc

    aput-object v18, v0, v1

    const/16 v1, 0xd

    const-string v2, "/system/framework/webviewchromium.jar"

    aput-object v2, v0, v1

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_8
    const/16 v1, 0x16

    if-gt v0, v1, :cond_9

    const/16 v0, 0xd

    .line 329
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "/system/framework/core-libart.jar"

    aput-object v1, v0, v11

    const-string v1, "/system/framework/conscrypt.jar"

    aput-object v1, v0, v10

    const-string v1, "/system/framework/okhttp.jar"

    aput-object v1, v0, v8

    aput-object v14, v0, v6

    aput-object v16, v0, p0

    aput-object v9, v0, v12

    aput-object v7, v0, v15

    aput-object v20, v0, v17

    aput-object v22, v0, v19

    const-string v1, "/system/framework/ims-common.jar"

    aput-object v1, v0, v21

    const-string v1, "/system/framework/mms-common.jar"

    aput-object v1, v0, v4

    aput-object v3, v0, v13

    const/16 v1, 0xc

    aput-object v18, v0, v1

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_9
    const/16 v1, 0x17

    if-gt v0, v1, :cond_a

    const/16 v0, 0xc

    .line 344
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "/system/framework/core-libart.jar"

    aput-object v1, v0, v11

    const-string v1, "/system/framework/conscrypt.jar"

    aput-object v1, v0, v10

    const-string v1, "/system/framework/okhttp.jar"

    aput-object v1, v0, v8

    aput-object v14, v0, v6

    aput-object v16, v0, p0

    aput-object v9, v0, v12

    aput-object v7, v0, v15

    aput-object v20, v0, v17

    aput-object v22, v0, v19

    const-string v1, "/system/framework/ims-common.jar"

    aput-object v1, v0, v21

    aput-object v18, v0, v4

    const-string v1, "/system/framework/org.apache.http.legacy.boot.jar"

    aput-object v1, v0, v13

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :cond_a
    const/16 v0, 0xd

    .line 358
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "/system/framework/core-oj.jar"

    aput-object v1, v0, v11

    const-string v1, "/system/framework/core-libart.jar"

    aput-object v1, v0, v10

    const-string v1, "/system/framework/conscrypt.jar"

    aput-object v1, v0, v8

    const-string v1, "/system/framework/okhttp.jar"

    aput-object v1, v0, v6

    aput-object v14, v0, p0

    aput-object v16, v0, v12

    aput-object v9, v0, v15

    aput-object v7, v0, v17

    aput-object v20, v0, v19

    aput-object v22, v0, v21

    const-string v1, "/system/framework/ims-common.jar"

    aput-object v1, v0, v4

    aput-object v18, v0, v13

    const/16 v1, 0xc

    const-string v2, "/system/framework/org.apache.http.legacy.boot.jar"

    aput-object v2, v0, v1

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method private loadLocalClassPathEntry(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/dexlib2/analysis/PathEntryLoader$NoDexException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 163
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 165
    :try_start_0
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPathResolver;->pathEntryLoader:Lorg/jf/dexlib2/analysis/PathEntryLoader;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lorg/jf/dexlib2/analysis/PathEntryLoader;->loadEntry(Ljava/io/File;Z)V
    :try_end_0
    .catch Lorg/jf/dexlib2/DexFileFactory$UnsupportedFileTypeException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception p0

    .line 168
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;

    const-string v1, "Couldn\'t load classpath entry %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {v0, p0, v1, p1}, Lorg/jf/dexlib2/analysis/ClassPathResolver$ResolveException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private loadLocalOrDeviceBootClassPathEntry(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jf/dexlib2/analysis/PathEntryLoader$NoDexException;,
            Lorg/jf/dexlib2/analysis/ClassPathResolver$NotFoundException;
        }
    .end annotation

    .line 177
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->loadLocalClassPathEntry(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 183
    :cond_0
    invoke-static {p1}, Lorg/jf/dexlib2/analysis/ClassPathResolver;->splitDevicePath(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 184
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/ClassPathResolver;->classPathDirs:Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 185
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    .line 190
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_1

    .line 191
    sget-char v4, Ljava/io/File;->separatorChar:C

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface {v0, v2, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/jf/util/StringUtils;->join(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    .line 192
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 193
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 194
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPathResolver;->pathEntryLoader:Lorg/jf/dexlib2/analysis/PathEntryLoader;

    const/4 p1, 0x1

    invoke-virtual {p0, v5, p1}, Lorg/jf/dexlib2/analysis/PathEntryLoader;->loadEntry(Ljava/io/File;Z)V

    return-void

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 200
    :cond_3
    new-instance p0, Lorg/jf/dexlib2/analysis/ClassPathResolver$NotFoundException;

    const-string v0, "Could not find classpath entry %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/jf/dexlib2/analysis/ClassPathResolver$NotFoundException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private static replaceElementsSuffix(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 385
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 386
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 387
    invoke-virtual {v2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 388
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v2, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private static splitDevicePath(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 205
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getResolvedClassProviders()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/analysis/ClassProvider;",
            ">;"
        }
    .end annotation

    .line 158
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassPathResolver;->pathEntryLoader:Lorg/jf/dexlib2/analysis/PathEntryLoader;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/PathEntryLoader;->getResolvedClassProviders()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
