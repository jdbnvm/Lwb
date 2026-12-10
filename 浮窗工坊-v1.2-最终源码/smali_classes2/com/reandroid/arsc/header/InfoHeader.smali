.class public Lcom/reandroid/arsc/header/InfoHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;
.source "InfoHeader.java"


# static fields
.field public static final INFO_MIN_SIZE:I = 0x8


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/InfoHeader;-><init>(S)V

    return-void
.end method

.method public constructor <init>(S)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(S)V

    return-void
.end method

.method public static read(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    new-instance v0, Lcom/reandroid/arsc/header/InfoHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/InfoHeader;-><init>()V

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/InfoHeader;->getMinimumSize()I

    move-result v2

    if-ge v1, v2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 73
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v1

    .line 74
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/header/InfoHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 75
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    return-object v0
.end method

.method public static readHeaderBlock(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    new-instance v0, Lcom/reandroid/arsc/header/InfoHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/InfoHeader;-><init>()V

    .line 58
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/header/InfoHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0
.end method

.method public static readHeaderBlock(Ljava/io/File;)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    .line 49
    invoke-static {p0, v0}, Lcom/reandroid/common/FileChannelInputStream;->read(Ljava/io/File;I)[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/header/InfoHeader;->readHeaderBlock([B)Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object p0

    return-object p0
.end method

.method public static readHeaderBlock(Ljava/io/InputStream;)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    new-instance v0, Lcom/reandroid/arsc/header/InfoHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/InfoHeader;-><init>()V

    .line 53
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/header/InfoHeader;->readBytes(Ljava/io/InputStream;)I

    return-object v0
.end method

.method public static readHeaderBlock([B)Lcom/reandroid/arsc/header/InfoHeader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    new-instance v0, Lcom/reandroid/arsc/io/BlockReader;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/io/BlockReader;-><init>([B)V

    .line 63
    new-instance p0, Lcom/reandroid/arsc/header/InfoHeader;

    invoke-direct {p0}, Lcom/reandroid/arsc/header/InfoHeader;-><init>()V

    .line 64
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/header/InfoHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object p0
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method

.method public getMinimumSize()I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method

.method initExtraBytes(Lcom/reandroid/arsc/item/ByteArray;I)V
    .locals 0

    return-void
.end method
