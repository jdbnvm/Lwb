.class public abstract Lcom/reandroid/utils/Checksum;
.super Ljava/lang/Object;


# instance fields
.field private oneByte:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getValue()J
.end method

.method public abstract reset()V
.end method

.method public update(B)V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/utils/Checksum;->oneByte:[B

    const/4 v1, 0x1

    if-nez v0, :cond_0

    new-array v0, v1, [B

    iput-object v0, p0, Lcom/reandroid/utils/Checksum;->oneByte:[B

    :cond_0
    const/4 v2, 0x0

    aput-byte p1, v0, v2

    invoke-virtual {p0, v0, v2, v1}, Lcom/reandroid/utils/Checksum;->update([BII)V

    return-void
.end method

.method public update([B)V
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/utils/Checksum;->update([BII)V

    return-void
.end method

.method public abstract update([BII)V
.end method
