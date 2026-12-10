.class public Lcom/reandroid/archive/writer/ApkByteWriter;
.super Lcom/reandroid/archive/writer/ApkWriter;
.source "ApkByteWriter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/writer/ApkWriter<",
        "Lcom/reandroid/archive/io/ZipByteOutput;",
        "Lcom/reandroid/archive/writer/ByteOutputSource;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipByteOutput;[Lcom/reandroid/archive/InputSource;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/writer/ApkWriter;-><init>(Lcom/reandroid/archive/io/ZipOutput;[Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public constructor <init>([Lcom/reandroid/archive/InputSource;)V
    .locals 1

    .line 31
    new-instance v0, Lcom/reandroid/archive/io/ZipByteOutput;

    invoke-direct {v0}, Lcom/reandroid/archive/io/ZipByteOutput;-><init>()V

    invoke-direct {p0, v0, p1}, Lcom/reandroid/archive/writer/ApkByteWriter;-><init>(Lcom/reandroid/archive/io/ZipByteOutput;[Lcom/reandroid/archive/InputSource;)V

    return-void
.end method


# virtual methods
.method createOutArray(I)[Lcom/reandroid/archive/writer/ByteOutputSource;
    .locals 0

    .line 50
    new-array p0, p1, [Lcom/reandroid/archive/writer/ByteOutputSource;

    return-object p0
.end method

.method bridge synthetic createOutArray(I)[Lcom/reandroid/archive/writer/OutputSource;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkByteWriter;->createOutArray(I)[Lcom/reandroid/archive/writer/ByteOutputSource;

    move-result-object p0

    return-object p0
.end method

.method prepareOutputs([Lcom/reandroid/archive/writer/ByteOutputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method bridge synthetic prepareOutputs([Lcom/reandroid/archive/writer/OutputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    check-cast p1, [Lcom/reandroid/archive/writer/ByteOutputSource;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkByteWriter;->prepareOutputs([Lcom/reandroid/archive/writer/ByteOutputSource;)V

    return-void
.end method

.method public toByteArray()[B
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkByteWriter;->getZipOutput()Lcom/reandroid/archive/io/ZipOutput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipByteOutput;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/ZipByteOutput;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/ByteOutputSource;
    .locals 0

    .line 46
    new-instance p0, Lcom/reandroid/archive/writer/ByteOutputSource;

    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/ByteOutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-object p0
.end method

.method bridge synthetic toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/OutputSource;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkByteWriter;->toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/ByteOutputSource;

    move-result-object p0

    return-object p0
.end method

.method writeApk(Lcom/reandroid/archive/writer/ByteOutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkByteWriter;->getZipOutput()Lcom/reandroid/archive/io/ZipOutput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipByteOutput;

    invoke-virtual {p1, p0, p2}, Lcom/reandroid/archive/writer/ByteOutputSource;->writeApk(Lcom/reandroid/archive/io/ZipByteOutput;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method

.method bridge synthetic writeApk(Lcom/reandroid/archive/writer/OutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    check-cast p1, Lcom/reandroid/archive/writer/ByteOutputSource;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/writer/ApkByteWriter;->writeApk(Lcom/reandroid/archive/writer/ByteOutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method
