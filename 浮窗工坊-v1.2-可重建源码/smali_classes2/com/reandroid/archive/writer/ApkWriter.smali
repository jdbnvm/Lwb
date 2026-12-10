.class public abstract Lcom/reandroid/archive/writer/ApkWriter;
.super Ljava/lang/Object;
.source "ApkWriter.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/archive/io/ZipOutput;",
        "OUT:",
        "Lcom/reandroid/archive/writer/OutputSource;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

.field private final inputSources:[Lcom/reandroid/archive/InputSource;

.field private final interceptorChain:Lcom/reandroid/archive/writer/HeaderInterceptorChain;

.field private final mLock:Ljava/lang/Object;

.field private writeProgress:Lcom/reandroid/archive/WriteProgress;

.field private zipAligner:Lcom/reandroid/archive/writer/ZipAligner;

.field private final zipOutput:Lcom/reandroid/archive/io/ZipOutput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipOutput;[Lcom/reandroid/archive/InputSource;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[",
            "Lcom/reandroid/archive/InputSource;",
            ")V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/writer/ApkWriter;->mLock:Ljava/lang/Object;

    .line 41
    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipOutput:Lcom/reandroid/archive/io/ZipOutput;

    .line 42
    iput-object p2, p0, Lcom/reandroid/archive/writer/ApkWriter;->inputSources:[Lcom/reandroid/archive/InputSource;

    .line 43
    invoke-static {}, Lcom/reandroid/archive/writer/ZipAligner;->apkAligner()Lcom/reandroid/archive/writer/ZipAligner;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipAligner:Lcom/reandroid/archive/writer/ZipAligner;

    .line 44
    invoke-static {}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->createDefault()Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkWriter;->interceptorChain:Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    return-void
.end method

.method private writeApkList([Lcom/reandroid/archive/writer/OutputSource;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TOUT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    array-length v0, p1

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Writing files: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/writer/ApkWriter;->logMessage(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getApkLogger()Lcom/reandroid/apk/APKLogger;

    move-result-object v1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getZipAligner()Lcom/reandroid/archive/writer/ZipAligner;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 68
    aget-object v4, p1, v3

    .line 69
    invoke-virtual {v4, v1}, Lcom/reandroid/archive/writer/OutputSource;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 70
    invoke-virtual {p0, v4, v2}, Lcom/reandroid/archive/writer/ApkWriter;->writeApk(Lcom/reandroid/archive/writer/OutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V

    .line 71
    rem-int/lit8 v5, v3, 0x64

    if-nez v5, :cond_0

    .line 72
    invoke-virtual {v4}, Lcom/reandroid/archive/writer/OutputSource;->logFileWrite()V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeCEHList([Lcom/reandroid/archive/writer/OutputSource;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TOUT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance v0, Lcom/reandroid/archive/block/EndRecord;

    invoke-direct {v0}, Lcom/reandroid/archive/block/EndRecord;-><init>()V

    .line 80
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->END_RECORD:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/EndRecord;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->position()J

    move-result-wide v1

    .line 82
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/block/EndRecord;->setOffsetOfCentralDirectory(J)V

    .line 83
    array-length v3, p1

    .line 84
    invoke-virtual {v0, v3}, Lcom/reandroid/archive/block/EndRecord;->setNumberOfDirectories(I)V

    .line 85
    invoke-virtual {v0, v3}, Lcom/reandroid/archive/block/EndRecord;->setTotalNumberOfDirectories(I)V

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getZipOutput()Lcom/reandroid/archive/io/ZipOutput;

    move-result-object v4

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_0

    .line 88
    aget-object v6, p1, v5

    .line 89
    invoke-virtual {v6, v4}, Lcom/reandroid/archive/writer/OutputSource;->writeCEH(Lcom/reandroid/archive/io/ZipOutput;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->position()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 92
    invoke-virtual {v0, v3, v4}, Lcom/reandroid/archive/block/EndRecord;->setLengthOfCentralDirectory(J)V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    .line 94
    invoke-virtual {v0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Record()Lcom/reandroid/archive/block/Zip64Record;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->position()J

    move-result-wide v2

    .line 97
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ZIP64: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/archive/writer/ApkWriter;->logMessage(Ljava/lang/String;)V

    .line 98
    invoke-virtual {v1, p1}, Lcom/reandroid/archive/block/Zip64Record;->writeBytes(Ljava/io/OutputStream;)I

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/archive/block/EndRecord;->getZip64Locator()Lcom/reandroid/archive/block/Zip64Locator;

    move-result-object v1

    .line 100
    invoke-virtual {v1, v2, v3}, Lcom/reandroid/archive/block/Zip64Locator;->setOffsetZip64Record(J)V

    .line 101
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/archive/writer/ApkWriter;->logMessage(Ljava/lang/String;)V

    .line 102
    invoke-virtual {v1, p1}, Lcom/reandroid/archive/block/Zip64Locator;->writeBytes(Ljava/io/OutputStream;)I

    .line 104
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/EndRecord;->writeBytes(Ljava/io/OutputStream;)I

    return-void
.end method


# virtual methods
.method buildOutputEntries()[Lcom/reandroid/archive/writer/OutputSource;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[TOUT;"
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object v0

    .line 108
    array-length v1, v0

    .line 109
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/writer/ApkWriter;->createOutArray(I)[Lcom/reandroid/archive/writer/OutputSource;

    move-result-object v2

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getInterceptorChain()Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    move-result-object v3

    .line 111
    invoke-virtual {v3}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->isDisabled()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    .line 115
    aget-object v5, v0, v4

    .line 116
    invoke-virtual {p0, v5}, Lcom/reandroid/archive/writer/ApkWriter;->toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/OutputSource;

    move-result-object v5

    .line 117
    invoke-virtual {v5, v3}, Lcom/reandroid/archive/writer/OutputSource;->setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V

    .line 118
    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipOutput:Lcom/reandroid/archive/io/ZipOutput;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipOutput;->close()V

    return-void
.end method

.method closeBuffer()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method abstract createOutArray(I)[Lcom/reandroid/archive/writer/OutputSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)[TOUT;"
        }
    .end annotation
.end method

.method getApkLogger()Lcom/reandroid/apk/APKLogger;
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-object p0
.end method

.method public getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;
    .locals 0

    .line 151
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    return-object p0
.end method

.method getInputSources()[Lcom/reandroid/archive/InputSource;
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->inputSources:[Lcom/reandroid/archive/InputSource;

    return-object p0
.end method

.method public getInterceptorChain()Lcom/reandroid/archive/writer/HeaderInterceptorChain;
    .locals 0

    .line 184
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->interceptorChain:Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    return-object p0
.end method

.method getOutputStream()Ljava/io/OutputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipOutput:Lcom/reandroid/archive/io/ZipOutput;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipOutput;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    return-object p0
.end method

.method public getZipAligner()Lcom/reandroid/archive/writer/ZipAligner;
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipAligner:Lcom/reandroid/archive/writer/ZipAligner;

    return-object p0
.end method

.method public getZipOutput()Lcom/reandroid/archive/io/ZipOutput;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 135
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipOutput:Lcom/reandroid/archive/io/ZipOutput;

    return-object p0
.end method

.method logMessage(Ljava/lang/String;)V
    .locals 0

    .line 208
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 209
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method onCompressFileProgress(Ljava/lang/String;IJ)V
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->writeProgress:Lcom/reandroid/archive/WriteProgress;

    if-eqz p0, :cond_0

    .line 198
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/reandroid/archive/WriteProgress;->onCompressFile(Ljava/lang/String;IJ)V

    :cond_0
    return-void
.end method

.method position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    iget-object p0, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipOutput:Lcom/reandroid/archive/io/ZipOutput;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipOutput;->position()J

    move-result-wide v0

    return-wide v0
.end method

.method abstract prepareOutputs([Lcom/reandroid/archive/writer/OutputSource;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TOUT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public setAPKLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkWriter;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method

.method public setApkSignatureBlock(Lcom/reandroid/archive/block/ApkSignatureBlock;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkWriter;->apkSignatureBlock:Lcom/reandroid/archive/block/ApkSignatureBlock;

    return-void
.end method

.method public setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V
    .locals 0

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getInterceptorChain()Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V

    return-void
.end method

.method public setDataDescriptorFactory(Lcom/reandroid/archive/writer/DataDescriptorFactory;)V
    .locals 0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getInterceptorChain()Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->setDataDescriptorFactory(Lcom/reandroid/archive/writer/DataDescriptorFactory;)V

    return-void
.end method

.method public setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V
    .locals 0

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getInterceptorChain()Lcom/reandroid/archive/writer/HeaderInterceptorChain;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/HeaderInterceptorChain;->setHeaderInterceptor(Lcom/reandroid/archive/writer/HeaderInterceptor;)V

    return-void
.end method

.method public setWriteProgress(Lcom/reandroid/archive/WriteProgress;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkWriter;->writeProgress:Lcom/reandroid/archive/WriteProgress;

    return-void
.end method

.method public setZipAligner(Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/reandroid/archive/writer/ApkWriter;->zipAligner:Lcom/reandroid/archive/writer/ZipAligner;

    return-void
.end method

.method abstract toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/OutputSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/InputSource;",
            ")TOUT;"
        }
    .end annotation
.end method

.method public write()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/reandroid/archive/writer/ApkWriter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 49
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->buildOutputEntries()[Lcom/reandroid/archive/writer/OutputSource;

    move-result-object v1

    .line 51
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/writer/ApkWriter;->prepareOutputs([Lcom/reandroid/archive/writer/OutputSource;)V

    .line 52
    invoke-direct {p0, v1}, Lcom/reandroid/archive/writer/ApkWriter;->writeApkList([Lcom/reandroid/archive/writer/OutputSource;)V

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->closeBuffer()V

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->writeSignatureBlock()V

    .line 57
    invoke-direct {p0, v1}, Lcom/reandroid/archive/writer/ApkWriter;->writeCEHList([Lcom/reandroid/archive/writer/OutputSource;)V

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->close()V

    .line 60
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method abstract writeApk(Lcom/reandroid/archive/writer/OutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TOUT;",
            "Lcom/reandroid/archive/writer/ZipAligner;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method writeSignatureBlock()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 158
    :cond_0
    const-string v1, "Writing signature block ..."

    invoke-virtual {p0, v1}, Lcom/reandroid/archive/writer/ApkWriter;->logMessage(Ljava/lang/String;)V

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->position()J

    move-result-wide v1

    .line 160
    invoke-static {v1, v2}, Lcom/reandroid/archive/block/ZipHeader;->isZip64Length(J)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 161
    const-string v0, "ZIP64 mode, skip writing signature block!"

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/writer/ApkWriter;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_1
    const-wide/16 v3, 0x1000

    .line 165
    rem-long/2addr v1, v3

    sub-long v1, v3, v1

    rem-long/2addr v1, v3

    long-to-int v1, v1

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkWriter;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    if-lez v1, :cond_2

    .line 168
    new-array v1, v1, [B

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 170
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->updatePadding()V

    .line 171
    invoke-virtual {v0, p0}, Lcom/reandroid/archive/block/ApkSignatureBlock;->writeBytes(Ljava/io/OutputStream;)I

    return-void
.end method
