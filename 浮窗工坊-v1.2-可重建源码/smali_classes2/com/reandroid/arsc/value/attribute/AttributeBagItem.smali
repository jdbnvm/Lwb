.class public Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
.super Ljava/lang/Object;
.source "AttributeBagItem.java"


# instance fields
.field private final mBagItem:Lcom/reandroid/arsc/value/ResValueMap;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    return-void
.end method

.method public static create(Ljava/util/List;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/ResValueMap;",
            ">;)[",
            "Lcom/reandroid/arsc/value/attribute/AttributeBagItem;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 147
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    .line 148
    new-array v2, v1, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    const/4 v3, 0x0

    move-object v4, v0

    :goto_0
    if-ge v3, v1, :cond_2

    .line 150
    new-instance v5, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-direct {v5, v6}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;-><init>(Lcom/reandroid/arsc/value/ResValueMap;)V

    .line 151
    aput-object v5, v2, v3

    if-nez v4, :cond_1

    .line 153
    sget-object v6, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {v5}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v7

    if-ne v6, v7, :cond_1

    move-object v4, v5

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    return-object v2

    :cond_3
    return-object v0
.end method

.method public static toString([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 105
    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->toString([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;Z)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 111
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    .line 115
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_6

    .line 118
    aget-object v5, p0, v3

    if-eqz v5, :cond_5

    if-eqz v4, :cond_2

    .line 123
    const-string v4, "|"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    if-eqz p1, :cond_3

    .line 127
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getNameOrHex()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 129
    :cond_3
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getName()Ljava/lang/String;

    move-result-object v4

    :goto_1
    if-nez v4, :cond_4

    return-object v0

    .line 134
    :cond_4
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    if-eqz v4, :cond_7

    .line 138
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    return-object v0
.end method


# virtual methods
.method public contains(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isFormats()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->matches(I)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getBagItem()Lcom/reandroid/arsc/value/ResValueMap;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->mBagItem:Lcom/reandroid/arsc/value/ResValueMap;

    return-object p0
.end method

.method public getData()I
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    return p0
.end method

.method public getDataFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isFormats()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->decodeValueTypes(I)[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isType()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 47
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->resolveName()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method

.method public getNameOrHex()Ljava/lang/String;
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownNameId(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getType()Lcom/reandroid/arsc/value/AttributeType;
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    return-object p0
.end method

.method public isEnum()Z
    .locals 1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isFormats()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 87
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->ENUM:Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->matches(I)Z

    move-result p0

    return p0
.end method

.method public isEqualType(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isFormats()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getMask()I

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public isFlag()Z
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isFormats()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 93
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->FLAG:Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->matches(I)Z

    move-result p0

    return p0
.end method

.method public isFormats()Z
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isType()Z
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v1

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getNameOrHex()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    const-string p0, "="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
