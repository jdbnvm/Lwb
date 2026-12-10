.class public Lcom/reandroid/arsc/chunk/SpecBlock;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "SpecBlock.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/chunk/SpecBlock$Flag;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/SpecHeader;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_flag:Ljava/lang/String; = "flag"

.field public static final NAME_spec:Ljava/lang/String; = "spec"

.field public static final NAME_spec_flags:Ljava/lang/String; = "spec_flags"


# instance fields
.field private final specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 31
    new-instance v0, Lcom/reandroid/arsc/header/SpecHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/SpecHeader;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/SpecHeader;

    .line 33
    new-instance v1, Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/SpecHeader;->getEntryCount()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/item/SpecFlagsArray;-><init>(Lcom/reandroid/arsc/item/IntegerItem;)V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/SpecBlock;->specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;

    .line 34
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/SpecBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/SpecBlock;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecFlagsArray()Lcom/reandroid/arsc/item/SpecFlagsArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->clear()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/SpecBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 1

    .line 112
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/SpecBlock;->setId(I)V

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecFlagsArray()Lcom/reandroid/arsc/item/SpecFlagsArray;

    move-result-object p0

    const-string v0, "spec_flags"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getEntryCount()I
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/SpecBlock;->specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result p0

    return p0
.end method

.method public getId()I
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/SpecHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/SpecHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->get()I

    move-result p0

    return p0
.end method

.method public getSpecFlag(I)Lcom/reandroid/arsc/item/SpecFlag;
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecFlagsArray()Lcom/reandroid/arsc/item/SpecFlagsArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->getFlag(I)Lcom/reandroid/arsc/item/SpecFlag;

    move-result-object p0

    return-object p0
.end method

.method public getSpecFlagsArray()Lcom/reandroid/arsc/item/SpecFlagsArray;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/SpecBlock;->specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;

    return-object p0
.end method

.method getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 1

    .line 70
    const-class v0, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/container/SpecTypePair;

    return-object p0
.end method

.method public getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeId()B
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/SpecHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/SpecHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result p0

    return p0
.end method

.method public listSpecFlags()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/SpecBlock;->specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/SpecBlock;)V
    .locals 0

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecFlagsArray()Lcom/reandroid/arsc/item/SpecFlagsArray;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecFlagsArray()Lcom/reandroid/arsc/item/SpecFlagsArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->merge(Lcom/reandroid/arsc/item/SpecFlagsArray;)V

    :cond_0
    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/SpecBlock;->specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void
.end method

.method public setEntryCount(I)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/SpecBlock;->specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->setSize(I)V

    .line 77
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/SpecBlock;->specFlagsArray:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->refresh()V

    return-void
.end method

.method public setId(I)V
    .locals 0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 56
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/SpecBlock;->setTypeId(B)V

    return-void
.end method

.method public setTypeId(B)V
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/SpecHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/SpecHeader;->getId()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/TypeBlockArray;->setTypeId(B)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 104
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 105
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecFlagsArray()Lcom/reandroid/arsc/item/SpecFlagsArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "spec_flags"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 93
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getTypeBlockArray()Lcom/reandroid/arsc/array/TypeBlockArray;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 96
    const-string v1, ", typesCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/TypeBlockArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 99
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
