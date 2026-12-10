.class public final enum Lcom/reandroid/arsc/coder/ComplexUtil$Radix;
.super Ljava/lang/Enum;
.source "ComplexUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/coder/ComplexUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Radix"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/coder/ComplexUtil$Radix;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

.field public static final enum RADIX_0p23:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

.field public static final enum RADIX_16p7:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

.field public static final enum RADIX_23p0:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

.field public static final enum RADIX_8p15:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;


# instance fields
.field private final flag:I

.field private final multiplier:F

.field private final shift:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 60
    new-instance v0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    const/16 v4, 0x17

    const/high16 v5, 0x3b800000    # 0.00390625f

    const-string v1, "RADIX_23p0"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_23p0:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    .line 61
    new-instance v1, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    const/16 v5, 0x10

    const/high16 v6, 0x38000000

    const-string v2, "RADIX_16p7"

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v6}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;-><init>(Ljava/lang/String;IIIF)V

    sput-object v1, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_16p7:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    .line 62
    new-instance v2, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    const/16 v6, 0x8

    const/high16 v7, 0x34000000

    const-string v3, "RADIX_8p15"

    const/4 v4, 0x2

    const/4 v5, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;-><init>(Ljava/lang/String;IIIF)V

    sput-object v2, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_8p15:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    .line 63
    new-instance v3, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    const/4 v7, 0x0

    const/high16 v8, 0x30000000

    const-string v4, "RADIX_0p23"

    const/4 v5, 0x3

    const/4 v6, 0x3

    invoke-direct/range {v3 .. v8}, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;-><init>(Ljava/lang/String;IIIF)V

    sput-object v3, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_0p23:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    .line 59
    filled-new-array {v0, v1, v2, v3}, [Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->$VALUES:[Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIF)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 69
    iput p3, p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->flag:I

    .line 70
    iput p4, p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->shift:I

    .line 71
    iput p5, p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->multiplier:F

    return-void
.end method

.method public static forFlag(I)Lcom/reandroid/arsc/coder/ComplexUtil$Radix;
    .locals 3

    if-nez p0, :cond_0

    .line 99
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_23p0:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 102
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_16p7:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    .line 105
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_8p15:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    :cond_2
    const/4 v0, 0x3

    if-ne p0, v0, :cond_3

    .line 108
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_0p23:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    .line 110
    :cond_3
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown radix flag = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getRadix(J)Lcom/reandroid/arsc/coder/ComplexUtil$Radix;
    .locals 4

    const-wide/32 v0, 0x7fffff

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 114
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_23p0:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    :cond_0
    const-wide/32 v0, -0x800000

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 117
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_0p23:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    :cond_1
    const-wide/32 v0, -0x80000000

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 120
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_8p15:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    :cond_2
    const-wide v0, -0x8000000000L

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    .line 123
    sget-object p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->RADIX_16p7:Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0

    .line 125
    :cond_3
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Radix bits out of range bits = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ComplexUtil$Radix;
    .locals 1

    .line 59
    const-class v0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/coder/ComplexUtil$Radix;
    .locals 1

    .line 59
    sget-object v0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->$VALUES:[Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/coder/ComplexUtil$Radix;

    return-object v0
.end method


# virtual methods
.method public formatFloat(ZF)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    neg-float p2, p2

    .line 79
    :cond_1
    iget p0, p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->flag:I

    shl-int/2addr p0, v2

    :goto_1
    if-ge v1, p0, :cond_2

    mul-int/lit8 v2, v2, 0xa

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    int-to-float p0, v2

    mul-float/2addr p2, p0

    float-to-int v1, p2

    int-to-float v2, v1

    sub-float/2addr p2, v2

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_3

    add-int/lit8 v1, v1, 0x1

    :cond_3
    int-to-float p2, v1

    div-float/2addr p2, p0

    if-eqz v0, :cond_4

    neg-float p2, p2

    :cond_4
    if-eqz p1, :cond_5

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float/2addr p2, p0

    .line 95
    :cond_5
    invoke-static {p2}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFlag()I
    .locals 0

    .line 128
    iget p0, p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->flag:I

    return p0
.end method

.method public getMultiplier()F
    .locals 0

    .line 134
    iget p0, p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->multiplier:F

    return p0
.end method

.method public getShift()I
    .locals 0

    .line 131
    iget p0, p0, Lcom/reandroid/arsc/coder/ComplexUtil$Radix;->shift:I

    return p0
.end method
