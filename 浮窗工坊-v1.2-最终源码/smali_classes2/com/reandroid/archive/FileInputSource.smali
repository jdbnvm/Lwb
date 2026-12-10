.class public Lcom/reandroid/archive/FileInputSource;
.super Lcom/reandroid/archive/InputSource;
.source "FileInputSource.java"


# instance fields
.field private final file:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0, p2}, Lcom/reandroid/archive/InputSource;-><init>(Ljava/lang/String;)V

    .line 26
    iput-object p1, p0, Lcom/reandroid/archive/FileInputSource;->file:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public close(Ljava/io/InputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public getBytes(I)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/archive/FileInputSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/common/FileChannelInputStream;->read(Ljava/io/File;I)[B

    move-result-object p0

    return-object p0
.end method

.method public getFile()Ljava/io/File;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/archive/FileInputSource;->file:Ljava/io/File;

    return-object p0
.end method

.method public getLength()J
    .locals 2

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/archive/FileInputSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public openStream()Lcom/reandroid/common/FileChannelInputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    new-instance v0, Lcom/reandroid/common/FileChannelInputStream;

    iget-object p0, p0, Lcom/reandroid/archive/FileInputSource;->file:Ljava/io/File;

    invoke-direct {v0, p0}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public bridge synthetic openStream()Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/archive/FileInputSource;->openStream()Lcom/reandroid/common/FileChannelInputStream;

    move-result-object p0

    return-object p0
.end method
