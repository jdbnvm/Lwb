.class public Lcom/reandroid/dex/dexopt/HotMethodRegion;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "HotMethodRegion.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/dexopt/HotMethodRegion;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/dexopt/HotMethodRegion;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final diffWithLastMethodDexIndex:Lcom/reandroid/arsc/item/IntegerReference;

.field private idx:I

.field private final inlineCacheList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/dexopt/InlineCache;",
            ">;"
        }
    .end annotation
.end field

.field private invalid:Z

.field private methodKey:Lcom/reandroid/dex/key/MethodKey;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 153
    new-instance v0, Lcom/reandroid/dex/dexopt/HotMethodRegion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/HotMethodRegion$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x3

    .line 47
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 48
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->diffWithLastMethodDexIndex:Lcom/reandroid/arsc/item/IntegerReference;

    .line 49
    new-instance v1, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 50
    new-instance v2, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object v3, Lcom/reandroid/dex/dexopt/InlineCache;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v2, v3, v1}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v2, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    const/4 v3, -0x1

    .line 51
    iput v3, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->idx:I

    const/4 v3, 0x0

    .line 53
    check-cast v0, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v3, v0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 54
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 55
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/dexopt/HotMethodRegion;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 117
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getIdx()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getIdx()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 36
    check-cast p1, Lcom/reandroid/dex/dexopt/HotMethodRegion;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->compareTo(Lcom/reandroid/dex/dexopt/HotMethodRegion;)I

    move-result p0

    return p0
.end method

.method public diffWithLastMethodDexIndex()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->diffWithLastMethodDexIndex:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 36
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 136
    const-string v0, "invalid"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->invalid:Z

    .line 137
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->setIdx(I)V

    .line 138
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/MethodKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 139
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    const-string v0, "inline_caches"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->fromJsonArray(Lcom/reandroid/arsc/container/BlockList;Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/dexopt/InlineCache;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/InlineCache;

    return-object p0
.end method

.method public getIdx()I
    .locals 0

    .line 66
    iget p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->idx:I

    return p0
.end method

.method public getKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->methodKey:Lcom/reandroid/dex/key/MethodKey;

    return-object p0
.end method

.method public isInvalid()Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->invalid:Z

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/dexopt/InlineCache;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 91
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getIdx()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/model/DexFile;->getItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/MethodId;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->setKey(Lcom/reandroid/dex/key/Key;)V

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->invalid:Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->invalid:Z

    .line 98
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->linkAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-void
.end method

.method public setIdx(I)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->idx:I

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 62
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    iput-object p1, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->methodKey:Lcom/reandroid/dex/key/MethodKey;

    return-void
.end method

.method public size()I
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 122
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->isInvalid()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 124
    const-string v1, "invalid"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 126
    :cond_0
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getIdx()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 129
    const-string v2, "key"

    invoke-virtual {v1}, Lcom/reandroid/dex/key/MethodKey;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 131
    :cond_1
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    invoke-static {p0}, Lcom/reandroid/arsc/container/BlockList;->toJsonArray(Lcom/reandroid/arsc/container/BlockList;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "inline_caches"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getIdx()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "], inlineCacheList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 147
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HotMethodRegion{diffWithLastMethodDexIndex="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->diffWithLastMethodDexIndex:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", inlineCacheList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->inlineCacheList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 102
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/model/DexFile;->getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/MethodId;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->getIdx()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->setIdx(I)V

    const/4 v0, 0x0

    .line 105
    iput-boolean v0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->invalid:Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 107
    iput-boolean v0, p0, Lcom/reandroid/dex/dexopt/HotMethodRegion;->invalid:Z

    .line 109
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/HotMethodRegion;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->updateAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-void
.end method
