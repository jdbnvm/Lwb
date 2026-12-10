.class public Lcom/reandroid/apkeditor/protect/DexConfuser;
.super Lcom/reandroid/apkeditor/protect/Confuser;
.source "DexConfuser.java"


# instance fields
.field private final mTaskList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/apkeditor/protect/DexConfuseTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/protect/Protector;)V
    .locals 3

    const/4 v0, 0x2

    .line 41
    new-array v0, v0, [Lcom/reandroid/apkeditor/protect/DexConfuseTask;

    new-instance v1, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;

    invoke-direct {v1}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;-><init>()V

    .line 42
    invoke-virtual {v1, p1}, Lcom/reandroid/apkeditor/protect/DexArrayPayloadConfuser;->setLogger(Lcom/reandroid/apk/APKLogger;)Lcom/reandroid/apkeditor/protect/DexConfuseTask;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/reandroid/apkeditor/protect/DexStringFogger;

    invoke-direct {v1}, Lcom/reandroid/apkeditor/protect/DexStringFogger;-><init>()V

    .line 43
    invoke-virtual {v1, p1}, Lcom/reandroid/apkeditor/protect/DexStringFogger;->setLogger(Lcom/reandroid/apk/APKLogger;)Lcom/reandroid/apkeditor/protect/DexConfuseTask;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 41
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/DexConfuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;[Lcom/reandroid/apkeditor/protect/DexConfuseTask;)V

    return-void
.end method

.method public varargs constructor <init>(Lcom/reandroid/apkeditor/protect/Protector;[Lcom/reandroid/apkeditor/protect/DexConfuseTask;)V
    .locals 1

    .line 37
    const-string v0, "DexConfuser: "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/Confuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;Ljava/lang/String;)V

    .line 38
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/reandroid/apkeditor/protect/DexConfuser;->mTaskList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private confuse(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/InputSource;
    .locals 3

    .line 72
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->logMessage(Ljava/lang/String;)V

    .line 73
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/protect/DexConfuser;->load(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/dex/model/DexFile;

    move-result-object v0

    .line 75
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->confuse(Lcom/reandroid/dex/model/DexFile;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 76
    new-instance v1, Lcom/reandroid/archive/ByteInputSource;

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->save(Lcom/reandroid/dex/model/DexFile;)[B

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    .line 77
    invoke-virtual {v1, p1}, Lcom/reandroid/archive/InputSource;->copyAttributes(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 79
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFile;->close()V

    return-object v1
.end method

.method private confuse(Lcom/reandroid/dex/model/DexFile;)Z
    .locals 4

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getTasks()Ljava/util/List;

    move-result-object p0

    .line 91
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getDexClasses()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 92
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 93
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    .line 94
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/apkeditor/protect/DexConfuseTask;

    .line 95
    invoke-virtual {v3, v1}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->apply(Lcom/reandroid/dex/model/DexClass;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private getLevel()I
    .locals 0

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getProtector()Lcom/reandroid/apkeditor/protect/Protector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/Protector;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object p0

    iget p0, p0, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->dexLevel:I

    return p0
.end method

.method static synthetic lambda$getTasks$0(ILcom/reandroid/apkeditor/protect/DexConfuseTask;)Z
    .locals 0

    .line 127
    invoke-virtual {p1, p0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->isEnabled(I)Z

    move-result p0

    return p0
.end method

.method private load(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/dex/model/DexFile;
    .locals 0

    .line 104
    :try_start_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    .line 105
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 108
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private save(Lcom/reandroid/dex/model/DexFile;)[B
    .locals 0

    .line 83
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->refresh()V

    .line 84
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->shrink()I

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->refreshFull()V

    .line 86
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getBytes()[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public confuse()V
    .locals 4

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 50
    const-string v0, "Skip"

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->logMessage(Ljava/lang/String;)V

    return-void

    .line 53
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object v1

    .line 55
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 56
    const-string v0, "Dex files not found"

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->logMessage(Ljava/lang/String;)V

    return-void

    .line 59
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Confusing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " dex files ..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/protect/DexConfuser;->logMessage(Ljava/lang/String;)V

    .line 60
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apk/DexFileInputSource;

    .line 61
    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/protect/DexConfuser;->confuse(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/InputSource;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 63
    invoke-virtual {v0, v2}, Lcom/reandroid/apk/ApkModule;->add(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    .line 66
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getTasks()Ljava/util/List;

    move-result-object p0

    .line 67
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/protect/DexConfuseTask;

    .line 68
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/protect/DexConfuseTask;->logSummary()V

    goto :goto_1

    :cond_4
    return-void
.end method

.method public getAllTasks()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/apkeditor/protect/DexConfuseTask;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object p0, p0, Lcom/reandroid/apkeditor/protect/DexConfuser;->mTaskList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTasks()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/apkeditor/protect/DexConfuseTask;",
            ">;"
        }
    .end annotation

    .line 125
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getLevel()I

    move-result v0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getAllTasks()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/apkeditor/protect/DexConfuser$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/reandroid/apkeditor/protect/DexConfuser$$ExternalSyntheticLambda0;-><init>(I)V

    .line 126
    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public isEnabled()Z
    .locals 1

    .line 119
    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getLevel()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 122
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DexConfuser;->getTasks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
