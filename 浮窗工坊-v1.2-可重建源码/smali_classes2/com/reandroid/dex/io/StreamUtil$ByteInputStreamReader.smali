.class Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;
.super Ljava/lang/Object;
.source "StreamUtil.java"

# interfaces
.implements Lcom/reandroid/dex/io/ByteReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/io/StreamUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ByteInputStreamReader"
.end annotation


# instance fields
.field private count:I

.field private final inputStream:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;->inputStream:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public count()I
    .locals 0

    .line 50
    iget p0, p0, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;->count:I

    return p0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 45
    iget v1, p0, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;->count:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;->count:I

    return v0

    .line 43
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Finished reading: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
