.class public Lcom/reandroid/dex/value/CharValue;
.super Lcom/reandroid/dex/value/PrimitiveValueBlock;
.source "CharValue.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->CHAR:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/value/PrimitiveValueBlock;-><init>(Lcom/reandroid/dex/value/DexValueType;)V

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

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/value/CharValue;->get()C

    move-result p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/common/DexUtils;->appendSingleQuotedChar(Ljava/lang/Appendable;C)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 61
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueChar;

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueChar;->getValue()C

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/CharValue;->set(C)V

    return-void
.end method

.method public get()C
    .locals 4

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/value/CharValue;->getUnsigned()J

    move-result-wide v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    long-to-int p0, v0

    int-to-char p0, p0

    return p0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 56
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/value/CharValue;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/value/CharValue;->get()C

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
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

    .line 42
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->CHAR:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public set(C)V
    .locals 2

    const v0, 0xffff

    and-int/2addr p1, v0

    int-to-long v0, p1

    .line 38
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/value/CharValue;->setUnsignedValue(J)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 51
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/CharValue;->set(C)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/value/CharValue;->get()C

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->quoteChar(C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
