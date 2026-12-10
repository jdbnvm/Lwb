.class public Lcom/reandroid/arsc/coder/ComplexUtil;
.super Ljava/lang/Object;
.source "ComplexUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/coder/ComplexUtil$Radix;
    }
.end annotation


# static fields
.field private static final COMPLEX_MANTISSA_MASK:I = 0xffffff

.field private static final COMPLEX_MANTISSA_SHIFT:I = 0x8

.field private static final COMPLEX_RADIX_MASK:I = 0x3

.field private static final COMPLEX_RADIX_SHIFT:I = 0x4

.field private static final COMPLEX_UNIT_MASK:I = 0xf

.field private static final COMPLEX_UNIT_SHIFT:I = 0x0

.field private static final MANTISSA_MULT:F = 0.00390625f


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeComplex(ZI)Ljava/lang/String;
    .locals 3

    shr-int/lit8 v0, p1, 0x4

    and-int/lit8 v0, v0, 0x3

    .line 22
    invoke-static {v0}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->forFlag(I)Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    move-result-object v0

    and-int/lit16 v1, p1, -0x100

    int-to-float v1, v1

    .line 25
    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->getMultiplier()F

    move-result v2

    mul-float/2addr v1, v2

    and-int/lit8 p1, p1, 0xf

    if-eqz p0, :cond_0

    .line 30
    invoke-static {p1}, Lcom/reandroid/arsc/coder/UnitFraction;->valueOf(I)Lcom/reandroid/arsc/coder/UnitFraction;

    move-result-object p1

    goto :goto_0

    .line 32
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/coder/UnitDimension;->valueOf(I)Lcom/reandroid/arsc/coder/UnitDimension;

    move-result-object p1

    .line 34
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->formatFloat(ZF)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encodeComplex(FLcom/reandroid/arsc/coder/ComplexUnit;)I
    .locals 5

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    neg-float p0, p0

    .line 41
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/ComplexUnit;->isFraction()Z

    move-result v1

    if-eqz v1, :cond_2

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p0, v1

    :cond_2
    const/high16 v1, 0x4b000000    # 8388608.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr p0, v1

    float-to-long v1, p0

    .line 46
    invoke-static {v1, v2}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->getRadix(J)Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    move-result-object p0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->getShift()I

    move-result v3

    shr-long/2addr v1, v3

    const-wide/32 v3, 0xffffff

    and-long/2addr v1, v3

    long-to-int v1, v1

    if-eqz v0, :cond_3

    neg-int v0, v1

    const v1, 0xffffff

    and-int/2addr v1, v0

    .line 51
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->getFlag()I

    move-result p0

    shl-int/lit8 p0, p0, 0x4

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/ComplexUnit;->getFlag()I

    move-result p1

    or-int/2addr p0, p1

    return p0
.end method
