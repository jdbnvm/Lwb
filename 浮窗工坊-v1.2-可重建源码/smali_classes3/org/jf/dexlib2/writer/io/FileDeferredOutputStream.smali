.class public Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;
.super Lorg/jf/dexlib2/writer/io/DeferredOutputStream;
.source "FileDeferredOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;
    }
.end annotation


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x1000


# instance fields
.field private final backingFile:Ljava/io/File;

.field private final output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

.field private writtenBytes:I


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    const/16 v0, 0x1000

    .line 23
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;-><init>(Ljava/io/File;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/io/DeferredOutputStream;-><init>()V

    .line 27
    iput-object p1, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->backingFile:Ljava/io/File;

    .line 28
    new-instance v0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1, p2}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    return-void
.end method

.method public static getFactory(Ljava/io/File;)Lorg/jf/dexlib2/writer/io/DeferredOutputStreamFactory;
    .locals 1

    const/16 v0, 0x1000

    .line 100
    invoke-static {p0, v0}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->getFactory(Ljava/io/File;I)Lorg/jf/dexlib2/writer/io/DeferredOutputStreamFactory;

    move-result-object p0

    return-object p0
.end method

.method public static getFactory(Ljava/io/File;I)Lorg/jf/dexlib2/writer/io/DeferredOutputStreamFactory;
    .locals 1

    .line 106
    new-instance v0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$1;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$1;-><init>(Ljava/io/File;I)V

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-object p0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->close()V

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    iget-object p0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->write(I)V

    .line 51
    iget p1, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->writtenBytes:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->writtenBytes:I

    return-void
.end method

.method public write([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->write([B)V

    .line 57
    iget v0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->writtenBytes:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->writtenBytes:I

    return-void
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->write([BII)V

    .line 63
    iget p1, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->writtenBytes:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->writtenBytes:I

    return-void
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->getBuffer()[B

    move-result-object v0

    .line 34
    iget-object v1, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {v1}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->getCount()I

    move-result v1

    .line 35
    iget-object v2, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {v2}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->resetBuffer()V

    .line 36
    iget-object v2, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->output:Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;

    invoke-virtual {v2}, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream$NakedBufferedOutputStream;->close()V

    .line 39
    iget v2, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->writtenBytes:I

    if-eq v1, v2, :cond_0

    .line 40
    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->backingFile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 41
    invoke-static {v2, p1}, Lorg/jf/util/io/ByteStreams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 42
    iget-object p0, p0, Lorg/jf/dexlib2/writer/io/FileDeferredOutputStream;->backingFile:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_0
    const/4 p0, 0x0

    .line 45
    invoke-virtual {p1, v0, p0, v1}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
