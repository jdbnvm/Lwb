.class public Lcom/reandroid/utils/collection/ArrayUtil;
.super Ljava/lang/Object;
.source "ArrayUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static areEqual([I[I)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 29
    array-length v2, p0

    .line 30
    array-length v3, p1

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    .line 34
    aget v4, p0, v3

    aget v5, p1, v3

    if-eq v4, v5, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    return v1
.end method

.method public static fill([BB)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 44
    array-length v1, p0

    invoke-static {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArrayUtil;->fill([BBII)V

    return-void
.end method

.method public static fill([BBII)V
    .locals 1

    if-eqz p0, :cond_0

    add-int/2addr p3, p2

    .line 50
    array-length v0, p0

    invoke-static {p3, v0}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p3

    :goto_0
    if-ge p2, p3, :cond_0

    .line 52
    aput-byte p1, p0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static fill([CC)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 59
    array-length v1, p0

    invoke-static {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArrayUtil;->fill([CCII)V

    return-void
.end method

.method public static fill([CCII)V
    .locals 1

    if-eqz p0, :cond_0

    add-int/2addr p3, p2

    .line 65
    array-length v0, p0

    invoke-static {p3, v0}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p3

    :goto_0
    if-ge p2, p3, :cond_0

    .line 67
    aput-char p1, p0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static fill([Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 74
    array-length v1, p0

    invoke-static {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArrayUtil;->fill([Ljava/lang/Object;Ljava/lang/Object;II)V

    return-void
.end method

.method public static fill([Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 80
    :cond_0
    array-length v0, p0

    sub-int/2addr v0, p2

    invoke-static {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/ArrayUtil;->fill([Ljava/lang/Object;Ljava/lang/Object;II)V

    return-void
.end method

.method public static fill([Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 1

    if-eqz p0, :cond_0

    add-int/2addr p3, p2

    .line 86
    array-length v0, p0

    invoke-static {p3, v0}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p3

    :goto_0
    if-ge p2, p3, :cond_0

    .line 88
    aput-object p1, p0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static reverse([Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 92
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/collection/ArrayUtil;->reverse([Ljava/lang/Object;II)V

    return-void
.end method

.method public static reverse([Ljava/lang/Object;II)V
    .locals 4

    add-int/2addr p2, p1

    .line 96
    div-int/lit8 v0, p2, 0x2

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, v0, :cond_0

    .line 99
    aget-object v1, p0, p1

    sub-int v2, p2, p1

    .line 101
    aget-object v3, p0, v2

    aput-object v3, p0, p1

    .line 102
    aput-object v1, p0, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
