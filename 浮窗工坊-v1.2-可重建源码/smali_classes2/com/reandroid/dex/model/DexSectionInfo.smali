.class public Lcom/reandroid/dex/model/DexSectionInfo;
.super Ljava/lang/Object;
.source "DexSectionInfo.java"


# instance fields
.field private final dexLayout:Lcom/reandroid/dex/model/DexLayout;

.field private final mapItem:Lcom/reandroid/dex/sections/MapItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/sections/MapItem;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/dex/model/DexSectionInfo;->dexLayout:Lcom/reandroid/dex/model/DexLayout;

    .line 30
    iput-object p2, p0, Lcom/reandroid/dex/model/DexSectionInfo;->mapItem:Lcom/reandroid/dex/sections/MapItem;

    return-void
.end method

.method private getMapItem()Lcom/reandroid/dex/sections/MapItem;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/dex/model/DexSectionInfo;->mapItem:Lcom/reandroid/dex/sections/MapItem;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getMapItem()Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCountValue()I

    move-result p0

    return p0
.end method

.method public getDexLayout()Lcom/reandroid/dex/model/DexLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/reandroid/dex/model/DexSectionInfo;->dexLayout:Lcom/reandroid/dex/model/DexLayout;

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getMapItem()Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getIndex()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getType()I

    move-result p0

    const/4 v0, 0x1

    const-string v1, "UNKNOWN_"

    invoke-static {v1, p0, v0}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOffset()I
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getMapItem()Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getOffsetValue()I

    move-result p0

    return p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getMapItem()Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getType()I
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getMapItem()Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getType()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public print(Z)Ljava/lang/String;
    .locals 6

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getName()Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    .line 75
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 76
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x18

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    const/16 v5, 0x2d

    .line 78
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 80
    :cond_0
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    if-eqz p1, :cond_1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getCount()I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object v4

    move v5, v1

    goto :goto_1

    .line 87
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x6

    .line 90
    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v5, v4

    move v4, v3

    :goto_2
    if-ge v4, v5, :cond_2

    .line 93
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 95
    :cond_2
    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_3

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getOffset()I

    move-result p0

    invoke-static {p0, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0xa

    goto :goto_3

    .line 101
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getOffset()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    .line 104
    :goto_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr v1, p1

    :goto_4
    if-ge v3, v1, :cond_4

    .line 106
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 108
    :cond_4
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    .line 109
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 110
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 64
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 65
    const-string v1, "index"

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 66
    const-string v1, "name"

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 67
    const-string v1, "count"

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getCount()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 68
    const-string v1, "offset"

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getOffset()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 115
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexSectionInfo;->print(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
