.class public abstract Lcom/reandroid/arsc/coder/CoderColor;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderColor.java"


# instance fields
.field private final decodedStringLength:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/Coder;-><init>()V

    .line 21
    iput p1, p0, Lcom/reandroid/arsc/coder/CoderColor;->decodedStringLength:I

    return-void
.end method

.method private static byteToHex(I)C
    .locals 1

    and-int/lit8 p0, p0, 0xf

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    add-int/lit8 p0, p0, 0x30

    :goto_0
    int-to-char p0, p0

    return p0

    :cond_0
    add-int/lit8 p0, p0, 0x57

    goto :goto_0
.end method

.method private encode([I)I
    .locals 5

    .line 38
    array-length p0, p1

    const/4 v0, 0x1

    sub-int/2addr p0, v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-lt p0, v1, :cond_0

    move v0, v2

    .line 40
    :cond_0
    rem-int/lit8 v1, p0, 0x4

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/high16 v1, -0x1000000

    :goto_0
    if-ltz p0, :cond_3

    .line 49
    aget v3, p1, p0

    shl-int v4, v3, v2

    or-int/2addr v1, v4

    add-int/lit8 v4, v2, 0x4

    if-eqz v0, :cond_2

    shl-int/2addr v3, v4

    or-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x8

    goto :goto_1

    :cond_2
    move v2, v4

    :goto_1
    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static hexToIntegers(Ljava/lang/String;)[I
    .locals 6

    .line 83
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    .line 84
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v0, 0x0

    .line 85
    aget-char v0, p0, v0

    const/16 v1, 0x23

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    .line 88
    :cond_0
    array-length v0, p0

    .line 89
    new-array v1, v0, [I

    const/4 v3, 0x1

    :goto_0
    if-ge v3, v0, :cond_3

    .line 91
    aget-char v4, p0, v3

    const/16 v5, 0x30

    if-lt v4, v5, :cond_1

    const/16 v5, 0x39

    if-gt v4, v5, :cond_1

    add-int/lit8 v4, v4, -0x30

    goto :goto_1

    :cond_1
    const/16 v5, 0x41

    if-lt v4, v5, :cond_2

    const/16 v5, 0x46

    if-gt v4, v5, :cond_2

    add-int/lit8 v4, v4, -0x37

    .line 100
    :goto_1
    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v2

    :cond_3
    return-object v1
.end method


# virtual methods
.method canStartWith(C)Z
    .locals 0

    const/16 p0, 0x23

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public decode(I)Ljava/lang/String;
    .locals 3

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    iget p0, p0, Lcom/reandroid/arsc/coder/CoderColor;->decodedStringLength:I

    add-int/lit8 p0, p0, -0x2

    const/4 v1, 0x5

    if-ge p0, v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    mul-int/2addr p0, v1

    :goto_1
    if-ltz p0, :cond_1

    shr-int v2, p1, p0

    .line 72
    invoke-static {v2}, Lcom/reandroid/arsc/coder/CoderColor;->byteToHex(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sub-int/2addr p0, v1

    goto :goto_1

    .line 75
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    .line 26
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/reandroid/arsc/coder/CoderColor;->decodedStringLength:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    .line 29
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderColor;->hexToIntegers(Ljava/lang/String;)[I

    move-result-object p1

    if-nez p1, :cond_1

    return-object v2

    .line 33
    :cond_1
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderColor;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    .line 35
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/CoderColor;->encode([I)I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method
