.class public Lcom/reandroid/archive/writer/BufferFileInput;
.super Lcom/reandroid/archive/io/ZipFileInput;
.source "BufferFileInput.java"


# instance fields
.field private unlocked:Z


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/archive/io/ZipFileInput;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-super {p0}, Lcom/reandroid/archive/io/ZipFileInput;->close()V

    .line 44
    iget-boolean v0, p0, Lcom/reandroid/archive/writer/BufferFileInput;->unlocked:Z

    if-eqz v0, :cond_1

    .line 45
    invoke-super {p0}, Lcom/reandroid/archive/io/ZipFileInput;->getFile()Ljava/io/File;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 47
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/reandroid/archive/writer/BufferFileInput;->unlocked:Z

    :cond_1
    return-void
.end method

.method public getFileChannel()Ljava/nio/channels/FileChannel;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-boolean v0, p0, Lcom/reandroid/archive/writer/BufferFileInput;->unlocked:Z

    if-eqz v0, :cond_0

    .line 37
    invoke-super {p0}, Lcom/reandroid/archive/io/ZipFileInput;->getFileChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    return-object p0

    .line 39
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "File locked!"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public unlock()V
    .locals 1

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lcom/reandroid/archive/writer/BufferFileInput;->unlocked:Z

    return-void
.end method
