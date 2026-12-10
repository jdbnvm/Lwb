.class public Lcom/reandroid/archive/io/ZipByteOutput;
.super Lcom/reandroid/archive/io/ZipOutput;
.source "ZipByteOutput.java"


# instance fields
.field private final bis:Lcom/reandroid/common/BytesOutputStream;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipOutput;-><init>()V

    .line 27
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    invoke-direct {v0}, Lcom/reandroid/common/BytesOutputStream;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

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

    .line 42
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/common/BytesOutputStream;->close()V

    return-void
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    return-object p0
.end method

.method public isOpen()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/common/BytesOutputStream;->position()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public position(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Not used"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toByteArray()[B
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public write(Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {p0, p1}, Lcom/reandroid/common/BytesOutputStream;->write(Ljava/io/InputStream;)V

    return-void
.end method

.method public write([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object p0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {p0, p1}, Lcom/reandroid/common/BytesOutputStream;->write([B)V

    return-void
.end method
