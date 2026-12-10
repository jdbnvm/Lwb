.class public Lcom/reandroid/utils/ALDER32;
.super Lcom/reandroid/utils/Checksum;
.source "ALDER32.java"


# static fields
.field private static final MOD_ADLER:I = 0xfff1


# instance fields
.field private a:I

.field private b:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Lcom/reandroid/utils/Checksum;-><init>()V

    const/4 v0, 0x1

    .line 27
    iput v0, p0, Lcom/reandroid/utils/ALDER32;->a:I

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/reandroid/utils/ALDER32;->b:I

    return-void
.end method


# virtual methods
.method public getValue()J
    .locals 4

    .line 50
    iget v0, p0, Lcom/reandroid/utils/ALDER32;->b:I

    shl-int/lit8 v0, v0, 0x10

    iget p0, p0, Lcom/reandroid/utils/ALDER32;->a:I

    or-int/2addr v0, p0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x1

    .line 56
    iput v0, p0, Lcom/reandroid/utils/ALDER32;->a:I

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/reandroid/utils/ALDER32;->b:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/utils/ALDER32;->getValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/utils/HexUtil;->toHex8(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update([BII)V
    .locals 3

    if-eqz p3, :cond_1

    .line 35
    iget v0, p0, Lcom/reandroid/utils/ALDER32;->a:I

    .line 36
    iget v1, p0, Lcom/reandroid/utils/ALDER32;->b:I

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    .line 39
    aget-byte v2, p1, p2

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v0, v2

    const v2, 0xfff1

    .line 40
    rem-int/2addr v0, v2

    add-int/2addr v1, v0

    .line 41
    rem-int/2addr v1, v2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 43
    :cond_0
    iput v0, p0, Lcom/reandroid/utils/ALDER32;->a:I

    .line 44
    iput v1, p0, Lcom/reandroid/utils/ALDER32;->b:I

    :cond_1
    return-void
.end method
