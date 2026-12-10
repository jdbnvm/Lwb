.class public Lcom/reandroid/utils/io/IOUtil;
.super Ljava/lang/Object;
.source "IOUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static close(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    instance-of v0, p0, Ljava/io/Closeable;

    if-eqz v0, :cond_0

    .line 116
    check-cast p0, Ljava/io/Closeable;

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    :cond_0
    return-void
.end method

.method public static closeQuietly(Ljava/lang/Object;)V
    .locals 1

    .line 120
    instance-of v0, p0, Ljava/io/Closeable;

    if-eqz v0, :cond_0

    .line 122
    :try_start_0
    check-cast p0, Ljava/io/Closeable;

    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static readFully(Ljava/io/File;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-static {p0, v0}, Lcom/reandroid/common/FileChannelInputStream;->read(Ljava/io/File;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static readFully(Ljava/io/InputStream;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x1

    .line 107
    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/io/IOUtil;->writeAll(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    .line 108
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static readUtf8(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/reandroid/utils/io/IOUtil;->readFully(Ljava/io/File;)[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public static readUtf8(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/reandroid/utils/io/IOUtil;->readFully(Ljava/io/InputStream;)[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public static shortPath(Ljava/io/File;I)Ljava/lang/String;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 112
    invoke-static {p0, p1}, Lcom/reandroid/utils/io/FileUtil;->shortPath(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static write([BIILjava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-static {p3}, Lcom/reandroid/utils/io/FileUtil;->toUniqueTmpName(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 55
    :try_start_0
    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    .line 56
    invoke-static {v0}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object v1

    .line 57
    invoke-virtual {v1, p0, p1, p2}, Ljava/io/OutputStream;->write([BII)V

    .line 58
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 59
    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    .line 60
    invoke-virtual {v0, p3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 62
    invoke-static {v1}, Lcom/reandroid/utils/io/IOUtil;->closeQuietly(Ljava/lang/Object;)V

    .line 63
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 64
    throw p0
.end method

.method public static write([BLjava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 49
    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Lcom/reandroid/utils/io/IOUtil;->write([BIILjava/io/File;)V

    return-void
.end method

.method public static writeAll(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->ensureParentDirectory(Ljava/io/File;)V

    .line 70
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->toTmpName(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 73
    :goto_0
    invoke-static {v0}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Lcom/reandroid/utils/io/IOUtil;->writeAll(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    .line 74
    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 75
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 76
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_1
    return-void
.end method

.method public static writeAll(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 80
    invoke-static {p0, p1, v0}, Lcom/reandroid/utils/io/IOUtil;->writeAll(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    return-void
.end method

.method public static writeAll(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0xfa000

    .line 87
    new-array v1, v0, [B

    .line 89
    :cond_0
    :goto_0
    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ltz v2, :cond_1

    .line 90
    invoke-virtual {p1, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 91
    array-length v3, v1

    if-ne v2, v3, :cond_0

    const v2, 0x9c4000

    if-ge v3, v2, :cond_0

    add-int/2addr v3, v0

    .line 94
    new-array v1, v3, [B

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 98
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 99
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_2
    return-void
.end method

.method public static writeUtf8(Ljava/lang/String;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 35
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->toTmpName(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 37
    :goto_0
    invoke-static {v0}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/reandroid/utils/io/IOUtil;->writeUtf8(Ljava/lang/String;Ljava/io/OutputStream;)V

    .line 38
    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 39
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 40
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_1
    return-void
.end method

.method public static writeUtf8(Ljava/lang/String;Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v0, 0x0

    .line 45
    array-length v1, p0

    invoke-virtual {p1, p0, v0, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 46
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method
