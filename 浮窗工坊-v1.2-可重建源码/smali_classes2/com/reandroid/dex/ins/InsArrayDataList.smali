.class Lcom/reandroid/dex/ins/InsArrayDataList;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "InsArrayDataList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/dex/ins/ArrayDataEntry;",
        ">;"
    }
.end annotation


# instance fields
.field private final alignment:Lcom/reandroid/dex/base/DexBlockAlign;

.field private final widthReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 37
    invoke-static {p1}, Lcom/reandroid/dex/ins/ArrayDataEntry;->newCreator(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    .line 38
    invoke-static {p1, p2}, Lcom/reandroid/dex/ins/InsArrayDataList;->widthCheckingReference(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p2

    .line 37
    invoke-direct {p0, v0, p2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 39
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsArrayDataList;->widthReference:Lcom/reandroid/arsc/item/IntegerReference;

    .line 40
    new-instance p1, Lcom/reandroid/dex/base/DexBlockAlign;

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexBlockAlign;-><init>(Lcom/reandroid/arsc/base/Block;)V

    iput-object p1, p0, Lcom/reandroid/dex/ins/InsArrayDataList;->alignment:Lcom/reandroid/dex/base/DexBlockAlign;

    const/4 p0, 0x2

    .line 41
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/base/DexBlockAlign;->setAlignment(I)V

    return-void
.end method

.method private static widthCheckingReference(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/item/IntegerReference;
    .locals 1

    .line 179
    new-instance v0, Lcom/reandroid/dex/ins/InsArrayDataList$1;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/ins/InsArrayDataList$1;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-object v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 157
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/ArrayDataEntry;

    .line 159
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 160
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/ins/ArrayDataEntry;->append(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 134
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayDataList;->setSize(I)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadArray;)V
    .locals 4

    .line 138
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayDataList;->setWidth(I)V

    .line 139
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object p1

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result v0

    .line 141
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayDataList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 143
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/model/SmaliSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliValueX;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getAlignment()Lcom/reandroid/dex/base/DexBlockAlign;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsArrayDataList;->alignment:Lcom/reandroid/dex/base/DexBlockAlign;

    return-object p0
.end method

.method public getValues()[J
    .locals 5

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 75
    new-array v1, v0, [J

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 77
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getValuesAsByte()[B
    .locals 5

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 99
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 101
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v3

    long-to-int v3, v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getValuesAsChar()[C
    .locals 5

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 107
    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 109
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v3

    long-to-int v3, v3

    int-to-char v3, v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getValuesAsDouble()[D
    .locals 5

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 123
    new-array v1, v0, [D

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 125
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getValuesAsFloat()[F
    .locals 4

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 115
    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 117
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->get()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getValuesAsInt()[I
    .locals 5

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 83
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 85
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v3

    long-to-int v3, v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getValuesAsShort()[S
    .locals 5

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 91
    new-array v1, v0, [S

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 93
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->getLong()J

    move-result-wide v3

    long-to-int v3, v3

    int-to-short v3, v3

    aput-short v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getWidth()I
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsArrayDataList;->widthReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/ins/InsArrayDataList;)V
    .locals 4

    .line 164
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->getWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayDataList;->setWidth(I)V

    .line 165
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 166
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayDataList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 168
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->merge(Lcom/reandroid/dex/ins/ArrayDataEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setSize(I)V
    .locals 2

    .line 50
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    .line 52
    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    if-eq p1, v1, :cond_0

    .line 53
    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getAlignment()Lcom/reandroid/dex/base/DexBlockAlign;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/DexBlockAlign;->align()V

    return-void
.end method

.method public setWidth(I)V
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsArrayDataList;->widthReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    if-nez p1, :cond_0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->clear()V

    return-void

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 68
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/ins/ArrayDataEntry;->width(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 70
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getAlignment()Lcom/reandroid/dex/base/DexBlockAlign;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/DexBlockAlign;->align()V

    return-void
.end method

.method public toSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadArray;)V
    .locals 3

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getWidth()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->setWidth(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 151
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/ArrayDataEntry;

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/ArrayDataEntry;->toSmali()Lcom/reandroid/dex/smali/model/SmaliValueX;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->addEntry(Lcom/reandroid/dex/smali/model/Smali;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "width = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
