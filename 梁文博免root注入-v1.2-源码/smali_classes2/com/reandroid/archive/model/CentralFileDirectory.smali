.class public Lcom/reandroid/archive/model/CentralFileDirectory;
.super Ljava/lang/Object;


# instance fields
.field private endRecord:Lcom/reandroid/archive/block/EndRecord;

.field private headerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/archive/block/CentralEntryHeader;",
            ">;"
        }
    .end annotation
.end field

.field private signatureFooter:Lcom/reandroid/archive/block/SignatureFooter;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->headerList:Ljava/util/List;

    return-void
.end method

.method private loadCentralFileHeaders(Ljava/io/InputStream;I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "I)",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/block/CentralEntryHeader;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p2}, Ljava/util/ArrayList;-><init>(I)V

    new-instance p2, Lcom/reandroid/archive/block/CentralEntryHeader;

    invoke-direct {p2}, Lcom/reandroid/archive/block/CentralEntryHeader;-><init>()V

    invoke-virtual {p2, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->readBytes(Ljava/io/InputStream;)I

    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/archive/block/CentralEntryHeader;->isValidSignature()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p2, Lcom/reandroid/archive/block/CentralEntryHeader;

    invoke-direct {p2}, Lcom/reandroid/archive/block/CentralEntryHeader;-><init>()V

    invoke-virtual {p2, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->readBytes(Ljava/io/InputStream;)I

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-object p0
.end method

.method private tryFindSignatureFooter(Lcom/reandroid/archive/io/ZipInput;Lcom/reandroid/archive/block/EndRecord;)Lcom/reandroid/archive/block/SignatureFooter;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/reandroid/archive/block/EndRecord;->getLengthOfCentralDirectory()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/reandroid/archive/block/EndRecord;->getTotalBytesCount()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipInput;->getLength()J

    move-result-wide v2

    int-to-long v4, p0

    sub-long/2addr v2, v4

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x18

    sub-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    const/4 p2, 0x0

    if-gez p0, :cond_0

    return-object p2

    :cond_0
    invoke-virtual {p1, v2, v3, v0, v1}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object p0

    new-instance p1, Lcom/reandroid/archive/block/SignatureFooter;

    invoke-direct {p1}, Lcom/reandroid/archive/block/SignatureFooter;-><init>()V

    invoke-virtual {p1, p0}, Lcom/reandroid/archive/block/SignatureFooter;->readBytes(Ljava/io/InputStream;)I

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    invoke-virtual {p1}, Lcom/reandroid/archive/block/SignatureFooter;->isValid()Z

    move-result p0

    if-eqz p0, :cond_1

    return-object p1

    :cond_1
    return-object p2
.end method


# virtual methods
.method public count()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->headerList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getEndRecord()Lcom/reandroid/archive/block/EndRecord;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->endRecord:Lcom/reandroid/archive/block/EndRecord;

    return-object p0
.end method

.method public getHeaderList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/block/CentralEntryHeader;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->headerList:Ljava/util/List;

    return-object p0
.end method

.method public getSignatureFooter()Lcom/reandroid/archive/block/SignatureFooter;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->signatureFooter:Lcom/reandroid/archive/block/SignatureFooter;

    return-object p0
.end method

.method public visit(Lcom/reandroid/archive/io/ZipInput;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/archive/block/EndRecord;

    invoke-direct {v0}, Lcom/reandroid/archive/block/EndRecord;-><init>()V

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/EndRecord;->findEndRecord(Lcom/reandroid/archive/io/ZipInput;)V

    invoke-virtual {v0}, Lcom/reandroid/archive/block/EndRecord;->getOffsetOfCentralDirectory()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/reandroid/archive/block/EndRecord;->getLengthOfCentralDirectory()J

    move-result-wide v3

    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/reandroid/archive/io/ZipInput;->getInputStream(JJ)Ljava/io/InputStream;

    move-result-object v1

    iput-object v0, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->endRecord:Lcom/reandroid/archive/block/EndRecord;

    invoke-virtual {v0}, Lcom/reandroid/archive/block/EndRecord;->getTotalNumberOfDirectories()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/archive/model/CentralFileDirectory;->loadCentralFileHeaders(Ljava/io/InputStream;I)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->headerList:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/archive/model/CentralFileDirectory;->tryFindSignatureFooter(Lcom/reandroid/archive/io/ZipInput;Lcom/reandroid/archive/block/EndRecord;)Lcom/reandroid/archive/block/SignatureFooter;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/model/CentralFileDirectory;->signatureFooter:Lcom/reandroid/archive/block/SignatureFooter;

    return-void
.end method
