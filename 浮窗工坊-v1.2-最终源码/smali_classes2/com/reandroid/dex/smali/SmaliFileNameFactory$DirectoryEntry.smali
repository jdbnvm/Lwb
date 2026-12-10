.class Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;
.super Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;
.source "SmaliFileNameFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/SmaliFileNameFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DirectoryEntry"
.end annotation


# instance fields
.field private final children:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field private file:Ljava/io/File;

.field private final lastSuffixMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final physicalToEntry:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Ljava/io/File;)V
    .locals 6

    .line 356
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    .line 357
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliFileNameFactory$1;)V

    const/4 p0, 0x0

    .line 350
    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    .line 352
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->children:Ljava/util/Map;

    .line 353
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    .line 354
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    .line 358
    iput-object p3, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    .line 359
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->physicalName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;)V
    .locals 6

    .line 362
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    .line 363
    iget-object v2, p2, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliFileNameFactory$1;)V

    const/4 p0, 0x0

    .line 350
    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    .line 352
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->children:Ljava/util/Map;

    .line 353
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    .line 354
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$100(Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;)Ljava/io/File;
    .locals 0

    .line 349
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized addChild(Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;)Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    .line 367
    :try_start_0
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object v0

    .line 368
    iget-object v1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->children:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_0

    .line 370
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 371
    iget-object v2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->children:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    :cond_0
    instance-of v2, p1, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    if-eqz v2, :cond_2

    .line 374
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;

    .line 375
    iget-object v4, v3, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->logicalName:Ljava/lang/String;

    iget-object v5, p1, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->logicalName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    .line 376
    monitor-exit p0

    return-object v3

    .line 381
    :cond_2
    :try_start_1
    iget-object v2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_3

    const/4 v2, -0x1

    .line 383
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 386
    :cond_3
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 390
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->getPhysicalNameWithSuffix(I)Ljava/lang/String;

    move-result-object v3

    .line 391
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 392
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 394
    iget-object v4, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 395
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->setSuffix(I)V

    .line 396
    iget-object v3, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 401
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 402
    monitor-exit p0

    return-object p1

    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method protected createIfNeeded()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v0

    .line 416
    iget-object v1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 417
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    iget-object v2, v2, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    .line 418
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method public getPhysicalNameWithSuffix(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-lez p1, :cond_0

    .line 408
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 410
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected isCaseSensitive()Z
    .locals 3

    .line 423
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->file:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 427
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 428
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_0

    .line 429
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t delete  \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 430
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' to make it into a directory"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 434
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_1

    .line 435
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Couldn\'t create directory "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 437
    :cond_1
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->isCaseSensitive(Ljava/io/File;)Z

    move-result p0

    return p0

    .line 424
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Must call setSuffix() first"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
