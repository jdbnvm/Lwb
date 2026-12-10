.class public Lcom/reandroid/apkeditor/protect/FileNameConfuser;
.super Lcom/reandroid/apkeditor/protect/Confuser;
.source "FileNameConfuser.java"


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
    const-string v0, "FileNameConfuser: "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/Confuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;Ljava/lang/String;)V

    .line 30
    new-instance v0, Lcom/reandroid/apkeditor/utils/CyclicIterator;

    .line 31
    invoke-virtual {p1}, Lcom/reandroid/apkeditor/protect/Protector;->getOptions()Lcom/reandroid/apkeditor/protect/ProtectorOptions;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/apkeditor/protect/ProtectorOptions;->loadFileNameDictionary()[Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/reandroid/apkeditor/utils/CyclicIterator;-><init>([Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->namesIterator:Lcom/reandroid/apkeditor/utils/CyclicIterator;

    return-void
.end method

.method private generateNewPath(Lcom/reandroid/apk/ResFile;)Ljava/lang/String;
    .locals 1

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->isKeepType(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 58
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->generateNewPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private generateNewPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->namesIterator:Lcom/reandroid/apkeditor/utils/CyclicIterator;

    .line 63
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->resetCycleCount()V

    .line 64
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->getCycleCount()I

    move-result v1

    if-nez v1, :cond_1

    .line 65
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/utils/CyclicIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->replaceSimpleName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->containsFilePath(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static replaceSimpleName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/16 v0, 0x2f

    .line 74
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 79
    const-string v0, ""

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    .line 82
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 83
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    move-object v0, v1

    :goto_0
    const/16 v1, 0x2e

    .line 85
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    .line 88
    const-string p0, "."

    goto :goto_1

    .line 90
    :cond_1
    const-string v2, ".9.png"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object p0, v2

    goto :goto_1

    .line 93
    :cond_2
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 96
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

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

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->logMessage(Ljava/lang/String;)V

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getUncompressedFiles()Lcom/reandroid/apk/UncompressedFiles;

    move-result-object v0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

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
    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->generateNewPath(Lcom/reandroid/apk/ResFile;)Ljava/lang/String;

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
    invoke-virtual {p0, v5, v4}, Lcom/reandroid/apkeditor/protect/FileNameConfuser;->onPathChanged(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-void
.end method
