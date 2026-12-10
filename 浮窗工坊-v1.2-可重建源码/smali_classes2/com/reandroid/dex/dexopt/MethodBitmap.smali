.class public Lcom/reandroid/dex/dexopt/MethodBitmap;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "MethodBitmap.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final countReference:Lcom/reandroid/arsc/item/IntegerReference;

.field private final postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

.field private final startupList:Lcom/reandroid/dex/dexopt/BooleanList;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 2

    const/4 v0, 0x2

    .line 43
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 44
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    .line 45
    new-instance v0, Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    .line 46
    new-instance v1, Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/dexopt/BooleanList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v1, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    const/4 p1, 0x0

    .line 48
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 49
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private updateCountReference()V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result p0

    shl-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/BitItem;->bitsToBytes(I)I

    move-result p0

    return p0
.end method

.method public ensureSize(I)V
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 62
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->setSize(I)V

    :cond_0
    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    .line 197
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    .line 198
    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->ensureSize(I)V

    :goto_1
    if-ge v0, v1, :cond_1

    .line 200
    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    .line 201
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 202
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/dexopt/MethodBitmap;->getOrCreate(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result v0

    if-ltz p1, :cond_0

    if-ge p1, v0, :cond_0

    .line 70
    new-instance v0, Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/dexopt/BooleanBit;

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/BooleanBit;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;-><init>(Lcom/reandroid/dex/dexopt/BooleanBit;Lcom/reandroid/dex/dexopt/BooleanBit;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getBytes()[B
    .locals 3

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 148
    new-array p0, v1, [B

    return-object p0

    .line 150
    :cond_0
    new-instance v2, Lcom/reandroid/dex/dexopt/BitItem;

    shl-int/lit8 v0, v0, 0x1

    invoke-direct {v2, v0}, Lcom/reandroid/dex/dexopt/BitItem;-><init>(I)V

    .line 152
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/dex/dexopt/BooleanList;->writeTo(Lcom/reandroid/dex/dexopt/BitItem;I)I

    move-result v0

    .line 153
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {p0, v2, v0}, Lcom/reandroid/dex/dexopt/BooleanList;->writeTo(Lcom/reandroid/dex/dexopt/BitItem;I)I

    .line 154
    invoke-virtual {v2}, Lcom/reandroid/dex/dexopt/BitItem;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;
    .locals 1

    add-int/lit8 v0, p1, 0x1

    .line 73
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->ensureSize(I)V

    .line 74
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->get(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/dexopt/MethodBitmapElement;",
            ">;"
        }
    .end annotation

    .line 77
    new-instance v0, Lcom/reandroid/dex/dexopt/MethodBitmap$1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/MethodBitmap$1;-><init>(Lcom/reandroid/dex/dexopt/MethodBitmap;)V

    invoke-static {v0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->linkAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-void
.end method

.method public moveTo(Lcom/reandroid/dex/dexopt/MethodBitmapElement;I)V
    .locals 2

    add-int/lit8 v0, p2, 0x1

    .line 89
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->ensureSize(I)V

    .line 90
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup()Lcom/reandroid/dex/dexopt/BooleanBit;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/reandroid/dex/dexopt/BooleanList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup()Lcom/reandroid/dex/dexopt/BooleanBit;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/dexopt/BooleanList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    .line 159
    iget-object v1, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    .line 160
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    .line 161
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dexopt/BooleanList;->setSize(I)V

    .line 162
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/dexopt/BooleanList;->setSize(I)V

    .line 163
    new-instance v2, Lcom/reandroid/dex/dexopt/BitItem;

    shl-int/lit8 p0, p0, 0x1

    invoke-direct {v2, p0}, Lcom/reandroid/dex/dexopt/BitItem;-><init>(I)V

    .line 164
    invoke-virtual {v2, p1}, Lcom/reandroid/dex/dexopt/BitItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    const/4 p0, 0x0

    .line 166
    invoke-virtual {v0, v2, p0}, Lcom/reandroid/dex/dexopt/BooleanList;->readFrom(Lcom/reandroid/dex/dexopt/BitItem;I)I

    move-result p0

    .line 167
    invoke-virtual {v1, v2, p0}, Lcom/reandroid/dex/dexopt/BooleanList;->readFrom(Lcom/reandroid/dex/dexopt/BitItem;I)I

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 178
    invoke-super {p0}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onRefreshed()V

    .line 179
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->updateCountReference()V

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->getBytes()[B

    move-result-object p0

    .line 172
    array-length v0, p0

    const/4 v1, 0x0

    .line 173
    invoke-virtual {p1, p0, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    return v0
.end method

.method public remove(I)Z
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->remove(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->remove(I)Lcom/reandroid/arsc/base/Block;

    .line 96
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->updateCountReference()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public remove(Lcom/reandroid/dex/dexopt/MethodBitmapElement;)Z
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->startup()Lcom/reandroid/dex/dexopt/BooleanBit;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/BooleanList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->postStartup()Lcom/reandroid/dex/dexopt/BooleanBit;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    .line 104
    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->updateCountReference()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/dexopt/MethodBitmapElement;",
            ">;)V"
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 112
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->get(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->remove(I)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, -0x1

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setSize(I)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->setSize(I)V

    .line 57
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->postStartupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/dexopt/BooleanList;->setSize(I)V

    .line 58
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->countReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap;->startupList:Lcom/reandroid/dex/dexopt/BooleanList;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanList;->size()I

    move-result p0

    return p0
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 5

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result v0

    .line 185
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1, v0}, Lcom/reandroid/json/JSONArray;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 187
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/dexopt/MethodBitmap;->get(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    move-result-object v3

    .line 188
    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->getFlags()I

    move-result v4

    if-eqz v4, :cond_0

    .line 189
    invoke-virtual {v3}, Lcom/reandroid/dex/dexopt/MethodBitmapElement;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    const/4 v0, 0x0

    .line 128
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->update(Lcom/reandroid/dex/model/DexFile;Z)V

    return-void
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 132
    sget-object p2, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/model/DexFile;->getCount(Lcom/reandroid/dex/sections/SectionType;)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/dexopt/MethodBitmap;->setSize(I)V

    .line 133
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->link(Lcom/reandroid/dex/model/DexFile;)V

    return-void

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/dexopt/LinkableProfileItem;->updateAll(Lcom/reandroid/dex/model/DexFile;Ljava/util/Iterator;)V

    return-void
.end method
