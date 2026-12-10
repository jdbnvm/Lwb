.class public abstract Lcom/reandroid/dex/dexopt/ProfileMetadata;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "ProfileMetadata.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/ProfileData;


# instance fields
.field private initialized:Z


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    return-void
.end method


# virtual methods
.method public abstract classList()Lcom/reandroid/dex/dexopt/ProfileClassList;
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->name()Lcom/reandroid/arsc/item/StringReference;

    move-result-object v0

    const-string v1, "name"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/StringReference;->set(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object v0

    const-string v1, "classes"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    const/4 p1, 0x1

    .line 81
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->setInitialized(Z)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->name()Lcom/reandroid/arsc/item/StringReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/StringReference;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 48
    iget-boolean p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadata;->initialized:Z

    return p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->link(Lcom/reandroid/dex/model/DexFile;)V

    return-void
.end method

.method public abstract name()Lcom/reandroid/arsc/item/StringReference;
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    const/4 p1, 0x1

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->setInitialized(Z)V

    return-void
.end method

.method public setInitialized(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadata;->initialized:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->name()Lcom/reandroid/arsc/item/StringReference;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/StringReference;->set(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 71
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 72
    const-string v1, "name"

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "classes"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", classes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->update(Lcom/reandroid/dex/model/DexFile;)V

    const/4 p1, 0x1

    .line 67
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->setInitialized(Z)V

    return-void
.end method
