.class public abstract Lcom/reandroid/dex/dexopt/DexProfileData;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "DexProfileData.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/ProfileData;


# instance fields
.field private initialized:Z


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    return-void
.end method


# virtual methods
.method public abstract classList()Lcom/reandroid/dex/dexopt/ProfileClassList;
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 26
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 83
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/DexProfileData;->setName(Ljava/lang/String;)V

    .line 84
    const-string v0, "checksum"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/DexProfileData;->setChecksum(J)V

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->hotMethodList()Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    move-result-object v0

    const-string v1, "hot_methods"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object v0

    const-string v1, "classes"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object v0

    const-string v1, "method_ids"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->setSize(I)V

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object v0

    const-string v1, "method_bitmap"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->fromJson(Lcom/reandroid/json/JSONArray;)V

    const/4 p1, 0x1

    .line 89
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->setInitialized(Z)V

    return-void
.end method

.method public abstract getChecksum()J
.end method

.method public abstract hotMethodList()Lcom/reandroid/dex/dexopt/HotMethodRegionList;
.end method

.method public isInitialized()Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lcom/reandroid/dex/dexopt/DexProfileData;->initialized:Z

    return p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->hotMethodList()Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->link(Lcom/reandroid/dex/model/DexFile;)V

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->link(Lcom/reandroid/dex/model/DexFile;)V

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->link(Lcom/reandroid/dex/model/DexFile;)V

    return-void
.end method

.method public abstract methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    const/4 p1, 0x1

    .line 53
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->setInitialized(Z)V

    return-void
.end method

.method public abstract setChecksum(J)V
.end method

.method public setInitialized(Z)V
    .locals 0

    .line 47
    iput-boolean p1, p0, Lcom/reandroid/dex/dexopt/DexProfileData;->initialized:Z

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 4

    .line 72
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 73
    const-string v1, "name"

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 74
    const-string v1, "checksum"

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->getChecksum()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;J)Lcom/reandroid/json/JSONObject;

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->hotMethodList()Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object v1

    const-string v2, "hot_methods"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object v1

    const-string v2, "classes"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result v1

    const-string v2, "method_ids"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "method_bitmap"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", checksum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->getChecksum()J

    move-result-wide v1

    const/16 v3, 0x8

    invoke-static {v1, v2, v3}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", methodList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->hotMethodList()Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", classList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->hotMethodList()Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;->update(Lcom/reandroid/dex/model/DexFile;)V

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->update(Lcom/reandroid/dex/model/DexFile;)V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileData;->isInitialized()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->update(Lcom/reandroid/dex/model/DexFile;Z)V

    const/4 p1, 0x1

    .line 67
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->setInitialized(Z)V

    return-void
.end method
