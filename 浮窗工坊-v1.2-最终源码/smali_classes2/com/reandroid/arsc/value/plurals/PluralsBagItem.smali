.class public Lcom/reandroid/arsc/value/plurals/PluralsBagItem;
.super Lcom/reandroid/arsc/value/bag/BagItem;
.source "PluralsBagItem.java"


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/value/ResValueMap;)V

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/arsc/value/ValueType;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method protected static copyOf(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;
    .locals 2

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 118
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 119
    new-instance v0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-object v0

    .line 121
    :cond_0
    new-instance v1, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-direct {v1, v0, p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v1
.end method

.method protected static create(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 113
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;-><init>(Lcom/reandroid/arsc/value/ResValueMap;)V

    return-object v0
.end method

.method private formattedRefValue()Ljava/lang/String;
    .locals 1

    .line 91
    const-string v0, "@0x"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getValue()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static reference(I)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;
    .locals 2

    .line 133
    new-instance v0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method public static string(Lcom/reandroid/arsc/item/TableString;)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-object v0
.end method


# virtual methods
.method public getQualityString(Lcom/reandroid/arsc/value/ResConfig;)Ljava/lang/String;
    .locals 3

    .line 52
    sget-object v0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem$1;->$SwitchMap$com$reandroid$arsc$value$ValueType:[I

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ValueType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_7

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    .line 57
    iget-object v0, p0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    return-object v1

    :cond_1
    if-nez p1, :cond_2

    .line 65
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    :cond_2
    if-eqz p1, :cond_3

    .line 70
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getValue()I

    move-result v2

    invoke-virtual {v0, v2, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveReferenceWithConfig(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;

    move-result-object p1

    .line 72
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    const/4 v0, 0x0

    .line 73
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    goto :goto_1

    :cond_3
    move-object p1, v1

    :goto_1
    if-nez p1, :cond_4

    return-object v1

    .line 80
    :cond_4
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 81
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_5

    .line 84
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not a STR reference: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->formattedRefValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 86
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not STR/REFERENCE ValueType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_7
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getStringValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getQuantity()Lcom/reandroid/arsc/value/AttributeType;
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 44
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeType;->isPlural()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<item quantity=\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getQuantity()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 99
    const-string v1, "\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->hasStringValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getStringValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 103
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->formattedRefValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    :goto_0
    const-string p0, "</item>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
