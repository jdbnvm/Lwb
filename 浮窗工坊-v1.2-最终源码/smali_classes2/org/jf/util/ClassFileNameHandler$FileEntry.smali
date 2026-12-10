.class Lorg/jf/util/ClassFileNameHandler$FileEntry;
.super Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;
.source "ClassFileNameHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/util/ClassFileNameHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileEntry"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/util/ClassFileNameHandler;


# direct methods
.method private constructor <init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;)V
    .locals 1

    .line 416
    iput-object p1, p0, Lorg/jf/util/ClassFileNameHandler$FileEntry;->this$0:Lorg/jf/util/ClassFileNameHandler;

    const/4 v0, 0x0

    .line 417
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/jf/util/ClassFileNameHandler$FileSystemEntry;-><init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;Lorg/jf/util/ClassFileNameHandler$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;Lorg/jf/util/ClassFileNameHandler$1;)V
    .locals 0

    .line 415
    invoke-direct {p0, p1, p2, p3}, Lorg/jf/util/ClassFileNameHandler$FileEntry;-><init>(Lorg/jf/util/ClassFileNameHandler;Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected createIfNeeded()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 429
    invoke-virtual {p0}, Lorg/jf/util/ClassFileNameHandler$FileEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v0

    .line 430
    iget-object v1, p0, Lorg/jf/util/ClassFileNameHandler$FileEntry;->parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 431
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lorg/jf/util/ClassFileNameHandler$FileEntry;->parent:Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;

    invoke-static {p0}, Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;->access$100(Lorg/jf/util/ClassFileNameHandler$DirectoryEntry;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    .line 440
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z

    :cond_0
    return-void
.end method

.method public getPhysicalNameWithSuffix(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-lez p1, :cond_0

    .line 423
    invoke-virtual {p0, v0}, Lorg/jf/util/ClassFileNameHandler$FileEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/jf/util/ClassFileNameHandler;->access$400(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 425
    :cond_0
    invoke-virtual {p0, v0}, Lorg/jf/util/ClassFileNameHandler$FileEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
