.class public Lcom/reandroid/dex/ins/InsArrayData;
.super Lcom/reandroid/dex/ins/PayloadData;
.source "InsArrayData.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/PayloadData<",
        "Lcom/reandroid/dex/ins/ArrayDataEntry;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# instance fields
.field private final entryList:Lcom/reandroid/dex/ins/InsArrayDataList;


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 42
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    const/4 v1, 0x4

    invoke-direct {p0, v1, v0}, Lcom/reandroid/dex/ins/PayloadData;-><init>(ILcom/reandroid/dex/ins/Opcode;)V

    .line 44
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 45
    new-instance v2, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 46
    new-instance v3, Lcom/reandroid/dex/ins/InsArrayDataList;

    invoke-direct {v3, v0, v2}, Lcom/reandroid/dex/ins/InsArrayDataList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v3, p0, Lcom/reandroid/dex/ins/InsArrayData;->entryList:Lcom/reandroid/dex/ins/InsArrayDataList;

    const/4 v4, 0x1

    .line 48
    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/ins/InsArrayData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 49
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 50
    invoke-virtual {p0, v0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 51
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/InsArrayDataList;->getAlignment()Lcom/reandroid/dex/base/DexBlockAlign;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/InsArrayData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private findNewArrayType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getInsFillArrayData()Ljava/util/Iterator;

    move-result-object p0

    .line 210
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 211
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/InsFillArrayData;

    .line 212
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsFillArrayData;->findNewArrayLazy()Lcom/reandroid/dex/ins/Ins22c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/Ins22c;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public addValue(J)V
    .locals 2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 113
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    .line 114
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(J)V

    return-void
.end method

.method public addValues([B)V
    .locals 5

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    .line 142
    array-length v1, p1

    add-int v2, v0, v1

    .line 143
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 145
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v3

    aget-byte v4, p1, v2

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addValues([C)V
    .locals 5

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    .line 150
    array-length v1, p1

    add-int v2, v0, v1

    .line 151
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 153
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v3

    aget-char v4, p1, v2

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addValues([D)V
    .locals 6

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    .line 169
    array-length v1, p1

    if-eqz v1, :cond_0

    const/16 v2, 0x8

    .line 171
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->ensureMinWidth(I)V

    :cond_0
    add-int v2, v0, v1

    .line 173
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    add-int v3, v0, v2

    .line 175
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v3

    aget-wide v4, p1, v2

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public addValues([F)V
    .locals 5

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    .line 158
    array-length v1, p1

    if-eqz v1, :cond_0

    const/4 v2, 0x4

    .line 160
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->ensureMinWidth(I)V

    :cond_0
    add-int v2, v0, v1

    .line 162
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    add-int v3, v0, v2

    .line 164
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v3

    aget v4, p1, v2

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public addValues([I)V
    .locals 5

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    .line 126
    array-length v1, p1

    add-int v2, v0, v1

    .line 127
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 129
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v3

    aget v4, p1, v2

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addValues([J)V
    .locals 6

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    .line 118
    array-length v1, p1

    add-int v2, v0, v1

    .line 119
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 121
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v3

    aget-wide v4, p1, v2

    invoke-virtual {v3, v4, v5}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addValues([S)V
    .locals 5

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    .line 134
    array-length v1, p1

    add-int v2, v0, v1

    .line 135
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 137
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object v3

    aget-short v4, p1, v2

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public appendCode(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    .line 229
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/dex/ins/InsArrayData;->findNewArrayType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->append(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 231
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 232
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public clear()V
    .locals 2

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->requestLock()Ljava/lang/Object;

    move-result-object v0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/InsArrayDataList;->clear()V

    .line 88
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayData;->releaseLock(Ljava/lang/Object;)V

    return-void
.end method

.method public ensureMinSize(I)V
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 82
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayData;->setSize(I)V

    :cond_0
    return-void
.end method

.method public ensureMinWidth(I)V
    .locals 1

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 77
    invoke-static {p1}, Lcom/reandroid/utils/NumberX;->toStandardWidth(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayData;->setWidth(I)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 269
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_3

    .line 272
    check-cast p1, Lcom/reandroid/dex/ins/InsArrayData;

    .line 273
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getIndex()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsArrayData;->getIndex()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    .line 276
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result v2

    if-eq v1, v2, :cond_2

    return v0

    .line 279
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsArrayData;->entryList:Lcom/reandroid/dex/ins/InsArrayDataList;

    iget-object p1, p1, Lcom/reandroid/dex/ins/InsArrayData;->entryList:Lcom/reandroid/dex/ins/InsArrayDataList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_3
    return v0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 248
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayData;->validateOpcode(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadArray;)V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/ArrayDataEntry;

    return-object p0
.end method

.method public bridge synthetic get(I)Lcom/reandroid/dex/ins/PayloadEntry;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object p0

    return-object p0
.end method

.method getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;
    .locals 0

    .line 205
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsArrayData;->entryList:Lcom/reandroid/dex/ins/InsArrayDataList;

    return-object p0
.end method

.method public getInsFillArrayData()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/InsFillArrayData;",
            ">;"
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getInsBlockList()Lcom/reandroid/dex/ins/InsBlockList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 57
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 59
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsBlockList;->link()V

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getReferencingLabels()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/dex/ins/InsFillArrayData;

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 0

    .line 222
    sget-object p0, Lcom/reandroid/dex/program/InstructionLabelType;->ARRAY_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object p0
.end method

.method public getReferences()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 243
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->ARRAY_DATA:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getValuesAsByte()[B
    .locals 0

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getValuesAsByte()[B

    move-result-object p0

    return-object p0
.end method

.method public getValuesAsChar()[C
    .locals 0

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getValuesAsChar()[C

    move-result-object p0

    return-object p0
.end method

.method public getValuesAsDouble()[D
    .locals 0

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getValuesAsDouble()[D

    move-result-object p0

    return-object p0
.end method

.method public getValuesAsFloat()[F
    .locals 0

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getValuesAsFloat()[F

    move-result-object p0

    return-object p0
.end method

.method public getValuesAsInt()[I
    .locals 0

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getValuesAsInt()[I

    move-result-object p0

    return-object p0
.end method

.method public getValuesAsLong()[J
    .locals 0

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getValues()[J

    move-result-object p0

    return-object p0
.end method

.method public getValuesAsShort()[S
    .locals 0

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getValuesAsShort()[S

    move-result-object p0

    return-object p0
.end method

.method public getWidth()I
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->getWidth()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 2

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getIndex()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    add-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result v1

    mul-int/lit8 v1, v1, 0x1f

    add-int/2addr v0, v1

    .line 285
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsArrayData;->entryList:Lcom/reandroid/dex/ins/InsArrayDataList;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->hashCode()I

    move-result p0

    mul-int/lit8 p0, p0, 0x1f

    add-int/2addr v0, p0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/ArrayDataEntry;",
            ">;"
        }
    .end annotation

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/Ins;)V
    .locals 0

    .line 237
    check-cast p1, Lcom/reandroid/dex/ins/InsArrayData;

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->merge(Lcom/reandroid/dex/ins/InsArrayDataList;)V

    return-void
.end method

.method public put(IJ)V
    .locals 1

    add-int/lit8 v0, p1, 0x1

    .line 108
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayData;->ensureMinSize(I)V

    .line 109
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayData;->get(I)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lcom/reandroid/dex/ins/ArrayDataEntry;->set(J)V

    return-void
.end method

.method public setSize(I)V
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 71
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->requestLock()Ljava/lang/Object;

    move-result-object v0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->setSize(I)V

    .line 73
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayData;->releaseLock(Ljava/lang/Object;)V

    return-void
.end method

.method public setWidth(I)V
    .locals 2

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->requestLock()Ljava/lang/Object;

    move-result-object v0

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->setWidth(I)V

    .line 105
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsArrayData;->releaseLock(Ljava/lang/Object;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList;->size()I

    move-result p0

    return p0
.end method

.method toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 260
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/PayloadData;->toSmaliEntries(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 261
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getEntryList()Lcom/reandroid/dex/ins/InsArrayDataList;

    move-result-object p0

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsArrayDataList;->toSmali(Lcom/reandroid/dex/smali/model/SmaliPayloadArray;)V

    return-void
.end method

.method toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 253
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/PayloadData;->toSmaliOperand(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V

    .line 255
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getWidth()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;->setNumber(I)V

    return-void
.end method
