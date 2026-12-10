.class public interface abstract Lcom/reandroid/dex/ins/ConstNumberLong;
.super Ljava/lang/Object;
.source "ConstNumberLong.java"

# interfaces
.implements Lcom/reandroid/dex/ins/ConstNumber;
.implements Lcom/reandroid/arsc/item/LongReference;


# virtual methods
.method public get()I
    .locals 6

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/ins/ConstNumberLong;->getLong()J

    move-result-wide v0

    long-to-int p0, v0

    int-to-long v2, p0

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    cmp-long v0, v2, v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return p0
.end method

.method public abstract getLong()J
.end method

.method public set(I)V
    .locals 2

    int-to-long v0, p1

    .line 34
    invoke-interface {p0, v0, v1}, Lcom/reandroid/dex/ins/ConstNumberLong;->set(J)V

    return-void
.end method

.method public abstract set(J)V
.end method
