.class public Lcom/reandroid/dex/model/DexFileSourceSet;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/model/DexSource<",
        "Lcom/reandroid/dex/model/DexFile;",
        ">;>;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field private readFilter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final sourceList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;>;"
        }
    .end annotation
.end field

.field private zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private isEmpty(Lcom/reandroid/dex/model/DexSource;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexFile;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$addAll$0(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private load(Lcom/reandroid/dex/model/DexSource;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexFile;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->openStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getReadFilter()Ljava/util/function/Predicate;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/model/DexSource;->set(Ljava/lang/Object;)V

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    return-void
.end method

.method private save(Lcom/reandroid/dex/model/DexSource;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->isEmpty(Lcom/reandroid/dex/model/DexSource;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->delete(Lcom/reandroid/dex/model/DexSource;)V

    return-void

    :cond_0
    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getBytes()[B

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/model/DexSource;->write([B)V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/model/DexSource;)Lcom/reandroid/dex/model/DexSource;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;)",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getElement(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexSource;

    if-eqz v0, :cond_1

    if-ne v0, p1, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->load(Lcom/reandroid/dex/model/DexSource;)V

    return-object v0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Duplicate dex source: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->load(Lcom/reandroid/dex/model/DexSource;)V

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;)V

    return-object p1
.end method

.method public add(Ljava/io/File;)Lcom/reandroid/dex/model/DexSource;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/dex/model/DexSource;->create(Ljava/io/File;)Lcom/reandroid/dex/model/DexSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->add(Lcom/reandroid/dex/model/DexSource;)Lcom/reandroid/dex/model/DexSource;

    move-result-object p0

    return-object p0
.end method

.method public add(Lcom/reandroid/archive/ZipEntryMap;Lcom/reandroid/archive/InputSource;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1, p2}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->add(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    return-void
.end method

.method public add(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/reandroid/dex/model/DexSource;->create(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)Lcom/reandroid/dex/model/DexSource;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexFileSourceSet;->add(Lcom/reandroid/dex/model/DexSource;)Lcom/reandroid/dex/model/DexSource;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p2

    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->setZipEntryMap(Lcom/reandroid/archive/ZipEntryMap;)V

    :cond_0
    return-void
.end method

.method public add(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;Lcom/reandroid/dex/model/DexFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2, p3}, Lcom/reandroid/dex/model/DexSource;->create(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/dex/model/DexSource;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexFileSourceSet;->add(Lcom/reandroid/dex/model/DexSource;)Lcom/reandroid/dex/model/DexSource;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p2

    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->setZipEntryMap(Lcom/reandroid/archive/ZipEntryMap;)V

    :cond_0
    return-void
.end method

.method public addAll(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->addAll(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    return-void
.end method

.method public addAll(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, ""

    :cond_1
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "classes"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->addAll(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public addAll(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/ZipEntryMap;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->add(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addAll(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/ZipEntryMap;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1, p2}, Lcom/reandroid/archive/ZipEntryMap;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexFileSourceSet;->addAll(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/Iterator;)V

    return-void
.end method

.method public addAll(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_0

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/model/DexFileSourceSet;->add(Ljava/io/File;)Lcom/reandroid/dex/model/DexSource;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No such directory: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexSource;

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexSource;->close()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    return-void
.end method

.method public createNext()Lcom/reandroid/dex/model/DexSource;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getLast()Lcom/reandroid/dex/model/DexSource;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "classes.dex"

    invoke-static {}, Lcom/reandroid/dex/model/DexFile;->createDefault()Lcom/reandroid/dex/model/DexFile;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/model/DexSource;->create(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/dex/model/DexSource;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "Null ZipEntryMap"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-interface {v0}, Lcom/reandroid/dex/model/DexSource;->createNext()Lcom/reandroid/dex/model/DexSource;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public delete(Lcom/reandroid/dex/model/DexSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->remove(Lcom/reandroid/dex/model/DexSource;)V

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->delete()Z

    return-void
.end method

.method public getClonedDexFiles()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexFile(I)Lcom/reandroid/dex/model/DexFile;
    .locals 1

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->getSource(I)Lcom/reandroid/dex/model/DexSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexFile;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDexFiles()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getFirst()Lcom/reandroid/dex/model/DexSource;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexSource;

    return-object p0
.end method

.method public getLast()Lcom/reandroid/dex/model/DexSource;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;)V

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getLast()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexSource;

    return-object p0
.end method

.method public getReadFilter()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->readFilter:Ljava/util/function/Predicate;

    return-object p0
.end method

.method public getSource(I)Lcom/reandroid/dex/model/DexSource;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexSource;

    return-object p0
.end method

.method public getSource(Lcom/reandroid/dex/model/DexFile;)Lcom/reandroid/dex/model/DexSource;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexFile;",
            ")",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexSource;

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/model/DexFileSourceSet;)V
    .locals 2

    if-eq p1, p0, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexSource;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/model/DexFileSourceSet;->isEmpty(Lcom/reandroid/dex/model/DexSource;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->createNext()Lcom/reandroid/dex/model/DexSource;

    move-result-object v1

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/reandroid/dex/model/DexSource;->set(Ljava/lang/Object;)V

    :try_start_0
    invoke-direct {p0, v1}, Lcom/reandroid/dex/model/DexFileSourceSet;->save(Lcom/reandroid/dex/model/DexSource;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_1
    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cyclic merge"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public remove(Lcom/reandroid/dex/model/DexSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/model/DexSource;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public removeEmpty()V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexSource;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/model/DexFileSourceSet;->isEmpty(Lcom/reandroid/dex/model/DexSource;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexFileSourceSet;->remove(Lcom/reandroid/dex/model/DexSource;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public saveAll()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexSource;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/model/DexFileSourceSet;->save(Lcom/reandroid/dex/model/DexSource;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public saveAll(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexSource;

    new-instance v2, Ljava/io/File;

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexSource;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/reandroid/dex/model/DexSource;->create(Ljava/io/File;)Lcom/reandroid/dex/model/DexSource;

    move-result-object v2

    invoke-interface {v1}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/reandroid/dex/model/DexSource;->set(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/reandroid/dex/model/DexFileSourceSet;->isEmpty(Lcom/reandroid/dex/model/DexSource;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Lcom/reandroid/dex/model/DexSource;->delete()Z

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Lcom/reandroid/dex/model/DexSource;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexFile;->getBytes()[B

    move-result-object v1

    invoke-interface {v2, v1}, Lcom/reandroid/dex/model/DexSource;->write([B)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setReadFilter(Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->readFilter:Ljava/util/function/Predicate;

    return-void
.end method

.method public setZipEntryMap(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->zipEntryMap:Lcom/reandroid/archive/ZipEntryMap;

    return-void
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet;->sourceList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
