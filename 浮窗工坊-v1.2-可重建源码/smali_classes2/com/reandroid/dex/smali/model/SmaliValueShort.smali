.class public Lcom/reandroid/dex/smali/model/SmaliValueShort;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.source "SmaliValueShort.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
        "Ljava/lang/Short;",
        ">;"
    }
.end annotation


# instance fields
.field private value:S


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>(S)V

    return-void
.end method

.method public constructor <init>(S)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

    .line 37
    iput-short p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;->value:S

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
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->getValue()S

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(S)V

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->getValue()S

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(S)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->getNumber()Ljava/lang/Short;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Ljava/lang/Short;
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->getValue()S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0
.end method

.method public getValue()S
    .locals 0

    .line 41
    iget-short p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;->value:S

    return p0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->getValue()S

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
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->SHORT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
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

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->parseHexShort(Ljava/lang/String;)S

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->setValue(S)V

    return-void

    :catch_0
    move-exception p0

    .line 90
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 91
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-virtual {p0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 70
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->setValue(S)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 28
    check-cast p1, Ljava/lang/Short;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->setNumber(Ljava/lang/Short;)V

    return-void
.end method

.method public setNumber(Ljava/lang/Short;)V
    .locals 0

    .line 53
    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueShort;->setValue(S)V

    return-void
.end method

.method public setValue(S)V
    .locals 0

    .line 44
    iput-short p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;->value:S

    return-void
.end method
