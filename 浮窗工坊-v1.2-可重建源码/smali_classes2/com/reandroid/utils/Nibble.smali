.class public Lcom/reandroid/utils/Nibble;
.super Ljava/lang/Number;
.source "Nibble.java"


# static fields
.field public static final BYTES:I = 0x1

.field public static final MAX_VALUE:B = 0x7t

.field public static final MIN_VALUE:B = -0x8t

.field public static final SIZE:I = 0x4

.field private static final VALUES:[Lcom/reandroid/utils/Nibble;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x10

    .line 31
    new-array v1, v0, [Lcom/reandroid/utils/Nibble;

    .line 32
    sput-object v1, Lcom/reandroid/utils/Nibble;->VALUES:[Lcom/reandroid/utils/Nibble;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 34
    new-instance v3, Lcom/reandroid/utils/Nibble;

    add-int/lit8 v4, v2, -0x8

    invoke-direct {v3, v4}, Lcom/reandroid/utils/Nibble;-><init>(I)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    const/4 v0, -0x8

    if-lt p1, v0, :cond_0

    const/4 v0, 0x7

    if-gt p1, v0, :cond_0

    .line 42
    iput p1, p0, Lcom/reandroid/utils/Nibble;->value:I

    return-void

    .line 40
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Nibble value out of range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static toSigned(I)I
    .locals 1

    const/16 v0, 0x8

    if-ge p0, v0, :cond_0

    return p0

    :cond_0
    add-int/lit8 p0, p0, -0x10

    return p0
.end method

.method public static toUnsigned(I)I
    .locals 0

    if-ltz p0, :cond_0

    return p0

    :cond_0
    add-int/lit8 p0, p0, 0x10

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/utils/Nibble;
    .locals 1

    .line 95
    sget-object v0, Lcom/reandroid/utils/Nibble;->VALUES:[Lcom/reandroid/utils/Nibble;

    add-int/lit8 p0, p0, 0x8

    aget-object p0, v0, p0

    return-object p0
.end method


# virtual methods
.method public doubleValue()D
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/utils/Nibble;->intValue()I

    move-result p0

    int-to-double v0, p0

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 66
    :cond_0
    instance-of v1, p1, Ljava/lang/Number;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 69
    :cond_1
    check-cast p1, Ljava/lang/Number;

    .line 70
    iget p0, p0, Lcom/reandroid/utils/Nibble;->value:I

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public floatValue()F
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/utils/Nibble;->intValue()I

    move-result p0

    int-to-float p0, p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 75
    iget p0, p0, Lcom/reandroid/utils/Nibble;->value:I

    return p0
.end method

.method public intValue()I
    .locals 0

    .line 46
    iget p0, p0, Lcom/reandroid/utils/Nibble;->value:I

    return p0
.end method

.method public longValue()J
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/utils/Nibble;->intValue()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/utils/Nibble;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
