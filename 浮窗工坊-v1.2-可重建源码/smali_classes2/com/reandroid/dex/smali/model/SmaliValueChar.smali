.class public Lcom/reandroid/dex/smali/model/SmaliValueChar;
.super Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.source "SmaliValueChar.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private value:C


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;-><init>()V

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

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->getValue()C

    move-result p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/common/DexUtils;->appendSingleQuotedChar(Ljava/lang/Appendable;C)V

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->getValue()C

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getNumber()Ljava/lang/Integer;
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->getValue()C

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNumber()Ljava/lang/Number;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->getNumber()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getValue()C
    .locals 0

    .line 58
    iget-char p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueChar;->value:C

    return p0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->getValue()C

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
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->CHAR:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 84
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v0

    const/16 v1, 0x27

    if-ne v0, v1, :cond_7

    .line 88
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v0

    const/16 v2, 0x5c

    if-ne v0, v2, :cond_5

    .line 90
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v0

    const/16 v2, 0x75

    if-ne v0, v2, :cond_0

    const/4 v0, 0x4

    .line 93
    :try_start_0
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->parseHex(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-char v0, v0

    goto :goto_0

    :catch_0
    const/4 p0, -0x4

    .line 96
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 97
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Invalid four-char hex encoded char"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    :cond_0
    const/16 v2, 0x62

    if-eq v0, v2, :cond_4

    const/16 v2, 0x66

    if-eq v0, v2, :cond_3

    const/16 v2, 0x6e

    if-eq v0, v2, :cond_2

    const/16 v2, 0x72

    if-eq v0, v2, :cond_1

    const/16 v2, 0x74

    if-ne v0, v2, :cond_5

    const/16 v0, 0x9

    goto :goto_0

    :cond_1
    const/16 v0, 0xd

    goto :goto_0

    :cond_2
    const/16 v0, 0xa

    goto :goto_0

    :cond_3
    const/16 v0, 0xc

    goto :goto_0

    :cond_4
    const/16 v0, 0x8

    .line 119
    :cond_5
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->setValue(C)V

    .line 120
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result p0

    if-ne p0, v1, :cond_6

    return-void

    :cond_6
    const/4 p0, -0x2

    .line 121
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 122
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Missing end \"\'\""

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    :cond_7
    const/4 p0, -0x1

    .line 85
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 86
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Missing start \"\'\""

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 70
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->setValue(C)V

    return-void
.end method

.method public setNumber(Ljava/lang/Integer;)V
    .locals 0

    .line 43
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-char p1, p1

    .line 44
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->setValue(C)V

    return-void
.end method

.method public bridge synthetic setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 29
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->setNumber(Ljava/lang/Integer;)V

    return-void
.end method

.method public setValue(C)V
    .locals 0

    .line 61
    iput-char p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueChar;->value:C

    return-void
.end method
