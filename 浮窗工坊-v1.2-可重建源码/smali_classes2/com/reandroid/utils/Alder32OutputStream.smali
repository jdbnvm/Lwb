.class public Lcom/reandroid/utils/Alder32OutputStream;
.super Ljava/io/OutputStream;
.source "Alder32OutputStream.java"


# instance fields
.field private final alder32:Lcom/reandroid/utils/ALDER32;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 27
    new-instance v0, Lcom/reandroid/utils/ALDER32;

    invoke-direct {v0}, Lcom/reandroid/utils/ALDER32;-><init>()V

    iput-object v0, p0, Lcom/reandroid/utils/Alder32OutputStream;->alder32:Lcom/reandroid/utils/ALDER32;

    return-void
.end method


# virtual methods
.method public getValue()J
    .locals 2

    .line 31
    iget-object p0, p0, Lcom/reandroid/utils/Alder32OutputStream;->alder32:Lcom/reandroid/utils/ALDER32;

    invoke-virtual {p0}, Lcom/reandroid/utils/ALDER32;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public reset()V
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/reandroid/utils/Alder32OutputStream;->alder32:Lcom/reandroid/utils/ALDER32;

    invoke-virtual {p0}, Lcom/reandroid/utils/ALDER32;->reset()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/utils/Alder32OutputStream;->alder32:Lcom/reandroid/utils/ALDER32;

    invoke-virtual {p0}, Lcom/reandroid/utils/ALDER32;->toString()Ljava/lang/String;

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

    .line 38
    iget-object p0, p0, Lcom/reandroid/utils/Alder32OutputStream;->alder32:Lcom/reandroid/utils/ALDER32;

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ALDER32;->update(B)V

    return-void
.end method

.method public write([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object p0, p0, Lcom/reandroid/utils/Alder32OutputStream;->alder32:Lcom/reandroid/utils/ALDER32;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ALDER32;->update([B)V

    return-void
.end method

.method public write([BII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object p0, p0, Lcom/reandroid/utils/Alder32OutputStream;->alder32:Lcom/reandroid/utils/ALDER32;

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/utils/ALDER32;->update([BII)V

    return-void
.end method
