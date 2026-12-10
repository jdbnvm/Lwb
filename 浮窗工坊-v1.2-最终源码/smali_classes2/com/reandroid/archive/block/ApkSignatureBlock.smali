.class public Lcom/reandroid/archive/block/ApkSignatureBlock;
.super Lcom/reandroid/archive/block/LengthPrefixedList;
.source "ApkSignatureBlock.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/block/LengthPrefixedList<",
        "Lcom/reandroid/archive/block/SignatureInfo;",
        ">;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/archive/block/SignatureInfo;",
        ">;"
    }
.end annotation


# static fields
.field public static final FILE_EXT:Ljava/lang/String; = ".sig"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    new-instance v0, Lcom/reandroid/archive/block/SignatureFooter;

    invoke-direct {v0}, Lcom/reandroid/archive/block/SignatureFooter;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;-><init>(Lcom/reandroid/archive/block/SignatureFooter;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/archive/block/SignatureFooter;)V
    .locals 1

    const/4 v0, 0x1

    .line 33
    invoke-direct {p0, v0}, Lcom/reandroid/archive/block/LengthPrefixedList;-><init>(Z)V

    .line 34
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->setBottomBlock(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getOrCreateSchemePadding()Lcom/reandroid/archive/block/pad/SchemePadding;
    .locals 2

    .line 63
    sget-object v0, Lcom/reandroid/archive/block/SignatureId;->PADDING:Lcom/reandroid/archive/block/SignatureId;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->getSignature(Lcom/reandroid/archive/block/SignatureId;)Lcom/reandroid/archive/block/SignatureInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 65
    new-instance v0, Lcom/reandroid/archive/block/SignatureInfo;

    invoke-direct {v0}, Lcom/reandroid/archive/block/SignatureInfo;-><init>()V

    .line 66
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->PADDING:Lcom/reandroid/archive/block/SignatureId;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/SignatureInfo;->setId(Lcom/reandroid/archive/block/SignatureId;)V

    .line 67
    new-instance v1, Lcom/reandroid/archive/block/pad/SchemePadding;

    invoke-direct {v1}, Lcom/reandroid/archive/block/pad/SchemePadding;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/SignatureInfo;->setSignatureScheme(Lcom/reandroid/archive/block/SignatureScheme;)V

    .line 68
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->add(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/arsc/base/Block;

    .line 70
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/archive/block/SignatureInfo;->getSignatureScheme()Lcom/reandroid/archive/block/SignatureScheme;

    move-result-object p0

    .line 71
    instance-of v1, p0, Lcom/reandroid/archive/block/pad/SchemePadding;

    if-nez v1, :cond_1

    .line 72
    new-instance p0, Lcom/reandroid/archive/block/pad/SchemePadding;

    invoke-direct {p0}, Lcom/reandroid/archive/block/pad/SchemePadding;-><init>()V

    .line 73
    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/SignatureInfo;->setSignatureScheme(Lcom/reandroid/archive/block/SignatureScheme;)V

    .line 75
    :cond_1
    check-cast p0, Lcom/reandroid/archive/block/pad/SchemePadding;

    return-object p0
.end method


# virtual methods
.method public addSplitRaw(Ljava/io/File;)Lcom/reandroid/archive/block/SignatureInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    new-instance v0, Lcom/reandroid/archive/block/SignatureInfo;

    invoke-direct {v0}, Lcom/reandroid/archive/block/SignatureInfo;-><init>()V

    .line 143
    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/SignatureInfo;->read(Ljava/io/File;)V

    .line 144
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->add(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/arsc/base/Block;

    return-object v0
.end method

.method public compare(Lcom/reandroid/archive/block/SignatureInfo;Lcom/reandroid/archive/block/SignatureInfo;)I
    .locals 0

    .line 149
    invoke-virtual {p1}, Lcom/reandroid/archive/block/SignatureInfo;->getId()Lcom/reandroid/archive/block/SignatureId;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/archive/block/SignatureInfo;->getId()Lcom/reandroid/archive/block/SignatureId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/SignatureId;->compareTo(Lcom/reandroid/archive/block/SignatureId;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/archive/block/SignatureInfo;

    check-cast p2, Lcom/reandroid/archive/block/SignatureInfo;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/block/ApkSignatureBlock;->compare(Lcom/reandroid/archive/block/SignatureInfo;Lcom/reandroid/archive/block/SignatureInfo;)I

    move-result p0

    return p0
.end method

.method public getCertificates()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;"
        }
    .end annotation

    .line 41
    new-instance v0, Lcom/reandroid/archive/block/ApkSignatureBlock$1;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/archive/block/ApkSignatureBlock$1;-><init>(Lcom/reandroid/archive/block/ApkSignatureBlock;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getSignature(Lcom/reandroid/archive/block/SignatureId;)Lcom/reandroid/archive/block/SignatureInfo;
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/block/SignatureInfo;

    .line 79
    invoke-virtual {v0}, Lcom/reandroid/archive/block/SignatureInfo;->getId()Lcom/reandroid/archive/block/SignatureId;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/archive/block/SignatureId;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSignatureFooter()Lcom/reandroid/archive/block/SignatureFooter;
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->getBottomBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/block/SignatureFooter;

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/archive/block/SignatureInfo;
    .locals 0

    .line 90
    new-instance p0, Lcom/reandroid/archive/block/SignatureInfo;

    invoke-direct {p0}, Lcom/reandroid/archive/block/SignatureInfo;-><init>()V

    return-object p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->newInstance()Lcom/reandroid/archive/block/SignatureInfo;

    move-result-object p0

    return-object p0
.end method

.method protected onRefreshed()V
    .locals 3

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->getSignatureFooter()Lcom/reandroid/archive/block/SignatureFooter;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/archive/block/SignatureFooter;->updateMagic()V

    .line 96
    invoke-super {p0}, Lcom/reandroid/archive/block/LengthPrefixedList;->onRefreshed()V

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->getDataSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/SignatureFooter;->setSignatureSize(J)V

    return-void
.end method

.method public read(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/io/BlockReader;-><init>(Ljava/io/File;)V

    invoke-super {p0, v0}, Lcom/reandroid/archive/block/LengthPrefixedList;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public scanSplitFiles(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 122
    new-instance v0, Lcom/reandroid/archive/block/ApkSignatureBlock$2;

    invoke-direct {v0, p0}, Lcom/reandroid/archive/block/ApkSignatureBlock$2;-><init>(Lcom/reandroid/archive/block/ApkSignatureBlock;)V

    .line 132
    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 136
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 137
    invoke-virtual {p0, v2}, Lcom/reandroid/archive/block/ApkSignatureBlock;->addSplitRaw(Ljava/io/File;)Lcom/reandroid/archive/block/SignatureInfo;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 139
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->sortSignatures()V

    return-void

    .line 120
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No such directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public sortSignatures()V
    .locals 0

    .line 49
    invoke-virtual {p0, p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->sort(Ljava/util/Comparator;)V

    return-void
.end method

.method public updatePadding()V
    .locals 2

    .line 52
    invoke-direct {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->getOrCreateSchemePadding()Lcom/reandroid/archive/block/pad/SchemePadding;

    move-result-object v0

    const/4 v1, 0x0

    .line 53
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/pad/SchemePadding;->setPadding(I)V

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->sortSignatures()V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->refresh()V

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->countBytes()I

    move-result v1

    .line 58
    rem-int/lit16 v1, v1, 0x1000

    rsub-int v1, v1, 0x1000

    rem-int/lit16 v1, v1, 0x1000

    .line 59
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/pad/SchemePadding;->setPadding(I)V

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->refresh()V

    return-void
.end method

.method public writeRaw(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->refresh()V

    .line 102
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p1

    .line 103
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ApkSignatureBlock;->writeBytes(Ljava/io/OutputStream;)I

    .line 104
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public writeSplitRawToDirectory(Ljava/io/File;)Ljava/util/List;
    .locals 2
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->refresh()V

    .line 108
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/archive/block/SignatureInfo;

    .line 110
    invoke-virtual {v1, p1}, Lcom/reandroid/archive/block/SignatureInfo;->writeRawToDirectory(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 111
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method
