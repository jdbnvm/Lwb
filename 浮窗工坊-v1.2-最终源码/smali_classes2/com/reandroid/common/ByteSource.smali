.class public interface abstract Lcom/reandroid/common/ByteSource;
.super Ljava/lang/Object;
.source "ByteSource.java"


# direct methods
.method public static of([B)Lcom/reandroid/common/ByteSource;
    .locals 2

    const/4 v0, 0x0

    .line 40
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/common/ByteSource;->of([BII)Lcom/reandroid/common/ByteSource;

    move-result-object p0

    return-object p0
.end method

.method public static of([BII)Lcom/reandroid/common/ByteSource;
    .locals 1

    .line 43
    new-instance v0, Lcom/reandroid/common/ByteSource$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/common/ByteSource$1;-><init>([BII)V

    return-object v0
.end method


# virtual methods
.method public indexOf(IB)I
    .locals 3

    .line 25
    invoke-interface {p0}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    :goto_0
    if-ge p1, v0, :cond_2

    .line 28
    invoke-interface {p0, p1}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v2

    if-ne p2, v2, :cond_0

    return p1

    :cond_0
    if-ne p1, v1, :cond_1

    .line 32
    invoke-interface {p0}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public abstract length()I
.end method

.method public abstract read(I)B
.end method

.method public abstract read(I[BII)V
.end method
