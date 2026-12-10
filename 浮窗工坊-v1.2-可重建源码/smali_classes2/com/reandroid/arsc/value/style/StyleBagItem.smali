.class public Lcom/reandroid/arsc/value/style/StyleBagItem;
.super Lcom/reandroid/arsc/value/bag/BagItem;
.source "StyleBagItem.java"


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/value/ResValueMap;)V

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/arsc/value/ValueType;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public static attribute(I)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 2

    .line 155
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method public static color(Ljava/lang/String;)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 1

    .line 164
    sget-object v0, Lcom/reandroid/arsc/coder/CommonType;->COLOR:Lcom/reandroid/arsc/coder/CommonType;

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/CommonType;->valueTypes()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    .line 165
    invoke-static {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->encoded(Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/value/style/StyleBagItem;

    move-result-object p0

    return-object p0
.end method

.method protected static copyOf(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 2

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 133
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 134
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-object v0

    .line 136
    :cond_0
    new-instance v1, Lcom/reandroid/arsc/value/style/StyleBagItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-direct {v1, v0, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v1
.end method

.method protected static create(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 121
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/value/ResValueMap;)V

    return-object v0
.end method

.method public static create(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 1

    if-eqz p0, :cond_0

    .line 125
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    .line 128
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createFloat(F)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 2

    .line 175
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method public static dimensionOrFraction(Ljava/lang/String;)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 4

    const/4 v0, 0x1

    .line 168
    new-array v1, v0, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->DIMENSION:Lcom/reandroid/arsc/value/ValueType;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p0, v1}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-nez v1, :cond_0

    .line 170
    new-array v0, v0, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->FRACTION:Lcom/reandroid/arsc/value/ValueType;

    aput-object v1, v0, v3

    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    .line 172
    :cond_0
    invoke-static {v1}, Lcom/reandroid/arsc/value/style/StyleBagItem;->encoded(Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/value/style/StyleBagItem;

    move-result-object p0

    return-object p0
.end method

.method public static encoded(Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    iget p0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->create(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/style/StyleBagItem;

    move-result-object p0

    return-object p0
.end method

.method public static enumOrFlag(Lcom/reandroid/arsc/value/attribute/AttributeBag;Ljava/lang/String;)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 0

    .line 178
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->encodeEnumOrFlagValue(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->encoded(Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/value/style/StyleBagItem;

    move-result-object p0

    return-object p0
.end method

.method public static integer(I)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 2

    .line 141
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method public static reference(I)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 2

    .line 152
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method public static string(Lcom/reandroid/arsc/item/TableString;)Lcom/reandroid/arsc/value/style/StyleBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 148
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/style/StyleBagItem;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-object v0
.end method


# virtual methods
.method public decodeAttributeValue(Lcom/reandroid/arsc/value/attribute/AttributeBag;)Ljava/lang/String;
    .locals 1

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->hasIntValue()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 83
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->decodeAttributeValue(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeEntry()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/reandroid/arsc/value/style/StyleBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 54
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/style/StyleBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public getFlagsOrEnum(Lcom/reandroid/arsc/value/attribute/AttributeBag;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->hasIntValue()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 89
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/reandroid/arsc/value/style/StyleBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 48
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/style/StyleBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValueMap;->decodeName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameId()I
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/reandroid/arsc/value/style/StyleBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 61
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/style/StyleBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    return p0
.end method

.method public getValueAsReference()Ljava/lang/String;
    .locals 3

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 74
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-eq v0, v1, :cond_0

    .line 75
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not REF ValueType="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 77
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->decodeValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAttributeValue()Z
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasIntValue()Z
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    .line 69
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<item name=\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 98
    const-string v1, "@0x"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getNameId()I

    move-result v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 100
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    const-string v1, "\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->hasStringValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getStringValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->hasReferenceValue()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->hasAttributeValue()Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    .line 107
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getValueAsReference()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_3

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/style/StyleBagItem;->getValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    .line 112
    :cond_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    const-string p0, "</item>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
