.class public Lcom/reandroid/arsc/item/IndirectLong;
.super Lcom/reandroid/arsc/item/IndirectItem;
.source "IndirectLong.java"

# interfaces
.implements Lcom/reandroid/arsc/item/LongReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/IndirectItem<",
        "Lcom/reandroid/arsc/item/BlockItem;",
        ">;",
        "Lcom/reandroid/arsc/item/LongReference;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BlockItem;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/item/IndirectItem;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getLong()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getLong()J
    .locals 2

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/base/Block;->getLong([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method public isNull()Z
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getBytesInternal()[B

    move-result-object v0

    array-length v0, v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getOffset()I

    move-result p0

    sub-int/2addr v0, p0

    const/16 p0, 0x8

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public set(I)V
    .locals 2

    int-to-long v0, p1

    .line 41
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/IndirectLong;->set(J)V

    return-void
.end method

.method public set(J)V
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getOffset()I

    move-result p0

    invoke-static {v0, p0, p1, p2}, Lcom/reandroid/arsc/base/Block;->putLong([BIJ)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    const-string p0, "NULL"

    return-object p0

    .line 51
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectLong;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
