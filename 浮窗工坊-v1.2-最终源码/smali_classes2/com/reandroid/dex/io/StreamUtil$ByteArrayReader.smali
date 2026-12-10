.class Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;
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
    name = "ByteArrayReader"
.end annotation


# instance fields
.field private final bytes:[B

.field private index:I

.field private final offset:I


# direct methods
.method constructor <init>([BI)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;->bytes:[B

    .line 59
    iput p2, p0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;->offset:I

    return-void
.end method


# virtual methods
.method public count()I
    .locals 0

    .line 69
    iget p0, p0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;->index:I

    return p0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;->bytes:[B

    iget v1, p0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;->offset:I

    iget v2, p0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;->index:I

    add-int/2addr v1, v2

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v2, v2, 0x1

    .line 64
    iput v2, p0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;->index:I

    return v0
.end method
