.class abstract Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;
.super Ljava/lang/Object;
.source "SmaliFileNameFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/SmaliFileNameFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "FileSystemEntry"
.end annotation


# instance fields
.field public final caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

.field public final logicalName:Ljava/lang/String;

.field public final parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

.field protected physicalName:Ljava/lang/String;

.field final synthetic this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 301
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->physicalName:Ljava/lang/String;

    .line 304
    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    .line 305
    iput-object p3, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    .line 306
    iput-object p4, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->logicalName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliFileNameFactory$1;)V
    .locals 0

    .line 297
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;)V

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

    .line 310
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->logicalName:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 311
    iget-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->isCaseSensitive()Z

    move-result p1

    if-nez p1, :cond_0

    .line 312
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 315
    :cond_0
    iget-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->isModifyWindowsReservedFilenames()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->access$300(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 316
    const-string p1, "#"

    invoke-static {v0, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->access$400(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 319
    :cond_1
    invoke-static {v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->access$500(Ljava/lang/String;)I

    move-result p1

    .line 320
    iget-object v1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    invoke-static {v1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->access$600(Lcom/reandroid/dex/smali/SmaliFileNameFactory;)I

    move-result v1

    if-le p1, v1, :cond_2

    .line 321
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->this$0:Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->access$600(Lcom/reandroid/dex/smali/SmaliFileNameFactory;)I

    move-result p0

    sub-int/2addr p1, p0

    invoke-static {v0, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->shortenPathComponent(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getPhysicalName()Ljava/lang/String;
    .locals 0

    .line 327
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->physicalName:Ljava/lang/String;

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

    .line 335
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->physicalName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 338
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->getPhysicalNameWithSuffix(I)Ljava/lang/String;

    move-result-object p1

    .line 339
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->parent:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    invoke-static {v1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->access$100(Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 340
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->physicalName:Ljava/lang/String;

    .line 341
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;->createIfNeeded()V

    return-void

    .line 336
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "The suffix can only be set once"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 332
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "suffix must be in [0, 100000)"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
