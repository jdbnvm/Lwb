.class public Lcom/reandroid/arsc/chunk/UnknownChunk;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "UnknownChunk.java"

# interfaces
.implements Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/HeaderBlock;",
        ">;",
        "Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;"
    }
.end annotation


# static fields
.field private static final INITIAL_CHUNK_TYPE:S


# instance fields
.field private final body:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 31
    new-instance v0, Lcom/reandroid/arsc/header/HeaderBlock;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 32
    new-instance v0, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/UnknownChunk;->body:Lcom/reandroid/arsc/item/ByteArray;

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 34
    invoke-virtual {p0, p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->setHeaderLoaded(Lcom/reandroid/arsc/header/HeaderBlock$HeaderLoaded;)V

    return-void
.end method


# virtual methods
.method checkInvalidChunk(Lcom/reandroid/arsc/header/HeaderBlock;)V
    .locals 0

    return-void
.end method

.method public getBody()Lcom/reandroid/arsc/item/ByteArray;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/UnknownChunk;->body:Lcom/reandroid/arsc/item/ByteArray;

    return-object p0
.end method

.method public getBytes()[B
    .locals 2

    .line 58
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/common/BytesOutputStream;-><init>(I)V

    .line 61
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->writeBytes(Ljava/io/OutputStream;)I

    .line 62
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method protected onChunkRefreshed()V
    .locals 0

    return-void
.end method

.method public onChunkSizeLoaded(II)V
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getBody()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object p0

    sub-int/2addr p2, p1

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void
.end method

.method public onChunkTypeLoaded(S)V
    .locals 0

    return-void
.end method

.method public onHeaderSizeLoaded(I)V
    .locals 0

    return-void
.end method

.method public readBytes(Ljava/io/File;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 69
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->readBytes(Ljava/io/InputStream;)I

    move-result p0

    .line 70
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return p0
.end method

.method public readBytes(Ljava/io/InputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;->readBytes(Ljava/io/InputStream;)I

    move-result v0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getBody()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/ByteArray;->readBytes(Ljava/io/InputStream;)I

    move-result p1

    add-int/2addr v0, p1

    .line 77
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->notifyBlockLoad()V

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " {Body="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getBody()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeBytes(Ljava/io/File;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 83
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 84
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Can not create directory: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 87
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 88
    invoke-super {p0, v0}, Lcom/reandroid/arsc/chunk/Chunk;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    .line 89
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return p0
.end method
