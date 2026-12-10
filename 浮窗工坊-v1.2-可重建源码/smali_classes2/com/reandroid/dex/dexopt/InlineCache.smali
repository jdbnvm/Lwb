.class public Lcom/reandroid/dex/dexopt/InlineCache;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "InlineCache.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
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
            "Lcom/reandroid/dex/dexopt/InlineCache;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final dexPc:Lcom/reandroid/arsc/item/IntegerReference;

.field private final dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;

.field private final pcMapList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/dexopt/InlineCachePcMap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 126
    new-instance v0, Lcom/reandroid/dex/dexopt/InlineCache$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/InlineCache$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/dexopt/InlineCache;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    const/4 v0, 0x3

    .line 40
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 41
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->dexPc:Lcom/reandroid/arsc/item/IntegerReference;

    .line 42
    new-instance v1, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    .line 43
    iput-object v1, p0, Lcom/reandroid/dex/dexopt/InlineCache;->dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;

    .line 44
    new-instance v2, Lcom/reandroid/dex/dexopt/InlineCache$1;

    invoke-direct {v2, p0, v1}, Lcom/reandroid/dex/dexopt/InlineCache$1;-><init>(Lcom/reandroid/dex/dexopt/InlineCache;Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 63
    new-instance v3, Lcom/reandroid/dex/dexopt/SizedBlockList;

    sget-object v4, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v3, v2, v4}, Lcom/reandroid/dex/dexopt/SizedBlockList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    iput-object v3, p0, Lcom/reandroid/dex/dexopt/InlineCache;->pcMapList:Lcom/reandroid/arsc/container/BlockList;

    const/4 v2, 0x0

    .line 65
    check-cast v0, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v2, v0}, Lcom/reandroid/dex/dexopt/InlineCache;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 66
    check-cast v1, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/InlineCache;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 67
    invoke-virtual {p0, v0, v3}, Lcom/reandroid/dex/dexopt/InlineCache;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public dexPc()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->dexPc:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 32
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/InlineCache;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache;->dexPc()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    const-string v1, "pc"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 113
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/MethodEncodingType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/InlineCache;->setEncodingType(Lcom/reandroid/dex/dexopt/MethodEncodingType;)V

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache;->pcMapList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    const-string v0, "pc_maps"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->fromJsonArray(Lcom/reandroid/arsc/container/BlockList;Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getEncodingType()Lcom/reandroid/dex/dexopt/MethodEncodingType;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->valueOf(I)Lcom/reandroid/dex/dexopt/MethodEncodingType;

    move-result-object p0

    return-object p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->pcMapList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->linkAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public pcMapList()Lcom/reandroid/arsc/container/BlockList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/dexopt/InlineCachePcMap;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->pcMapList:Lcom/reandroid/arsc/container/BlockList;

    return-object p0
.end method

.method public setEncodingType(Lcom/reandroid/dex/dexopt/MethodEncodingType;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 81
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->flag()I

    move-result p1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 101
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache;->dexPc()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    const-string v2, "pc"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache;->getEncodingType()Lcom/reandroid/dex/dexopt/MethodEncodingType;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 105
    const-string v2, "type"

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache;->pcMapList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/container/BlockList;->toJsonArray(Lcom/reandroid/arsc/container/BlockList;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "pc_maps"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "InlineCache{dexPc="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/InlineCache;->dexPc:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache;->getEncodingType()Lcom/reandroid/dex/dexopt/MethodEncodingType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pcMapList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->pcMapList:Lcom/reandroid/arsc/container/BlockList;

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
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCache;->pcMapList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->updateAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-void
.end method
