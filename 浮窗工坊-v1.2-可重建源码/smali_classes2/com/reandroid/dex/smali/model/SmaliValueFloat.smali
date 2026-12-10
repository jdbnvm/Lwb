.class public Lcom/reandroid/dex/smali/model/SmaliValueFloat;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.source "SmaliValueFloat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAN:[B

.field public static final NEGATIVE_INFINITY:[B

.field public static final POSITIVE_INFINITY:[B


# instance fields
.field private value:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x9

    .line 105
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->POSITIVE_INFINITY:[B

    const/16 v0, 0xa

    .line 106
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->NEGATIVE_INFINITY:[B

    const/4 v0, 0x4

    .line 107
    new-array v0, v0, [B

    fill-array-data v0, :array_2

    sput-object v0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->NAN:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x49t
        0x6et
        0x66t
        0x69t
        0x6et
        0x69t
        0x74t
        0x79t
        0x66t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x2dt
        0x49t
        0x6et
        0x66t
        0x69t
        0x6et
        0x69t
        0x74t
        0x79t
        0x66t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x4et
        0x61t
        0x4et
        0x66t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>(F)V

    return-void
.end method

.method public constructor <init>(F)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

    .line 35
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->value:F

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->getValue()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(F)V

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->getValue()F

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(F)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Ljava/lang/Float;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->getValue()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->getNumber()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public getValue()F
    .locals 0

    .line 39
    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->value:F

    return p0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->getValue()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 73
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->FLOAT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 83
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 86
    :try_start_0
    sget-object v1, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->POSITIVE_INFINITY:[B

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 87
    array-length v1, v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    const/high16 p1, 0x7f800000    # Float.POSITIVE_INFINITY

    goto :goto_0

    .line 89
    :cond_0
    sget-object v1, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->NEGATIVE_INFINITY:[B

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 90
    array-length v1, v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    const/high16 p1, -0x800000    # Float.NEGATIVE_INFINITY

    goto :goto_0

    .line 92
    :cond_1
    sget-object v1, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->NAN:[B

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 93
    array-length v1, v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    const/high16 p1, 0x7fc00000    # Float.NaN

    goto :goto_0

    .line 96
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readStringForNumber()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->setValue(F)V

    return-void

    :catch_0
    move-exception p0

    .line 99
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 100
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-virtual {p0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 68
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->setValue(F)V

    return-void
.end method

.method public setNumber(Ljava/lang/Float;)V
    .locals 0

    .line 51
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->setValue(F)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 27
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->setNumber(Ljava/lang/Float;)V

    return-void
.end method

.method public setValue(F)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;->value:F

    return-void
.end method
