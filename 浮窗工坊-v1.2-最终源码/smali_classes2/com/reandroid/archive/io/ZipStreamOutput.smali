.class public Lcom/reandroid/archive/io/ZipStreamOutput;
.super Lcom/reandroid/archive/io/ZipOutput;
.source "ZipStreamOutput.java"


# instance fields
.field private final countingStream:Lcom/reandroid/archive/io/CountingOutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/archive/io/CountingOutputStream<",
            "Ljava/io/OutputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 2

    .line 24
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipOutput;-><init>()V

    .line 25
    new-instance v0, Lcom/reandroid/archive/io/CountingOutputStream;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/archive/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    iput-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/CountingOutputStream;->close()V

    return-void
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    return-object p0
.end method

.method public isOpen()Z
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/CountingOutputStream;->isOpen()Z

    move-result p0

    return p0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/archive/io/CountingOutputStream;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public position(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can not move position of ZipStreamOutput"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public write(Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/io/CountingOutputStream;->write(Ljava/io/InputStream;)V

    return-void
.end method

.method public write([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/io/CountingOutputStream;->write([B)V

    return-void
.end method
