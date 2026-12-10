.class public Lcom/reandroid/dex/smali/model/SmaliValueLong;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.source "SmaliValueLong.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field private value:J


# direct methods
.method public constructor <init>()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 33
    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

    .line 37
    iput-wide p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;->value:J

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

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->getValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(J)V

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->getValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(J)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Ljava/lang/Long;
    .locals 2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->getValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->getNumber()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public getValue()J
    .locals 2

    .line 41
    iget-wide v0, p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;->value:J

    return-wide v0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->getValue()J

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

    .line 75
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->LONG:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 5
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
    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->parseHexLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-lez v2, :cond_2

    .line 94
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x4c

    if-eq v3, v4, :cond_1

    const/16 v4, 0x6c

    if-ne v3, v4, :cond_2

    :cond_1
    const/4 v3, 0x0

    .line 96
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 99
    :cond_2
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->setValue(J)V

    return-void

    :catch_0
    move-exception p0

    .line 102
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 103
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-virtual {p0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 70
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->setValue(J)V

    return-void
.end method

.method public setNumber(Ljava/lang/Long;)V
    .locals 2

    .line 53
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->setValue(J)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 28
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueLong;->setNumber(Ljava/lang/Long;)V

    return-void
.end method

.method public setValue(J)V
    .locals 0

    .line 44
    iput-wide p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;->value:J

    return-void
.end method
