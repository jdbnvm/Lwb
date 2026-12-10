.class public Lcom/reandroid/utils/Crc32OutputStream;
.super Ljava/io/OutputStream;
.source "Crc32OutputStream.java"


# instance fields
.field private final crc32:Lcom/reandroid/utils/Crc32;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 28
    new-instance v0, Lcom/reandroid/utils/Crc32;

    invoke-direct {v0}, Lcom/reandroid/utils/Crc32;-><init>()V

    iput-object v0, p0, Lcom/reandroid/utils/Crc32OutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    return-void
.end method


# virtual methods
.method public getLength()J
    .locals 2

    .line 35
    iget-object p0, p0, Lcom/reandroid/utils/Crc32OutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    invoke-virtual {p0}, Lcom/reandroid/utils/Crc32;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public getValue()J
    .locals 2

    .line 32
    iget-object p0, p0, Lcom/reandroid/utils/Crc32OutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    invoke-virtual {p0}, Lcom/reandroid/utils/Crc32;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/utils/Crc32OutputStream;->getValue()J

    move-result-wide v0

    const/16 p0, 0x8

    const/4 v2, 0x0

    invoke-static {v2, v0, v1, p0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update([BII)V
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/utils/Crc32OutputStream;->write([BII)V

    return-void
.end method

.method public write(I)V
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/reandroid/utils/Crc32OutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/Crc32;->update(B)V

    return-void
.end method

.method public write([B)V
    .locals 2

    .line 44
    iget-object p0, p0, Lcom/reandroid/utils/Crc32OutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/utils/Crc32;->update([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/reandroid/utils/Crc32OutputStream;->crc32:Lcom/reandroid/utils/Crc32;

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/utils/Crc32;->update([BII)V

    return-void
.end method
