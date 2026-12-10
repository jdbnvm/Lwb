.class public Lcom/reandroid/dex/smali/model/SmaliValueDouble;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.source "SmaliValueDouble.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
        "Ljava/lang/Double;",
        ">;"
    }
.end annotation


# instance fields
.field private value:D


# direct methods
.method public constructor <init>()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 32
    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>(D)V

    return-void
.end method

.method public constructor <init>(D)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

    .line 36
    iput-wide p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->value:D

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->getValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(D)V

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(D)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Ljava/lang/Double;
    .locals 2

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->getNumber()Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public getValue()D
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->value:D

    return-wide v0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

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

    .line 74
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->DOUBLE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 84
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 87
    :try_start_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readStringForNumber()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->setValue(D)V

    return-void

    :catch_0
    move-exception p0

    .line 89
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 90
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-virtual {p0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 69
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->setValue(D)V

    return-void
.end method

.method public setNumber(Ljava/lang/Double;)V
    .locals 2

    .line 52
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->setValue(D)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 27
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->setNumber(Ljava/lang/Double;)V

    return-void
.end method

.method public setValue(D)V
    .locals 0

    .line 43
    iput-wide p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;->value:D

    return-void
.end method
