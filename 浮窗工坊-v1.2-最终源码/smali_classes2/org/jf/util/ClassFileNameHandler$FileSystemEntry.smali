.class abstract Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;
.super Ljava/lang/Object;
.source "ClassFileNameHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/util/ClassFileNameHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "FileSystemEntry"
.end annotation


# instance fields
.field public final logicalName:Ljava/lang/String;

.field public final parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

.field protected physicalName:Ljava/lang/String;

.field final synthetic this$0:Lorg/jf/util/ClassFileNameHandler;


# direct methods
.method private constructor <init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->this$0:Lorg/jf/util/ClassFileNameHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 248
    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->physicalName:Ljava/lang/String;

    .line 251
    iput-object p2, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    .line 252
    iput-object p3, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->logicalName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;Lorg/jf/util/ClassFileNameHandler$1;)V
    .locals 0

    .line 245
    invoke-direct {p0, p1, p2, p3}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;-><init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected abstract createIfNeeded()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getNormalizedName(Z)Ljava/lang/String;
    .locals 2

    .line 256
    iget-object v0, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->logicalName:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 257
    iget-object p1, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->isCaseSensitive()Z

    move-result p1

    if-nez p1, :cond_0

    .line 258
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 261
    :cond_0
    iget-object p1, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->this$0:Lorg/jf/util/ClassFileNameHandler;

    invoke-static {p1}, Lorg/jf/util/ClassFileNameHandler;->access$200(Lorg/jf/util/ClassFileNameHandler;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v0}, Lorg/jf/util/ClassFileNameHandler;->access$300(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 262
    const-string p1, "#"

    invoke-static {v0, p1}, Lorg/jf/util/ClassFileNameHandler;->access$400(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 265
    :cond_1
    invoke-static {v0}, Lorg/jf/util/ClassFileNameHandler;->access$500(Ljava/lang/String;)I

    move-result p1

    .line 266
    iget-object v1, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->this$0:Lorg/jf/util/ClassFileNameHandler;

    invoke-static {v1}, Lorg/jf/util/ClassFileNameHandler;->access$600(Lorg/jf/util/ClassFileNameHandler;)I

    move-result v1

    if-le p1, v1, :cond_2

    .line 267
    iget-object p0, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->this$0:Lorg/jf/util/ClassFileNameHandler;

    invoke-static {p0}, Lorg/jf/util/ClassFileNameHandler;->access$600(Lorg/jf/util/ClassFileNameHandler;)I

    move-result p0

    sub-int/2addr p1, p0

    invoke-static {v0, p1}, Lorg/jf/util/ClassFileNameHandler;->shortenPathComponent(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getPhysicalName()Ljava/lang/String;
    .locals 0

    .line 274
    iget-object p0, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->physicalName:Ljava/lang/String;

    return-object p0
.end method

.method public abstract getPhysicalNameWithSuffix(I)Ljava/lang/String;
.end method

.method public setSuffix(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_1

    const v0, 0x1869f

    if-gt p1, v0, :cond_1

    .line 282
    iget-object v0, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->physicalName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 285
    invoke-virtual {p0, p1}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->getPhysicalNameWithSuffix(I)Ljava/lang/String;

    move-result-object p1

    .line 286
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    invoke-static {v1}, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->access$100(Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 287
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->physicalName:Ljava/lang/String;

    .line 288
    invoke-virtual {p0}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;->createIfNeeded()V

    return-void

    .line 283
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "The suffix can only be set once"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 279
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "suffix must be in [0, 100000)"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
