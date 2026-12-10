.class public Lcom/reandroid/dex/dexopt/ProfileClass;
.super Lcom/reandroid/arsc/item/ShortItem;
.source "ProfileClass.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/ShortItem;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/dexopt/ProfileClass;",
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
            "Lcom/reandroid/dex/dexopt/ProfileClass;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private idx:I

.field private invalid:Z

.field private typeKey:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 125
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileClass$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileClass$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileClass;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->idx:I

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/dexopt/ProfileClass;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 86
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getIdx()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/ProfileClass;->getIdx()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/dex/dexopt/ProfileClass;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClass;->compareTo(Lcom/reandroid/dex/dexopt/ProfileClass;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClass;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 104
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileClass;->setIdx(I)V

    .line 105
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileClass;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 106
    const-string v0, "invalid"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->invalid:Z

    return-void
.end method

.method public getIdx()I
    .locals 0

    .line 51
    iget p0, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->idx:I

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->typeKey:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public isInvalid()Z
    .locals 0

    .line 78
    iget-boolean p0, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->invalid:Z

    return p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 59
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getIdx()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/model/DexFile;->getItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/TypeId;

    if-eqz p1, :cond_0

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClass;->setKey(Lcom/reandroid/dex/key/Key;)V

    const/4 p1, 0x0

    .line 62
    iput-boolean p1, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->invalid:Z

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 64
    iput-boolean p1, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->invalid:Z

    return-void
.end method

.method public setIdx(I)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->idx:I

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 48
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->typeKey:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 90
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 91
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getIdx()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 94
    const-string v2, "key"

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 96
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->isInvalid()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 97
    const-string p0, "invalid"

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    :cond_1
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->isInvalid()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 113
    const-string v1, "INVALID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getIdx()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 118
    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    .line 120
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 122
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 69
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/model/DexFile;->getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/TypeId;

    if-eqz p1, :cond_0

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/dex/id/TypeId;->getIdx()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileClass;->setIdx(I)V

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->invalid:Z

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 74
    iput-boolean p1, p0, Lcom/reandroid/dex/dexopt/ProfileClass;->invalid:Z

    return-void
.end method
