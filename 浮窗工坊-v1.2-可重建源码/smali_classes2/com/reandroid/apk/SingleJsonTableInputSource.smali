.class public Lcom/reandroid/apk/SingleJsonTableInputSource;
.super Lcom/reandroid/archive/BlockInputSource;
.source "SingleJsonTableInputSource.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/BlockInputSource<",
        "Lcom/reandroid/arsc/chunk/TableBlock;",
        ">;"
    }
.end annotation


# instance fields
.field private final inputSource:Lcom/reandroid/archive/InputSource;

.field private mCache:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/InputSource;)V
    .locals 2

    .line 34
    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    .line 35
    iput-object p1, p0, Lcom/reandroid/apk/SingleJsonTableInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    return-void
.end method

.method public static fromFile(Ljava/io/File;Ljava/io/File;)Lcom/reandroid/apk/SingleJsonTableInputSource;
    .locals 1

    .line 82
    invoke-static {p0, p1}, Lcom/reandroid/apk/ApkUtil;->jsonToArchiveResourcePath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 83
    new-instance v0, Lcom/reandroid/archive/FileInputSource;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 84
    new-instance p0, Lcom/reandroid/apk/SingleJsonTableInputSource;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/SingleJsonTableInputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getBlock()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/apk/SingleJsonTableInputSource;->getBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public getBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1

    .line 41
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/SingleJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 43
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getCrc()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    new-instance v0, Lcom/reandroid/utils/Crc32OutputStream;

    invoke-direct {v0}, Lcom/reandroid/utils/Crc32OutputStream;-><init>()V

    .line 63
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/SingleJsonTableInputSource;->write(Ljava/io/OutputStream;)J

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32OutputStream;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/apk/SingleJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->countBytes()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/reandroid/apk/SingleJsonTableInputSource;->mCache:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    return-object v0

    .line 70
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    .line 71
    iget-object v1, p0, Lcom/reandroid/apk/SingleJsonTableInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    invoke-virtual {v1}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    .line 73
    :try_start_0
    new-instance v2, Lcom/reandroid/json/JSONObject;

    invoke-direct {v2, v1}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/InputStream;)V

    .line 74
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V
    :try_end_0
    .catch Lcom/reandroid/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    iput-object v0, p0, Lcom/reandroid/apk/SingleJsonTableInputSource;->mCache:Lcom/reandroid/arsc/chunk/TableBlock;

    return-object v0

    :catch_0
    move-exception v0

    .line 76
    new-instance v1, Ljava/io/IOException;

    iget-object p0, p0, Lcom/reandroid/apk/SingleJsonTableInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/apk/SingleJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    .line 53
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getBytes()[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v0
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/apk/SingleJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method
