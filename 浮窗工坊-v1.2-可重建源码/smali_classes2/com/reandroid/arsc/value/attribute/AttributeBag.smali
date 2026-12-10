.class public Lcom/reandroid/arsc/value/attribute/AttributeBag;
.super Ljava/lang/Object;
.source "AttributeBag.java"


# static fields
.field public static final TYPE_ENUM:S = 0x1s

.field public static final TYPE_FLAG:S = 0x2s


# instance fields
.field private final mBagItems:[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;


# direct methods
.method public constructor <init>([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/reandroid/arsc/value/attribute/AttributeBag;->mBagItems:[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    return-void
.end method

.method private countNonNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)I
    .locals 3

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 196
    :cond_0
    array-length v0, p1

    move v1, p0

    :goto_0
    if-ge p0, v0, :cond_2

    .line 198
    aget-object v2, p1, p0

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static create(Lcom/reandroid/arsc/array/ResValueMapArray;)Lcom/reandroid/arsc/value/attribute/AttributeBag;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v1

    if-eqz v1, :cond_1

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->getChildes()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->create(Ljava/util/List;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 269
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/value/attribute/AttributeBag;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;-><init>([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)V

    :cond_1
    return-object v0
.end method

.method public static create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/attribute/AttributeBag;
    .locals 0

    if-eqz p0, :cond_0

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->create(Lcom/reandroid/arsc/array/ResValueMapArray;)Lcom/reandroid/arsc/value/attribute/AttributeBag;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private indexOf([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;I)I
    .locals 3

    const/4 p0, 0x0

    .line 155
    :goto_0
    array-length v0, p1

    const/4 v1, -0x1

    if-ge p0, v0, :cond_3

    .line 156
    aget-object v0, p1, p0

    if-eqz v0, :cond_1

    .line 160
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getData()I

    move-result v0

    if-eqz v0, :cond_1

    and-int v2, v0, p2

    if-ne v2, p2, :cond_0

    return v1

    :cond_0
    if-ne v2, v0, :cond_2

    :cond_1
    return p0

    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public static isAttribute(Lcom/reandroid/arsc/value/ResTableMapEntry;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 275
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->listResValueMap()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->create(Ljava/util/List;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private removeNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 4

    .line 175
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->countNonNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 179
    :cond_0
    new-array p0, p0, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    .line 181
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 183
    aget-object v3, p1, v1

    if-eqz v3, :cond_1

    .line 185
    aput-object v3, p0, v2

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method private searchEnumValue(I)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 4

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    .line 118
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 119
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isType()Z

    move-result v3

    if-nez v3, :cond_0

    .line 122
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getData()I

    move-result v3

    if-ne p1, v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private searchFlagValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 8

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    .line 132
    array-length v1, v0

    .line 133
    new-array v2, v1, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_2

    .line 135
    aget-object v5, v0, v4

    .line 136
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isType()Z

    move-result v6

    if-nez v6, :cond_1

    .line 139
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getData()I

    move-result v6

    and-int v7, p1, v6

    if-ne v7, v6, :cond_1

    if-ne p1, v6, :cond_0

    const/4 p0, 0x1

    .line 144
    new-array p0, p0, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    aput-object v5, p0, v3

    return-object p0

    .line 146
    :cond_0
    invoke-direct {p0, v2, v6}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->indexOf([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;I)I

    move-result v6

    if-ltz v6, :cond_1

    .line 148
    aput-object v5, v2, v6

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 151
    :cond_2
    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->removeNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public contains(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->contains(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p0

    return p0
.end method

.method public decodeAttributeValue(I)Ljava/lang/String;
    .locals 0

    .line 91
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    const/4 p1, 0x0

    .line 92
    invoke-static {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->toString([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->encodeEnumOrFlagValue(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 45
    invoke-static {p1, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_1

    return-object p1

    .line 50
    :cond_1
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isCompatible(Lcom/reandroid/arsc/value/ValueType;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 51
    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p0

    .line 53
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isEnumOrFlag()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 54
    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    const-string p1, "Invalid attribute enum/flag/value"

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 56
    :cond_3
    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Incompatible attribute value, expected formats "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    invoke-static {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->toString([Lcom/reandroid/arsc/value/AttributeDataFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public encodeEnumOrFlagValue(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isEnumOrFlag()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x1

    .line 63
    new-array v2, v1, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    sget-object v3, Lcom/reandroid/arsc/value/AttributeDataFormat;->INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 64
    invoke-static {p1, v2}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    .line 71
    :cond_0
    const-string v2, "[\\s|]+"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 72
    array-length v2, p1

    move v3, v4

    move v5, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v6, p1, v4

    .line 73
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 74
    invoke-virtual {p0, v6}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchByName(Ljava/lang/String;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v7

    if-nez v7, :cond_1

    .line 76
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_2

    return-object v0

    .line 81
    :cond_1
    invoke-virtual {v7}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v3

    or-int/2addr v5, v3

    move v3, v1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-nez v3, :cond_4

    return-object v0

    .line 87
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isFlag()Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    goto :goto_1

    :cond_5
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    .line 88
    :goto_1
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-direct {p1, p0, v5}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p1

    :cond_6
    return-object v0
.end method

.method public find(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 4

    .line 219
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 220
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v3

    if-ne v3, p1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 0

    .line 205
    iget-object p0, p0, Lcom/reandroid/arsc/value/attribute/AttributeBag;->mBagItems:[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    return-object p0
.end method

.method public getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 1

    .line 212
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->find(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 0

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getDataFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    return-object p0
.end method

.method public isCompatible(Lcom/reandroid/arsc/value/ValueType;)Z
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->contains([Lcom/reandroid/arsc/value/AttributeDataFormat;Lcom/reandroid/arsc/value/ValueType;)Z

    move-result p0

    return p0
.end method

.method public isEnum()Z
    .locals 0

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isEnum()Z

    move-result p0

    return p0
.end method

.method public isEnumOrFlag()Z
    .locals 1

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isFlag()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isEnum()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isEqualType(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isEqualType(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p0

    return p0
.end method

.method public isFlag()Z
    .locals 0

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isFlag()Z

    move-result p0

    return p0
.end method

.method public searchByName(Ljava/lang/String;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 4

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    .line 96
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 97
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isType()Z

    move-result v3

    if-nez v3, :cond_0

    .line 100
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getNameOrHex()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public searchValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 1

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isFlag()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 108
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchFlagValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    return-object p0

    .line 110
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchEnumValue(I)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    .line 112
    new-array p1, p1, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    const/4 v0, 0x0

    aput-object p0, p1, v0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecString()Lcom/reandroid/arsc/item/SpecString;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 245
    :cond_0
    array-length p0, v0

    .line 246
    const-string v2, ", childes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_1

    .line 248
    aget-object v3, v0, v2

    .line 249
    const-string v4, "\n    ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "]  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 252
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
