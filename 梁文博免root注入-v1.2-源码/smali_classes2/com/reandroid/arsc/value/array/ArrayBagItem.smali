.class public Lcom/reandroid/arsc/value/array/ArrayBagItem;
.super Lcom/reandroid/arsc/value/bag/BagItem;


# direct methods
.method private constructor <init>(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/value/ResValueMap;)V

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/arsc/value/ValueType;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/bag/BagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method protected static copyOf(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    new-instance v0, Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-object v0

    :cond_0
    new-instance v1, Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-direct {v1, v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v1
.end method

.method protected static create(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;-><init>(Lcom/reandroid/arsc/value/ResValueMap;)V

    return-object v0
.end method

.method public static create(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 1

    if-eqz p0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    new-instance v0, Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/value/array/ArrayBagItem;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static encoded(Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    iget p0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->create(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public static integer(I)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->create(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public static reference(I)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->create(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/array/ArrayBagItem;

    move-result-object p0

    return-object p0
.end method

.method public static string(Lcom/reandroid/arsc/item/TableString;)Lcom/reandroid/arsc/value/array/ArrayBagItem;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/array/ArrayBagItem;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<item>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->hasStringValue()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->getStringValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/array/ArrayBagItem;->getValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const-string p0, "</item>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
