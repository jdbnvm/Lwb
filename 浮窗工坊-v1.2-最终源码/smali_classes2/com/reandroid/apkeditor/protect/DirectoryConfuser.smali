.class public Lcom/reandroid/apkeditor/protect/DirectoryConfuser;
.super Lcom/reandroid/apkeditor/protect/Confuser;
.source "DirectoryConfuser.java"


# instance fields
.field private final namesIterator:Lcom/reandroid/apkeditor/utils/CyclicIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/apkeditor/utils/CyclicIterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/protect/Protector;)V
    .locals 1

    .line 29
    const-string v0, "DirectoryConfuser: "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/Confuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;Ljava/lang/String;)V

    .line 30
    new-instance v0, Lcom/reandroid/apkeditor/utils/CyclicIterator;

    .line 31
    invoke-virtual {p1}, Lcom/reandroid/apkeditor/protect/Protector;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->loadDirectoryNameDictionary()[Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/reandroid/apkeditor/utils/CyclicIterator;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->namesIterator:Lcom/reandroid/apkeditor/utils/CyclicIterator;

    return-void
.end method

.method private generateNewPath(Lcom/reandroid/apk/ResFile;)Ljava/lang/String;
    .locals 1

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->isKeepType(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 58
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->generateNewPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private generateNewPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 61
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->namesIterator:Lcom/reandroid/apkeditor/utils/CyclicIterator;

    .line 62
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->resetCycleCount()V

    .line 63
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->getCycleCount()I

    move-result v1

    if-nez v1, :cond_1

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->replaceDirectory(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 65
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->containsFilePath(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static replaceDirectory(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x2f

    .line 73
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v0, 0x1

    .line 78
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v1, v2, :cond_1

    move v0, v1

    .line 82
    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 83
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 86
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public confuse()V
    .locals 7

    .line 36
    const-string v0, "Confusing ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->logMessage(Ljava/lang/String;)V

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/apk/ResFile;

    .line 42
    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result v3

    .line 43
    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->generateNewPath(Lcom/reandroid/apk/ResFile;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 45
    invoke-virtual {v2}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v5

    .line 46
    sget v6, Lcom/reandroid/archive/Archive;->STORED:I

    if-ne v3, v6, :cond_1

    .line 47
    invoke-virtual {v0, v5, v4}, Lcom/reandroid/apk/UncompressedFiles;->replacePath(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    :cond_1
    invoke-virtual {v2, v4}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0, v5, v4}, Lcom/reandroid/apkeditor/protect/DirectoryConfuser;->onPathChanged(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-void
.end method
