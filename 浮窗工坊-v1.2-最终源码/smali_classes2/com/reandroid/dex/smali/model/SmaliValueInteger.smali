.class public Lcom/reandroid/dex/smali/model/SmaliValueInteger;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.source "SmaliValueInteger.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private value:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

    .line 37
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->value:I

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

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Ljava/lang/Integer;
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getNumber()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getValue()I
    .locals 0

    .line 41
    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->value:I

    return p0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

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

    .line 75
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->INT:Lcom/reandroid/dex/value/DexValueType;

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

    .line 84
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 88
    :try_start_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readStringForNumber()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x78

    .line 89
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    .line 90
    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->parseHexInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 92
    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void

    .line 95
    :catch_0
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 96
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Invalid hex integer"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 70
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void
.end method

.method public setNumber(Ljava/lang/Integer;)V
    .locals 0

    .line 53
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 28
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setNumber(Ljava/lang/Integer;)V

    return-void
.end method

.method public setValue(I)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->value:I

    return-void
.end method
