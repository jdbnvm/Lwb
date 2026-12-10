.class public Lcom/reandroid/dex/dexopt/MethodBitmapElement;
.super Ljava/lang/Object;
.source "MethodBitmapElement.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field private final postStartup:Lcom/reandroid/dex/dexopt/BooleanBit;

.field private final startup:Lcom/reandroid/dex/dexopt/BooleanBit;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/dexopt/BooleanBit;Lcom/reandroid/dex/dexopt/BooleanBit;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    .line 35
    iput-object p2, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup:Lcom/reandroid/dex/dexopt/BooleanBit;

    return-void
.end method

.method private getParentBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;
    .locals 1

    .line 106
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    const-class v0, Lcom/reandroid/dex/dexopt/MethodBitmap;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/BooleanBit;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/MethodBitmap;

    return-object p0
.end method

.method private setInvalid(Z)V
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup:Lcom/reandroid/dex/dexopt/BooleanBit;

    if-eqz p1, :cond_0

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BooleanBit;->setTag(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 172
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 175
    check-cast p1, Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    .line 176
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    iget-object p1, p1, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 161
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/MethodKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 162
    const-string v0, "startup"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setStartup(Z)V

    .line 163
    const-string v0, "post_startup"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setPostStartup(Z)V

    .line 164
    const-string v0, "invalid"

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setInvalid(Z)V

    return-void
.end method

.method public getFlags()I
    .locals 1

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isStartup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    sget-object v0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->flag()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 83
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isPostStartup()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 84
    sget-object p0, Lcom/reandroid/dex/dexopt/MethodEncodingType;->POST_STARTUP:Lcom/reandroid/dex/dexopt/MethodEncodingType;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->flag()I

    move-result p0

    or-int/2addr v0, p0

    :cond_1
    return v0
.end method

.method public getIdx()I
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanBit;->getIndex()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanBit;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/MethodKey;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getIdx()I

    move-result p0

    return p0
.end method

.method public isInvalid()Z
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanBit;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    .line 98
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isPostStartup()Z
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanBit;->get()Z

    move-result p0

    return p0
.end method

.method public isStartup()Z
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanBit;->get()Z

    move-result p0

    return p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 112
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getIdx()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/model/DexFile;->getItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/MethodId;

    if-eqz p1, :cond_0

    .line 116
    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x1

    .line 122
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 123
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setInvalid(Z)V

    return-void
.end method

.method public postStartup()Lcom/reandroid/dex/dexopt/BooleanBit;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup:Lcom/reandroid/dex/dexopt/BooleanBit;

    return-object p0
.end method

.method public removeSelf()V
    .locals 1

    .line 89
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getParentBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->remove(Lcom/reandroid/dex/dexopt/MethodBitmapElement;)Z

    :cond_0
    return-void
.end method

.method public setIdx(I)V
    .locals 1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getIdx()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 45
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getParentBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->moveTo(Lcom/reandroid/dex/dexopt/MethodBitmapElement;I)V

    :cond_0
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BooleanBit;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public setPostStartup(Z)V
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BooleanBit;->set(Z)V

    return-void
.end method

.method public setStartup(Z)V
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BooleanBit;->set(Z)V

    return-void
.end method

.method public startup()Lcom/reandroid/dex/dexopt/BooleanBit;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup:Lcom/reandroid/dex/dexopt/BooleanBit;

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 4

    .line 141
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 142
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getIdx()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isStartup()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 144
    const-string v1, "startup"

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isPostStartup()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 147
    const-string v1, "post_startup"

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 149
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 151
    const-string v3, "key"

    invoke-virtual {v1}, Lcom/reandroid/dex/key/MethodKey;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 153
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isInvalid()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 154
    const-string p0, "invalid"

    invoke-virtual {v0, p0, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    :cond_3
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isInvalid()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 188
    const-string v1, "INVALID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getIdx()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 191
    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isStartup()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 193
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->isPostStartup()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 195
    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 198
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 201
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 128
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/model/DexFile;->getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/MethodId;

    if-eqz p1, :cond_0

    .line 131
    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodId;->getIdx()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setIdx(I)V

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 136
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->setInvalid(Z)V

    return-void
.end method
