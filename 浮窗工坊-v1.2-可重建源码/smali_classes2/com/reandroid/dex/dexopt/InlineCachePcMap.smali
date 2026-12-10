.class public Lcom/reandroid/dex/dexopt/InlineCachePcMap;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "InlineCachePcMap.java"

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
            "Lcom/reandroid/dex/dexopt/InlineCachePcMap;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

.field private final profileIndex:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 89
    new-instance v0, Lcom/reandroid/dex/dexopt/InlineCachePcMap$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x3

    .line 37
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 38
    new-instance v0, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->profileIndex:Lcom/reandroid/arsc/item/IntegerReference;

    .line 39
    new-instance v1, Lcom/reandroid/arsc/item/ByteItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ByteItem;-><init>()V

    .line 40
    new-instance v2, Lcom/reandroid/dex/dexopt/ProfileClassList;

    invoke-direct {v2, v1}, Lcom/reandroid/dex/dexopt/ProfileClassList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v2, p0, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    const/4 v3, 0x0

    .line 42
    check-cast v0, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v3, v0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 43
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 44
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public classList()Lcom/reandroid/dex/dexopt/ProfileClassList;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->profileIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    const-string v1, "profile_index"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object p0

    const-string v0, "classes"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->link(Lcom/reandroid/dex/model/DexFile;)V

    return-void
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

    return-void
.end method

.method public profileIndex()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->profileIndex:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 70
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->profileIndex()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    const-string v2, "profile_index"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClassList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "classes"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "InlineCachePcMap{profileIndex="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->profileIndex:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", classList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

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

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCachePcMap;->classList()Lcom/reandroid/dex/dexopt/ProfileClassList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;->update(Lcom/reandroid/dex/model/DexFile;)V

    return-void
.end method
