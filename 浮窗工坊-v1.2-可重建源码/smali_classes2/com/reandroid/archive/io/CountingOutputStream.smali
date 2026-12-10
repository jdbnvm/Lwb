.class public Lcom/reandroid/archive/io/CountingOutputStream;
.super Ljava/io/OutputStream;
.source "CountingOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/io/OutputStream;",
        ">",
        "Ljava/io/OutputStream;"
    }
.end annotation


# instance fields
.field private crc32:Lcom/reandroid/utils/Crc32;

.field private mClosed:Z

.field private final outputStream:Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private size:J


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/reandroid/archive/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;Z)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/reandroid/archive/io/CountingOutputStream;->outputStream:Ljava/io/OutputStream;

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 37
    :cond_0
    new-instance p1, Lcom/reandroid/utils/Crc32;

    invoke-direct {p1}, Lcom/reandroid/utils/Crc32;-><init>()V

    .line 39
    :goto_0
    iput-object p1, p0, Lcom/reandroid/archive/io/CountingOutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    const/4 v0, 0x1

    .line 108
    iput-boolean v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->mClosed:Z

    return-void
.end method

.method public disableCrc(Z)V
    .locals 0

    if-nez p1, :cond_1

    .line 47
    iget-object p1, p0, Lcom/reandroid/archive/io/CountingOutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    if-nez p1, :cond_0

    .line 48
    new-instance p1, Lcom/reandroid/utils/Crc32;

    invoke-direct {p1}, Lcom/reandroid/utils/Crc32;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/io/CountingOutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    :cond_0
    return-void

    :cond_1
    const/4 p1, 0x0

    .line 51
    iput-object p1, p0, Lcom/reandroid/archive/io/CountingOutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-object p0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public getCrc32()J
    .locals 2

    .line 68
    iget-object p0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    if-eqz p0, :cond_0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/utils/Crc32;->getValue()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 62
    iget-object p0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->outputStream:Ljava/io/OutputStream;

    return-object p0
.end method

.method public getSize()J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->size:J

    return-wide v0
.end method

.method public isOpen()Z
    .locals 0

    .line 111
    iget-boolean p0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->mClosed:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public reset()V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32;->reset()V

    :cond_0
    const-wide/16 v0, 0x0

    .line 59
    iput-wide v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->size:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/reandroid/archive/io/CountingOutputStream;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-byte p1, p1

    const/4 v0, 0x1

    .line 103
    new-array v1, v0, [B

    const/4 v2, 0x0

    aput-byte p1, v1, v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/reandroid/archive/io/CountingOutputStream;->write([BII)V

    return-void
.end method

.method public write(Ljava/io/InputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x800

    .line 77
    new-array v0, v0, [B

    .line 78
    :cond_0
    :goto_0
    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-ltz v1, :cond_1

    .line 79
    invoke-virtual {p0, v0, v2, v1}, Lcom/reandroid/archive/io/CountingOutputStream;->write([BII)V

    .line 80
    array-length v1, v0

    const v2, 0x14000

    if-ge v1, v2, :cond_0

    .line 81
    array-length v0, v0

    add-int/lit16 v0, v0, 0x1f4

    new-array v0, v0, [B

    goto :goto_0

    .line 84
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 99
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/archive/io/CountingOutputStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p3, :cond_0

    .line 91
    iget-object v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 92
    iget-wide v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->size:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->size:J

    .line 93
    iget-object p0, p0, Lcom/reandroid/archive/io/CountingOutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    if-eqz p0, :cond_0

    .line 94
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/utils/Crc32;->update([BII)V

    :cond_0
    return-void
.end method
