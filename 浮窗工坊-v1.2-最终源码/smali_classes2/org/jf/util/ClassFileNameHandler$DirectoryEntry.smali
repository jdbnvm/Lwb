.class Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;
.super Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;
.source "ClassFileNameHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/util/ClassFileNameHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DirectoryEntry"
.end annotation


# instance fields
.field private caseSensitivity:I

.field private final children:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;",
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
            "Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/jf/util/ClassFileNameHandler;


# direct methods
.method public constructor <init>(Lorg/jf/util/ClassFileNameHandler;Ljava/io/File;)V
    .locals 2

    .line 310
    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->this$0:Lorg/jf/util/ClassFileNameHandler;

    .line 311
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0, v1}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;-><init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;Lorg/jf/util/ClassFileNameHandler$1;)V

    .line 300
    iput-object v1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    .line 301
    invoke-static {p1}, Lorg/jf/util/ClassFileNameHandler;->access$700(Lorg/jf/util/ClassFileNameHandler;)I

    move-result p1

    iput p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->caseSensitivity:I

    .line 306
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->children:Ljava/util/Map;

    .line 307
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    .line 308
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    .line 312
    iput-object p2, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    .line 313
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->physicalName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;)V
    .locals 1

    .line 316
    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->this$0:Lorg/jf/util/ClassFileNameHandler;

    const/4 v0, 0x0

    .line 317
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;-><init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;Lorg/jf/util/ClassFileNameHandler$1;)V

    .line 300
    iput-object v0, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    .line 301
    invoke-static {p1}, Lorg/jf/util/ClassFileNameHandler;->access$700(Lorg/jf/util/ClassFileNameHandler;)I

    move-result p1

    iput p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->caseSensitivity:I

    .line 306
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->children:Ljava/util/Map;

    .line 307
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    .line 308
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$100(Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;)Ljava/io/File;
    .locals 0

    .line 299
    iget-object p0, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized addChild(Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;)Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    .line 321
    :try_start_0
    invoke-virtual {p1, v0}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object v0

    .line 322
    iget-object v1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->children:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_0

    .line 324
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 325
    iget-object v2, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->children:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    :cond_0
    instance-of v2, p1, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    if-eqz v2, :cond_2

    .line 328
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;

    .line 329
    iget-object v4, v3, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->logicalName:Ljava/lang/String;

    iget-object v5, p1, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->logicalName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    .line 330
    monitor-exit p0

    return-object v3

    .line 335
    :cond_2
    :try_start_1
    iget-object v2, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_3

    const/4 v2, -0x1

    .line 337
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 340
    :cond_3
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 344
    invoke-virtual {p1, v2}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->getPhysicalNameWithSuffix(I)Ljava/lang/String;

    move-result-object v3

    .line 345
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 346
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 348
    iget-object v4, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 349
    invoke-virtual {p1, v2}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->setSuffix(I)V

    .line 350
    iget-object v3, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->lastSuffixMap:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    iget-object v0, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->physicalToEntry:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 356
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

    .line 368
    invoke-virtual {p0}, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v0

    .line 369
    iget-object v1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 370
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    iget-object v2, v2, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    .line 379
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method public getPhysicalNameWithSuffix(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-lez p1, :cond_0

    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->getNormalizedName(Z)Ljava/lang/String;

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

    .line 364
    :cond_0
    invoke-virtual {p0, v0}, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected isCaseSensitive()Z
    .locals 4

    .line 384
    invoke-virtual {p0}, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->file:Ljava/io/File;

    if-eqz v0, :cond_4

    .line 388
    iget v1, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->caseSensitivity:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_1

    const/4 p0, 0x1

    if-ne v1, p0, :cond_0

    return p0

    :cond_0
    return v3

    .line 393
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 394
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_2

    .line 395
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    .line 396
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Can\'t delete %s to make it into a directory"

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 400
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_3

    .line 401
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Couldn\'t create directory %s"

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 405
    :cond_3
    :try_start_0
    invoke-static {v0}, Lorg/jf/util/PathUtil;->testCaseSensitivity(Ljava/io/File;)Z

    move-result v0

    .line 406
    iput v0, p0, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->caseSensitivity:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    return v3

    .line 385
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Must call setSuffix() first"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
