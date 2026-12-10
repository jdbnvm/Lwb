.class public Lcom/reandroid/dex/model/DexFile;
.super Ljava/lang/Object;
.source "DexFile.java"

# interfaces
.implements Ljava/io/Closeable;
.implements Lcom/reandroid/dex/model/DexClassRepository;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;",
        "Lcom/reandroid/dex/model/DexClassRepository;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/model/DexLayout;",
        ">;"
    }
.end annotation


# instance fields
.field private closed:Z

.field private final containerBlock:Lcom/reandroid/dex/sections/DexContainerBlock;

.field private dexDirectory:Lcom/reandroid/dex/model/DexDirectory;

.field private final layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/DexContainerBlock;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/reandroid/dex/model/DexFile;->containerBlock:Lcom/reandroid/dex/sections/DexContainerBlock;

    .line 45
    new-instance v0, Lcom/reandroid/dex/model/DexFileLayoutController;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexFileLayoutController;-><init>(Lcom/reandroid/dex/model/DexFile;)V

    iput-object v0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    .line 46
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->setLayoutBlockChangedListener(Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;)V

    return-void
.end method

.method public static createDefault()Lcom/reandroid/dex/model/DexFile;
    .locals 2

    .line 448
    new-instance v0, Lcom/reandroid/dex/model/DexFile;

    invoke-static {}, Lcom/reandroid/dex/sections/DexContainerBlock;->createDefault()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexFile;-><init>(Lcom/reandroid/dex/sections/DexContainerBlock;)V

    return-object v0
.end method

.method public static createNew()Lcom/reandroid/dex/model/DexFile;
    .locals 2

    .line 451
    new-instance v0, Lcom/reandroid/dex/model/DexFile;

    new-instance v1, Lcom/reandroid/dex/sections/DexContainerBlock;

    invoke-direct {v1}, Lcom/reandroid/dex/sections/DexContainerBlock;-><init>()V

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexFile;-><init>(Lcom/reandroid/dex/sections/DexContainerBlock;)V

    return-object v0
.end method

.method public static getDexFileNumber(Ljava/lang/String;)I
    .locals 4

    const/16 v0, 0x2f

    .line 455
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/16 v0, 0x5c

    .line 457
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    :cond_0
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 460
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 462
    :cond_1
    const-string v0, "classes.dex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x0

    return p0

    .line 467
    :cond_2
    const-string v0, "classes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_3

    const-string v1, ".dex"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 470
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v3, v1

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 472
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_3
    return v2
.end method

.method public static getDexName(I)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 480
    const-string p0, "classes.dex"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const/4 p0, 0x2

    .line 485
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "classes"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isLayoutDirectory(Ljava/io/File;)Z
    .locals 2

    .line 354
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 357
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 358
    sget-object p1, Lcom/reandroid/dex/model/DexLayout;->DIRECTORY_PREFIX:Ljava/lang/String;

    .line 359
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 362
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 364
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_2
    return v0
.end method

.method private listSmaliLayouts(Ljava/io/File;)Ljava/util/List;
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

    .line 329
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 333
    :cond_0
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 334
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, p1, v3

    .line 335
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 336
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/reandroid/dex/model/DexFileInfo;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    return-object v0

    .line 341
    :cond_1
    invoke-direct {p0, v4}, Lcom/reandroid/dex/model/DexFile;->isLayoutDirectory(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 342
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0

    .line 347
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    return-object v0

    .line 350
    :cond_5
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getToStringComparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v1
.end method

.method public static read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/model/DexFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 502
    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexFile;->read(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public static read(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Lcom/reandroid/dex/model/DexFile;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 518
    new-instance v0, Lcom/reandroid/dex/model/DexFile;

    new-instance v1, Lcom/reandroid/dex/sections/DexContainerBlock;

    invoke-direct {v1}, Lcom/reandroid/dex/sections/DexContainerBlock;-><init>()V

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexFile;-><init>(Lcom/reandroid/dex/sections/DexContainerBlock;)V

    .line 519
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/model/DexFile;->readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public static read(Ljava/io/File;)Lcom/reandroid/dex/model/DexFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 494
    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/File;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object v0

    .line 495
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    return-object v0
.end method

.method public static read(Ljava/io/File;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Lcom/reandroid/dex/model/DexFile;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 510
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    invoke-static {v0, p1}, Lcom/reandroid/dex/model/DexFile;->read(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p1

    .line 511
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    return-object p1
.end method

.method public static read(Ljava/io/InputStream;)Lcom/reandroid/dex/model/DexFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 499
    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public static read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Lcom/reandroid/dex/model/DexFile;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 515
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, p1}, Lcom/reandroid/dex/model/DexFile;->read(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public static read([B)Lcom/reandroid/dex/model/DexFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 491
    invoke-static {p0, v0}, Lcom/reandroid/dex/model/DexFile;->read([BLjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public static read([BLjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Lcom/reandroid/dex/model/DexFile;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 507
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    invoke-static {v0, p1}, Lcom/reandroid/dex/model/DexFile;->read(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method private requireNotClosed()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->isClosed()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 228
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public buildSmaliDirectoryName()Ljava/lang/String;
    .locals 4

    .line 378
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 379
    const-string v2, ".dex"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 380
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x4

    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 382
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v0

    .line 383
    const-string v2, "classes"

    if-nez v0, :cond_1

    return-object v2

    .line 387
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexFile;

    if-eq v3, p0, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    return-object v2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 397
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public clearDuplicateData()I
    .locals 2

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexLayout;

    .line 169
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexLayout;->clearDuplicateData()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public clearEmptySections()V
    .locals 0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clearEmptySections()V

    return-void
.end method

.method public clearUnused()I
    .locals 0

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clearUnused()I

    move-result p0

    return p0
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexLayout;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileLayoutController;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public close()V
    .locals 3

    const/4 v0, 0x1

    .line 236
    iput-boolean v0, p0, Lcom/reandroid/dex/model/DexFile;->closed:Z

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 239
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 241
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexLayout;->close()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 244
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clear()V

    return-void
.end method

.method public combineFrom(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->combineFrom(Lcom/reandroid/dex/sections/DexContainerBlock;)V

    return-void
.end method

.method public combineFrom(Lcom/reandroid/dex/model/DexLayout;)V
    .locals 0

    .line 215
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->combineFrom(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-void
.end method

.method public combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 224
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexContainerBlock;->combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexContainerBlock;)V

    return-void
.end method

.method public combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexLayout;)V
    .locals 0

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexContainerBlock;->combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-void
.end method

.method public getBytes()[B
    .locals 1

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    .line 248
    new-array p0, p0, [B

    return-object p0

    .line 250
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->containerBlock:Lcom/reandroid/dex/sections/DexContainerBlock;

    return-object p0
.end method

.method public getDexClassesCountForDebug()I
    .locals 4

    .line 420
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    .line 422
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexLayout;->getDexClassesCountForDebug()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->dexDirectory:Lcom/reandroid/dex/model/DexDirectory;

    return-object p0
.end method

.method public getDexInstructions()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 137
    new-instance v0, Lcom/reandroid/dex/model/DexFile$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexFile$1;-><init>(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexInstructionsCloned()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 145
    new-instance v0, Lcom/reandroid/dex/model/DexFile$2;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexFile$2;-><init>(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->buildSmaliDirectoryName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 375
    :cond_0
    invoke-static {v0}, Lcom/reandroid/utils/io/FileUtil;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFirst()Lcom/reandroid/dex/model/DexLayout;
    .locals 1

    .line 68
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexFileLayoutController;->get(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0
.end method

.method public getIndex()I
    .locals 1

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexDirectory;->indexOf(Lcom/reandroid/dex/model/DexFile;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getLayout(I)Lcom/reandroid/dex/model/DexLayout;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileLayoutController;->get(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateAt(I)Lcom/reandroid/dex/model/DexLayout;
    .locals 2

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/DexContainerBlock;->ensureSize(I)V

    .line 65
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateFirst()Lcom/reandroid/dex/model/DexLayout;
    .locals 1

    const/4 v0, 0x0

    .line 61
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexFile;->getOrCreateAt(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0
.end method

.method public getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 1

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSource()Lcom/reandroid/dex/model/DexSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/model/DexSource<",
            "Lcom/reandroid/dex/model/DexFile;",
            ">;"
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->getDexSourceSet()Lcom/reandroid/dex/model/DexFileSourceSet;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexFileSourceSet;->getSource(Lcom/reandroid/dex/model/DexFile;)Lcom/reandroid/dex/model/DexSource;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getVersion()I
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getVersion()I

    move-result p0

    return p0
.end method

.method public isClosed()Z
    .locals 0

    .line 232
    iget-boolean p0, p0, Lcom/reandroid/dex/model/DexFile;->closed:Z

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public isMultiLayout()Z
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isMultiLayout()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexLayout;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileLayoutController;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/id/ClassId;)Z
    .locals 2

    .line 193
    new-instance v0, Lcom/reandroid/dex/model/DexMergeOptions;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>(Z)V

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexFile;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/model/DexClass;)Z
    .locals 2

    .line 187
    new-instance v0, Lcom/reandroid/dex/model/DexMergeOptions;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>(Z)V

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexFile;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z
    .locals 0

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getOrCreateFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexLayout;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z
    .locals 0

    .line 190
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexFile;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexFile;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 202
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexFile;->getFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p2

    if-nez p2, :cond_1

    return v0

    .line 206
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getOrCreateFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexLayout;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexLayout;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexLayout;)Z
    .locals 1

    if-eqz p2, :cond_0

    .line 209
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getOrCreateFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexLayout;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexLayout;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public modules()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClassModule;",
            ">;"
        }
    .end annotation

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public parseSmaliDirectory(Lcom/reandroid/dex/smali/SmaliReaderSetting;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/model/DexFileInfo;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 271
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 272
    invoke-static {v0}, Lcom/reandroid/dex/model/DexFileInfo;->readJson(Ljava/io/File;)Lcom/reandroid/dex/model/DexFileInfo;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexFileInfo;->applyTo(Lcom/reandroid/dex/model/DexFile;)V

    .line 274
    :cond_0
    invoke-direct {p0, p2}, Lcom/reandroid/dex/model/DexFile;->listSmaliLayouts(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 276
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 278
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 279
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexFile;->getOrCreateAt(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v3

    .line 280
    invoke-virtual {v3, p1, v2}, Lcom/reandroid/dex/model/DexLayout;->parseSmaliDirectory(Lcom/reandroid/dex/smali/SmaliReaderSetting;Ljava/io/File;)V

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->shrink()I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void

    .line 284
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getOrCreateFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexLayout;->parseSmaliDirectory(Lcom/reandroid/dex/smali/SmaliReaderSetting;Ljava/io/File;)V

    return-void
.end method

.method public parseSmaliDirectory(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 267
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexFile;->parseSmaliDirectory(Lcom/reandroid/dex/smali/SmaliReaderSetting;Ljava/io/File;)V

    return-void
.end method

.method public printSectionInfo(Z)Ljava/lang/String;
    .locals 4

    .line 402
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 404
    const-string p0, "no layouts"

    return-object p0

    .line 406
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    if-eqz v2, :cond_1

    const/16 v3, 0xa

    .line 409
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 411
    :cond_1
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v3

    .line 412
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/model/DexLayout;->printSectionInfo(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 414
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexContainerBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->refresh()V

    .line 123
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileLayoutController;->refreshController()V

    return-void
.end method

.method public refreshFull()V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFileLayoutController;->refreshController()V

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->refreshFull()V

    .line 130
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFile;->layoutController:Lcom/reandroid/dex/model/DexFileLayoutController;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileLayoutController;->refreshController()V

    return-void
.end method

.method public setDexDirectory(Lcom/reandroid/dex/model/DexDirectory;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/reandroid/dex/model/DexFile;->dexDirectory:Lcom/reandroid/dex/model/DexDirectory;

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p1

    .line 112
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->setTag(Ljava/lang/Object;)V

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->setSimpleName(Ljava/lang/String;)V

    return-void
.end method

.method public setSimpleName(Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->setSimpleName(Ljava/lang/String;)V

    return-void
.end method

.method public setVersion(I)V
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->setVersion(I)V

    return-void
.end method

.method public shrink()I
    .locals 2

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->clearUnused()I

    move-result v0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexLayout;

    .line 181
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexLayout;->shrink()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public size()I
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 428
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 430
    const-string p0, "EMPTY DEX FILE"

    return-object p0

    .line 432
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    if-eqz v2, :cond_1

    const/16 v3, 0xa

    .line 435
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 437
    :cond_1
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 439
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->isMultiLayout()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 440
    const-string v0, "\ntotal classes = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getDexClassesCountForDebug()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 444
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p1

    .line 260
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFile;->write(Ljava/io/OutputStream;)V

    .line 261
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public write(Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->writeBytes(Ljava/io/OutputStream;)I

    return-void
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 289
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexFile;->requireNotClosed()V

    .line 290
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->buildSmaliDirectoryName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 291
    invoke-static {p0}, Lcom/reandroid/dex/model/DexFileInfo;->fromDex(Lcom/reandroid/dex/model/DexFile;)Lcom/reandroid/dex/model/DexFileInfo;

    move-result-object p2

    .line 292
    invoke-virtual {p2, v0}, Lcom/reandroid/dex/model/DexFileInfo;->saveToDirectory(Ljava/io/File;)V

    .line 293
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->isMultiLayout()Z

    move-result p2

    if-nez p2, :cond_0

    .line 294
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 296
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexLayout;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/io/File;)V

    return-void

    .line 299
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 301
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v2

    .line 302
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/reandroid/dex/model/DexLayout;->DIRECTORY_PREFIX:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 303
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 304
    invoke-virtual {v2, p1, v4}, Lcom/reandroid/dex/model/DexLayout;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexFile;->requireNotClosed()V

    .line 310
    invoke-static {p0}, Lcom/reandroid/dex/model/DexFileInfo;->fromDex(Lcom/reandroid/dex/model/DexFile;)Lcom/reandroid/dex/model/DexFileInfo;

    move-result-object v0

    .line 311
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/model/DexFileInfo;->saveToDirectory(Ljava/io/File;)V

    .line 312
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->isMultiLayout()Z

    move-result v0

    if-nez v0, :cond_0

    .line 313
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 315
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexLayout;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V

    return-void

    .line 318
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 320
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v2

    .line 321
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/reandroid/dex/model/DexLayout;->DIRECTORY_PREFIX:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 322
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 323
    invoke-virtual {v2, p1, v4}, Lcom/reandroid/dex/model/DexLayout;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
