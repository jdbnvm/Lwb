.class public Lcom/reandroid/dex/dexopt/ProfileMetadataV2;
.super Lcom/reandroid/dex/dexopt/ProfileMetadata;
.source "ProfileMetadataV2.java"


# instance fields
.field private final classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

.field private final name:Lcom/reandroid/arsc/item/StringReference;

.field private final profileIndex:Lcom/reandroid/arsc/item/IntegerReference;

.field private final typeIdCount:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v0, 0x6

    .line 36
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;-><init>(I)V

    .line 38
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->profileIndex:Lcom/reandroid/arsc/item/IntegerReference;

    .line 39
    new-instance v1, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 40
    new-instance v2, Lcom/reandroid/dex/dexopt/ProfString;

    invoke-direct {v2, v1}, Lcom/reandroid/dex/dexopt/ProfString;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v2, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->name:Lcom/reandroid/arsc/item/StringReference;

    .line 42
    new-instance v3, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v3}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v3, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->typeIdCount:Lcom/reandroid/arsc/item/IntegerReference;

    .line 43
    new-instance v4, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v4}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 44
    new-instance v5, Lcom/reandroid/dex/dexopt/ProfileClassList;

    invoke-direct {v5, v4}, Lcom/reandroid/dex/dexopt/ProfileClassList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v5, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    const/4 v6, 0x0

    .line 46
    check-cast v0, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v6, v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 48
    check-cast v2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 49
    check-cast v3, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v3}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x4

    .line 50
    invoke-virtual {p0, v0, v4}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x5

    .line 51
    invoke-virtual {p0, v0, v5}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public classList()Lcom/reandroid/dex/dexopt/ProfileClassList;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 86
    invoke-super {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->profileIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    const-string v1, "profile_index"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->typeIdCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    const-string v0, "types"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public name()Lcom/reandroid/arsc/item/StringReference;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->name:Lcom/reandroid/arsc/item/StringReference;

    return-object p0
.end method

.method public profileIndex()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->profileIndex:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 79
    invoke-super {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->profileIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    const-string v2, "profile_index"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->typeIdCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    const-string v1, "types"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", profileIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->profileIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", types="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->typeIdCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public typeIdCount()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->typeIdCount:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->profileIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->getIndex()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;->typeIdCount()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/model/DexFile;->getCount(Lcom/reandroid/dex/sections/SectionType;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 75
    invoke-super {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->update(Lcom/reandroid/dex/model/DexFile;)V

    return-void
.end method
