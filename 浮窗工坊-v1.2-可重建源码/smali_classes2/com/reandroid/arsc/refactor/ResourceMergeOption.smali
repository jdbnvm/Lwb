.class public Lcom/reandroid/arsc/refactor/ResourceMergeOption;
.super Ljava/lang/Object;
.source "ResourceMergeOption.java"


# instance fields
.field private keepConfigs:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation
.end field

.field private keepEntries:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation
.end field

.field private keepResourceNameFilter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;"
        }
    .end annotation
.end field

.field private final keepResourceNameList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepResourceNameList:Ljava/util/Set;

    return-void
.end method

.method private getKeepEntriesInternal()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepEntries:Ljava/util/function/Predicate;

    if-nez v0, :cond_0

    .line 88
    new-instance v0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda1;-><init>()V

    .line 89
    iput-object v0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepEntries:Ljava/util/function/Predicate;

    .line 91
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepStyleEntries()Ljava/util/function/Predicate;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CollectionUtil;->orFilter(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p0

    return-object p0
.end method

.method private getKeepResourceNameFilter()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;"
        }
    .end annotation

    .line 110
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepResourceNameFilter:Ljava/util/function/Predicate;

    return-object p0
.end method

.method private getKeepResourceNameListFilter()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;"
        }
    .end annotation

    .line 113
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepResourceNameList:Ljava/util/Set;

    .line 114
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 115
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda3;-><init>(Ljava/util/Set;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getKeepStyleEntries()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda4;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$getKeepEntries$1(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 0

    .line 73
    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 76
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->toResourceName()Lcom/reandroid/arsc/model/ResourceName;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 78
    invoke-interface {p1, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getKeepEntriesInternal$2(Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$getKeepEntryConfigs$0(Ljava/util/function/Predicate;Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getKeepStyleEntries$3(Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/item/TypeString;->isTypeStyle(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private mergeRawFile(Lcom/reandroid/arsc/ApkFile;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)V
    .locals 1

    .line 204
    invoke-interface {p1, p3}, Lcom/reandroid/arsc/ApkFile;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    .line 205
    new-instance p1, Lcom/reandroid/common/BytesOutputStream;

    invoke-direct {p1}, Lcom/reandroid/common/BytesOutputStream;-><init>()V

    .line 207
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/reandroid/common/BytesOutputStream;->write(Ljava/io/InputStream;)V

    .line 208
    invoke-virtual {p1}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 212
    new-instance p3, Lcom/reandroid/archive/ByteInputSource;

    invoke-virtual {p1}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p1

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, p1, v0}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result p1

    invoke-virtual {p3, p1}, Lcom/reandroid/archive/ByteInputSource;->setSort(I)V

    .line 215
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result p0

    invoke-virtual {p3, p0}, Lcom/reandroid/archive/ByteInputSource;->setMethod(I)V

    .line 216
    invoke-interface {p2, p3}, Lcom/reandroid/arsc/ApkFile;->add(Lcom/reandroid/archive/InputSource;)V

    return-void

    :catch_0
    move-exception p0

    .line 210
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private mergeResXmlDocument(Lcom/reandroid/arsc/ApkFile;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)Z
    .locals 3

    .line 179
    const-string v0, ".xml"

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 182
    :cond_0
    invoke-interface {p1, p3}, Lcom/reandroid/arsc/ApkFile;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isResXmlBlock(Lcom/reandroid/archive/InputSource;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 187
    :cond_1
    :try_start_0
    invoke-interface {p1, p3}, Lcom/reandroid/arsc/ApkFile;->loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 192
    invoke-interface {p2}, Lcom/reandroid/arsc/ApkFile;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne(I)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-nez v1, :cond_2

    .line 194
    invoke-interface {p2}, Lcom/reandroid/arsc/ApkFile;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    .line 196
    :cond_2
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 197
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    .line 198
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->refreshFull()V

    .line 199
    new-instance p0, Lcom/reandroid/archive/ByteInputSource;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getBytes()[B

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcom/reandroid/archive/ByteInputSource;-><init>([BLjava/lang/String;)V

    .line 200
    invoke-interface {p2, p0}, Lcom/reandroid/arsc/ApkFile;->add(Lcom/reandroid/archive/InputSource;)V

    const/4 p0, 0x1

    return p0

    :catch_0
    return v1
.end method


# virtual methods
.method public addKeepResourceName(Lcom/reandroid/arsc/model/ResourceName;)V
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepResourceNameList:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearKeepResourceNameList()V
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepResourceNameList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public getKeepConfigs()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepConfigs:Ljava/util/function/Predicate;

    if-nez p0, :cond_0

    .line 60
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getKeepEntries()Ljava/util/function/Predicate;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepEntriesInternal()Ljava/util/function/Predicate;

    move-result-object v0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepResourceName()Ljava/util/function/Predicate;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 72
    new-instance v1, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V

    return-object v1

    :cond_0
    return-object v0
.end method

.method public getKeepEntryConfigs()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepConfigs()Ljava/util/function/Predicate;

    move-result-object p0

    .line 55
    new-instance v0, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public getKeepResourceName()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;"
        }
    .end annotation

    .line 103
    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepResourceNameFilter()Ljava/util/function/Predicate;

    move-result-object v0

    .line 104
    invoke-direct {p0}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->getKeepResourceNameListFilter()Ljava/util/function/Predicate;

    move-result-object p0

    .line 103
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CollectionUtil;->orFilter(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p0

    return-object p0
.end method

.method public mergeFileWithName(Lcom/reandroid/arsc/ApkFile;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)V
    .locals 1

    .line 171
    invoke-interface {p1, p3}, Lcom/reandroid/arsc/ApkFile;->containsFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2, p3}, Lcom/reandroid/arsc/ApkFile;->containsFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 174
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->mergeResXmlDocument(Lcom/reandroid/arsc/ApkFile;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 175
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->mergeRawFile(Lcom/reandroid/arsc/ApkFile;Lcom/reandroid/arsc/ApkFile;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public readKeepResourceNameList(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    new-instance v0, Lcom/reandroid/utils/io/StringLineStream;

    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->inputStream(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/reandroid/utils/io/StringLineStream;-><init>(Ljava/io/InputStream;)V

    .line 127
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/utils/io/StringLineStream;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 128
    invoke-virtual {v0}, Lcom/reandroid/utils/io/StringLineStream;->next()Ljava/lang/String;

    move-result-object p1

    .line 129
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 130
    invoke-static {p1}, Lcom/reandroid/arsc/model/ResourceName;->parse(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceName;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->addKeepResourceName(Lcom/reandroid/arsc/model/ResourceName;)V

    goto :goto_0

    .line 132
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/utils/io/StringLineStream;->getError()Ljava/io/IOException;

    move-result-object p0

    if-nez p0, :cond_1

    .line 136
    invoke-virtual {v0}, Lcom/reandroid/utils/io/StringLineStream;->close()V

    return-void

    .line 134
    :cond_1
    throw p0
.end method

.method public resolveUndeclared(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 4

    .line 140
    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getLast()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    if-nez v0, :cond_1

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->previous()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 153
    :cond_1
    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object p0

    if-nez v0, :cond_2

    move-object v0, p0

    :cond_2
    const/4 p2, 0x0

    move v2, p2

    move-object v1, v0

    .line 159
    :goto_1
    invoke-virtual {p1, p0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 163
    :cond_3
    invoke-static {}, Lcom/reandroid/arsc/value/ResConfig;->getDefault()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v0

    invoke-virtual {p1, v0, p0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getOrCreate(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    .line 164
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v0

    .line 166
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {v0, v1, p2}, Lcom/reandroid/arsc/value/ResValue;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public setKeepConfigs(Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ">;)V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepConfigs:Ljava/util/function/Predicate;

    return-void
.end method

.method public setKeepEntries(Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;)V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepEntries:Ljava/util/function/Predicate;

    return-void
.end method

.method public setKeepResourceNameFilter(Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/model/ResourceName;",
            ">;)V"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceMergeOption;->keepResourceNameFilter:Ljava/util/function/Predicate;

    return-void
.end method
