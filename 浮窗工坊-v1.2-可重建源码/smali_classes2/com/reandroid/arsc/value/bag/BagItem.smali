.class public abstract Lcom/reandroid/arsc/value/bag/BagItem;
.super Ljava/lang/Object;
.source "BagItem.java"


# instance fields
.field private final data:I

.field protected final mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

.field private final string:Lcom/reandroid/arsc/item/StringItem;

.field private final valueType:Lcom/reandroid/arsc/value/ValueType;


# direct methods
.method protected constructor <init>(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    const/4 p1, 0x0

    .line 33
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    .line 34
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    const/4 p1, 0x0

    .line 35
    iput p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->data:I

    return-void
.end method

.method protected constructor <init>(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    const/4 p1, 0x0

    .line 16
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    .line 17
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    const/4 p1, 0x0

    .line 18
    iput p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->data:I

    return-void
.end method

.method protected constructor <init>(Lcom/reandroid/arsc/value/ValueType;I)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    .line 26
    iput-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    .line 27
    iput-object p1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    .line 28
    iput p2, p0, Lcom/reandroid/arsc/value/bag/BagItem;->data:I

    return-void

    .line 23
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Use the string constructor instead"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public copyTo(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 3

    .line 56
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_2

    .line 59
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/pool/TableStringPool;

    .line 60
    iget-object v1, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    const-class v2, Lcom/reandroid/arsc/pool/TableStringPool;

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/item/StringItem;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 61
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void

    .line 63
    :cond_1
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/TableStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/TableString;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TableString;->getIndex()I

    move-result p0

    invoke-virtual {p1, v1, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void

    .line 66
    :cond_2
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    iget p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->data:I

    invoke-virtual {p1, v0, p0}, Lcom/reandroid/arsc/value/ResValueMap;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public getBagItem()Lcom/reandroid/arsc/value/ResValueMap;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    return-object p0
.end method

.method public getStringValue()Ljava/lang/String;
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_1

    .line 86
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getHtml()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 88
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Not a string"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getValue()I
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    return p0

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_1

    .line 49
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->string:Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p0

    return p0

    .line 51
    :cond_1
    iget p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->data:I

    return p0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    return-object p0

    .line 42
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/bag/BagItem;->valueType:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method

.method public hasReferenceValue()Z
    .locals 1

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/BagItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasStringValue()Z
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/bag/BagItem;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
