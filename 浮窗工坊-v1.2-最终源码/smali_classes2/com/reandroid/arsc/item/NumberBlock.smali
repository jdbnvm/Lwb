.class public Lcom/reandroid/arsc/item/NumberBlock;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "NumberBlock.java"

# interfaces
.implements Lcom/reandroid/arsc/item/LongReference;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method

.method private unsigned()J
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    .line 63
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/item/NumberBlock;->getUnsignedNumber([BII)J

    move-result-wide v0

    return-wide v0
.end method

.method private validate(IJ)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p2, v0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_2

    if-gez p0, :cond_0

    .line 70
    invoke-static {p1}, Lcom/reandroid/utils/NumberX;->minValueForWidth(I)J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_1

    :cond_0
    if-lez p0, :cond_3

    .line 71
    invoke-static {p1}, Lcom/reandroid/utils/NumberX;->maxValueForWidth(I)J

    move-result-wide v0

    cmp-long p0, p2, v0

    if-lez p0, :cond_3

    .line 72
    :cond_1
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Out of range for width = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", value = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 68
    :cond_2
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Width == 0 for value = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->getLong()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getLong()J
    .locals 3

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->width()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_0

    move v0, v1

    .line 32
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/item/NumberBlock;->unsigned()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/NumberX;->valueOfUnsigned(IJ)Lcom/reandroid/utils/NumberX;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public set(I)V
    .locals 2

    int-to-long v0, p1

    .line 47
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/NumberBlock;->set(J)V

    return-void
.end method

.method public set(J)V
    .locals 2

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->getBytesInternal()[B

    move-result-object v0

    .line 37
    array-length v1, v0

    .line 38
    invoke-direct {p0, v1, p1, p2}, Lcom/reandroid/arsc/item/NumberBlock;->validate(IJ)V

    const/4 p0, 0x0

    .line 39
    invoke-static {v0, p0, v1, p1, p2}, Lcom/reandroid/arsc/item/NumberBlock;->putNumber([BIIJ)V

    return-void
.end method

.method public toHexString()Ljava/lang/String;
    .locals 3

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->width()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->getLong()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/NumberX;->toHexString(IJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->toHexString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->countBytes()I

    move-result p0

    return p0
.end method

.method public width(I)V
    .locals 3

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->width()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberBlock;->getLong()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 58
    invoke-virtual {p0, p1, v2}, Lcom/reandroid/arsc/item/NumberBlock;->setBytesLength(IZ)V

    .line 59
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/NumberBlock;->set(J)V

    return-void
.end method
