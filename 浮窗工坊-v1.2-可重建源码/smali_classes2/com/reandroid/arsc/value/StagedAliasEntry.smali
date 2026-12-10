.class public Lcom/reandroid/arsc/value/StagedAliasEntry;
.super Lcom/reandroid/arsc/item/ByteArray;
.source "StagedAliasEntry.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/ByteArray;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_finalized_resource_id:Ljava/lang/String; = "finalized_resource_id"

.field public static final NAME_staged_resource_id:Ljava/lang/String; = "staged_resource_id"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x8

    .line 25
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 23
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/StagedAliasEntry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 1

    .line 63
    const-string v0, "staged_resource_id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->setStagedResId(I)V

    .line 64
    const-string v0, "finalized_resource_id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/StagedAliasEntry;->setFinalizedResId(I)V

    return-void
.end method

.method public getFinalizedResId()I
    .locals 1

    const/4 v0, 0x4

    .line 44
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getStagedResId()I
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public isEqual(Lcom/reandroid/arsc/value/StagedAliasEntry;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 34
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getStagedResId()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getStagedResId()I

    move-result v3

    if-ne v2, v3, :cond_2

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getFinalizedResId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getFinalizedResId()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public setFinalizedResId(I)V
    .locals 1

    const/4 v0, 0x4

    .line 47
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/StagedAliasEntry;->putInteger(II)V

    return-void
.end method

.method public setStagedResId(I)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/StagedAliasEntry;->putInteger(II)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 56
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 57
    const-string v1, "staged_resource_id"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getStagedResId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 58
    const-string v1, "finalized_resource_id"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getFinalizedResId()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stagedResId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getStagedResId()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", finalizedResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/StagedAliasEntry;->getFinalizedResId()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
