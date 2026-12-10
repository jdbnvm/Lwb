.class Lcom/reandroid/archive/writer/OutputSource;
.super Ljava/lang/Object;


# static fields
.field private static final LOG_LARGE_FILE_SIZE:J = 0x1f4000L


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;

.field private final inputSource:Lcom/reandroid/archive/InputSource;

.field private lfh:Lcom/reandroid/archive/block/LocalFileHeader;


# direct methods
.method constructor <init>(Lcom/reandroid/archive/InputSource;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/writer/OutputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    return-void
.end method

.method private notifyCEHWrite(Lcom/reandroid/archive/block/CentralEntryHeader;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/writer/OutputSource;->headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteCeh(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    :cond_0
    return-void
.end method

.method private notifyDDWrite(Lcom/reandroid/archive/block/DataDescriptor;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/writer/OutputSource;->headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteDD(Lcom/reandroid/archive/block/DataDescriptor;)V

    :cond_0
    return-void
.end method

.method private notifyLFHWrite(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/writer/OutputSource;->headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptor;->onWriteLfh(Lcom/reandroid/archive/block/LocalFileHeader;)V

    :cond_0
    return-void
.end method


# virtual methods
.method createLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    new-instance v0, Lcom/reandroid/archive/block/LocalFileHeader;

    invoke-direct {v0}, Lcom/reandroid/archive/block/LocalFileHeader;-><init>()V

    sget-object v1, Lcom/reandroid/archive/ZipSignature;->LOCAL_FILE:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getGeneralPurposeFlag()Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/block/CommonHeader$GeneralPurposeFlag;->initDefault()V

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/LocalFileHeader;->setMethod(I)V

    return-object v0
.end method

.method getInputSource()Lcom/reandroid/archive/InputSource;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/writer/OutputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    return-object p0
.end method

.method getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/archive/writer/OutputSource;->lfh:Lcom/reandroid/archive/block/LocalFileHeader;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->createLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setFileName(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/LocalFileHeader;->setZipAlign(I)V

    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->updateDataDescriptor()V

    iput-object v0, p0, Lcom/reandroid/archive/writer/OutputSource;->lfh:Lcom/reandroid/archive/block/LocalFileHeader;

    :cond_0
    return-object v0
.end method

.method logFileWrite()V
    .locals 4

    iget-object v0, p0, Lcom/reandroid/archive/writer/OutputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataSize()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Write ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/io/FileUtil;->toReadableFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/writer/OutputSource;->logVerbose(Ljava/lang/String;)V

    return-void
.end method

.method logLargeFileWrite()V
    .locals 4

    iget-object v0, p0, Lcom/reandroid/archive/writer/OutputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataSize()J

    move-result-wide v0

    const-wide/32 v2, 0x1f4000

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->logFileWrite()V

    return-void
.end method

.method logVerbose(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/writer/OutputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method setAPKLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/archive/writer/OutputSource;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method public setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/archive/writer/OutputSource;->headerInterceptor:Lcom/reandroid/archive/writer/HeaderInterceptor;

    return-void
.end method

.method writeBuffer(Lcom/reandroid/archive/io/ZipOutput;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipOutput;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    new-instance v1, Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-direct {v1, p1}, Lcom/reandroid/archive/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result p1

    sget v2, Lcom/reandroid/archive/Archive;->STORED:I

    const/4 v3, 0x1

    if-eq p1, v2, :cond_0

    new-instance p1, Ljava/util/zip/DeflaterOutputStream;

    new-instance v2, Ljava/util/zip/Deflater;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Ljava/util/zip/Deflater;-><init>(IZ)V

    invoke-direct {p1, v1, v2, v3}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;Z)V

    new-instance v2, Lcom/reandroid/archive/io/CountingOutputStream;

    const/4 v4, 0x0

    invoke-direct {v2, p1, v4}, Lcom/reandroid/archive/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v1, v3}, Lcom/reandroid/archive/io/CountingOutputStream;->disableCrc(Z)V

    invoke-virtual {p0, v2}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/OutputStream;)J

    invoke-virtual {v2}, Lcom/reandroid/archive/io/CountingOutputStream;->close()V

    invoke-virtual {v1}, Lcom/reandroid/archive/io/CountingOutputStream;->close()V

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/OutputStream;)J

    :goto_1
    invoke-virtual {v1}, Lcom/reandroid/archive/io/CountingOutputStream;->getSize()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/archive/block/LocalFileHeader;->setCompressedSize(J)V

    if-eqz v2, :cond_2

    sget p1, Lcom/reandroid/archive/Archive;->DEFLATED:I

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/LocalFileHeader;->setMethod(I)V

    invoke-virtual {v2}, Lcom/reandroid/archive/io/CountingOutputStream;->getCrc32()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrc(J)V

    invoke-virtual {v2}, Lcom/reandroid/archive/io/CountingOutputStream;->getSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setSize(J)V

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/archive/io/CountingOutputStream;->getSize()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/archive/block/LocalFileHeader;->setSize(J)V

    sget p1, Lcom/reandroid/archive/Archive;->STORED:I

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/block/LocalFileHeader;->setMethod(I)V

    invoke-virtual {v1}, Lcom/reandroid/archive/io/CountingOutputStream;->getCrc32()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/LocalFileHeader;->setCrc(J)V

    :goto_2
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->disposeInputSource()V

    return-void
.end method

.method writeCEH(Lcom/reandroid/archive/io/ZipOutput;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/archive/block/CentralEntryHeader;->fromLocalFileHeader(Lcom/reandroid/archive/block/LocalFileHeader;)Lcom/reandroid/archive/block/CentralEntryHeader;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/archive/writer/OutputSource;->notifyCEHWrite(Lcom/reandroid/archive/block/CentralEntryHeader;)V

    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipOutput;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->writeBytes(Ljava/io/OutputStream;)I

    return-void
.end method

.method writeDD(Lcom/reandroid/archive/io/ZipOutput;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/block/LocalFileHeader;->getDataDescriptor()Lcom/reandroid/archive/block/DataDescriptor;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/archive/writer/OutputSource;->notifyDDWrite(Lcom/reandroid/archive/block/DataDescriptor;)V

    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipOutput;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/DataDescriptor;->writeBytes(Ljava/io/OutputStream;)I

    return-void
.end method

.method writeLFH(Lcom/reandroid/archive/io/ZipOutput;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/archive/writer/OutputSource;->getLocalFileHeader()Lcom/reandroid/archive/block/LocalFileHeader;

    move-result-object v0

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipOutput;->position()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2, v0}, Lcom/reandroid/archive/writer/ZipAligner;->align(JLcom/reandroid/archive/block/LocalFileHeader;)V

    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/archive/writer/OutputSource;->notifyLFHWrite(Lcom/reandroid/archive/block/LocalFileHeader;)V

    invoke-virtual {p1}, Lcom/reandroid/archive/io/ZipOutput;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/LocalFileHeader;->writeBytes(Ljava/io/OutputStream;)I

    return-void
.end method
