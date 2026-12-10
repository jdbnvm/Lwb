.class public Lcom/reandroid/dex/smali/model/SmaliValueInteger;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;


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

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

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

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Ljava/lang/Integer;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->getNumber()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getValue()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->value:I

    return p0
.end method

.method public getValueAsLong()J
    .locals 2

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

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    :try_start_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readStringForNumber()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x78

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->parseHexInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void

    :catch_0
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Invalid hex integer"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void
.end method

.method public setNumber(Ljava/lang/Integer;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setValue(I)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->setNumber(Ljava/lang/Integer;)V

    return-void
.end method

.method public setValue(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;->value:I

    return-void
.end method
