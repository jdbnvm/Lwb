.class public Lcom/reandroid/utils/Sha1OutputStream;
.super Ljava/io/OutputStream;
.source "Sha1OutputStream.java"


# instance fields
.field private final sha1:Lcom/reandroid/utils/SHA1;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 27
    new-instance v0, Lcom/reandroid/utils/SHA1;

    invoke-direct {v0}, Lcom/reandroid/utils/SHA1;-><init>()V

    iput-object v0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    return-void
.end method


# virtual methods
.method public digest([BI)V
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/SHA1;->digest([BI)V

    return-void
.end method

.method public digest()[B
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    invoke-virtual {p0}, Lcom/reandroid/utils/SHA1;->digest()[B

    move-result-object p0

    return-object p0
.end method

.method public reset()V
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    invoke-virtual {p0}, Lcom/reandroid/utils/SHA1;->reset()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-object p0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/SHA1;->update(B)V

    return-void
.end method

.method public write([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object p0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/utils/SHA1;->update([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object p0, p0, Lcom/reandroid/utils/Sha1OutputStream;->sha1:Lcom/reandroid/utils/SHA1;

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/utils/SHA1;->update([BII)V

    return-void
.end method
