.class public Lcom/reandroid/archive/writer/ApkStreamWriter;
.super Lcom/reandroid/archive/writer/ApkWriter;
.source "ApkStreamWriter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/writer/ApkWriter<",
        "Lcom/reandroid/archive/io/ZipStreamOutput;",
        "Lcom/reandroid/archive/writer/StreamOutputSource;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipStreamOutput;[Lcom/reandroid/archive/InputSource;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/writer/ApkWriter;-><init>(Lcom/reandroid/archive/io/ZipOutput;[Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;[Lcom/reandroid/archive/InputSource;)V
    .locals 1

    .line 29
    new-instance v0, Lcom/reandroid/archive/io/ZipStreamOutput;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/io/ZipStreamOutput;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p0, v0, p2}, Lcom/reandroid/archive/writer/ApkStreamWriter;-><init>(Lcom/reandroid/archive/io/ZipStreamOutput;[Lcom/reandroid/archive/InputSource;)V

    return-void
.end method


# virtual methods
.method bridge synthetic createOutArray(I)[Lcom/reandroid/archive/writer/OutputSource;
    .locals 0

    .line 24
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkStreamWriter;->createOutArray(I)[Lcom/reandroid/archive/writer/StreamOutputSource;

    move-result-object p0

    return-object p0
.end method

.method createOutArray(I)[Lcom/reandroid/archive/writer/StreamOutputSource;
    .locals 0

    .line 44
    new-array p0, p1, [Lcom/reandroid/archive/writer/StreamOutputSource;

    return-object p0
.end method

.method bridge synthetic prepareOutputs([Lcom/reandroid/archive/writer/OutputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    check-cast p1, [Lcom/reandroid/archive/writer/StreamOutputSource;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkStreamWriter;->prepareOutputs([Lcom/reandroid/archive/writer/StreamOutputSource;)V

    return-void
.end method

.method prepareOutputs([Lcom/reandroid/archive/writer/StreamOutputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method bridge synthetic toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/OutputSource;
    .locals 0

    .line 24
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/writer/ApkStreamWriter;->toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/StreamOutputSource;

    move-result-object p0

    return-object p0
.end method

.method toOutputSource(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/writer/StreamOutputSource;
    .locals 0

    .line 40
    new-instance p0, Lcom/reandroid/archive/writer/StreamOutputSource;

    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/StreamOutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-object p0
.end method

.method bridge synthetic writeApk(Lcom/reandroid/archive/writer/OutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    check-cast p1, Lcom/reandroid/archive/writer/StreamOutputSource;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/writer/ApkStreamWriter;->writeApk(Lcom/reandroid/archive/writer/StreamOutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method

.method writeApk(Lcom/reandroid/archive/writer/StreamOutputSource;Lcom/reandroid/archive/writer/ZipAligner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/ApkStreamWriter;->getZipOutput()Lcom/reandroid/archive/io/ZipOutput;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ZipStreamOutput;

    invoke-virtual {p1, p0, p2}, Lcom/reandroid/archive/writer/StreamOutputSource;->writeApk(Lcom/reandroid/archive/io/ZipStreamOutput;Lcom/reandroid/archive/writer/ZipAligner;)V

    return-void
.end method
