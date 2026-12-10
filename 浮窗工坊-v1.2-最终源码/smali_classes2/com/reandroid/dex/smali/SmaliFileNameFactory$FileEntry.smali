.class Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;
.super Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;
.source "SmaliFileNameFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/SmaliFileNameFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileEntry"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;)V
    .locals 6

    .line 444
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;->this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    .line 445
    iget-object v2, p2, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliFileNameFactory$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliFileNameFactory$1;)V
    .locals 0

    .line 442
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;)V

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

    .line 458
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object v0

    .line 459
    iget-object v1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;->parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 460
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;->parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->access$100(Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    .line 461
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z

    :cond_0
    return-void
.end method

.method public getPhysicalNameWithSuffix(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-lez p1, :cond_0

    .line 451
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;->getNormalizedName(Z)Ljava/lang/String;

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

    invoke-static {p0, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->access$400(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 453
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;->getNormalizedName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
