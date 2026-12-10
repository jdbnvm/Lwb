.class public Lcom/reandroid/dex/io/StreamUtil;
.super Ljava/lang/Object;
.source "StreamUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;,
        Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createByteReader(Ljava/io/InputStream;)Lcom/reandroid/dex/io/ByteReader;
    .locals 1

    .line 30
    new-instance v0, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/io/StreamUtil$ByteInputStreamReader;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static createByteReader([B)Lcom/reandroid/dex/io/ByteReader;
    .locals 2

    .line 27
    new-instance v0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;-><init>([BI)V

    return-object v0
.end method

.method public static createByteReader([BI)Lcom/reandroid/dex/io/ByteReader;
    .locals 1

    .line 24
    new-instance v0, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/io/StreamUtil$ByteArrayReader;-><init>([BI)V

    return-object v0
.end method
