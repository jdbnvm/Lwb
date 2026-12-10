.class public Lcom/reandroid/arsc/list/StringItemList;
.super Lcom/reandroid/arsc/list/OffsetBlockList;
.source "StringItemList.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/item/StringItem;",
        ">",
        "Lcom/reandroid/arsc/list/OffsetBlockList<",
        "TT;>;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final alignment:Lcom/reandroid/arsc/item/AlignItem;

.field private final header:Lcom/reandroid/arsc/header/StringPoolHeader;

.field private mBytesCount:I

.field private mSortRequired:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/AlignItem;Lcom/reandroid/arsc/header/StringPoolHeader;Lcom/reandroid/arsc/list/OffsetReferenceList;Lcom/reandroid/arsc/item/StringCreator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/AlignItem;",
            "Lcom/reandroid/arsc/header/StringPoolHeader;",
            "Lcom/reandroid/arsc/list/OffsetReferenceList<",
            "*>;",
            "Lcom/reandroid/arsc/item/StringCreator<",
            "+TT;>;)V"
        }
    .end annotation

    .line 46
    invoke-virtual {p2}, Lcom/reandroid/arsc/header/StringPoolHeader;->getStartStrings()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lcom/reandroid/arsc/list/OffsetBlockList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/list/OffsetReferenceList;)V

    .line 48
    iput-object p1, p0, Lcom/reandroid/arsc/list/StringItemList;->alignment:Lcom/reandroid/arsc/item/AlignItem;

    .line 49
    iput-object p2, p0, Lcom/reandroid/arsc/list/StringItemList;->header:Lcom/reandroid/arsc/header/StringPoolHeader;

    .line 51
    new-instance p1, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/list/StringItemList;)V

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->setEncodingChangedListener(Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;)V

    .line 53
    new-instance p1, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda1;

    invoke-direct {p1, p4, p2}, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/arsc/item/StringCreator;Lcom/reandroid/arsc/header/StringPoolHeader;)V

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StringItemList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "TT;>;"
        }
    .end annotation

    .line 103
    const-class v0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StringItemList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/pool/StringPool;

    return-object p0
.end method

.method static synthetic lambda$new$0(Lcom/reandroid/arsc/item/StringCreator;Lcom/reandroid/arsc/header/StringPoolHeader;)Lcom/reandroid/arsc/item/StringItem;
    .locals 0

    .line 53
    invoke-virtual {p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->isUtf8()Z

    move-result p1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/StringCreator;->newInstance(Z)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0
.end method

.method private resetCountBytes()V
    .locals 1

    const/4 v0, 0x0

    .line 163
    iput v0, p0, Lcom/reandroid/arsc/list/StringItemList;->mBytesCount:I

    return-void
.end method


# virtual methods
.method public bridge synthetic add(ILcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 35
    check-cast p2, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/list/StringItemList;->add(ILcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method public add(ILcom/reandroid/arsc/item/StringItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/pool/StringPool;->onPreAddInternal(ILcom/reandroid/arsc/item/StringItem;)V

    .line 99
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/list/OffsetBlockList;->add(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public buildOffsetList()I
    .locals 2

    .line 113
    invoke-super {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->buildOffsetList()I

    move-result v0

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->getAlignment()Lcom/reandroid/arsc/item/AlignItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v1

    sub-int v1, v0, v1

    iput v1, p0, Lcom/reandroid/arsc/list/StringItemList;->mBytesCount:I

    return v0
.end method

.method public countBytes()I
    .locals 2

    .line 137
    iget v0, p0, Lcom/reandroid/arsc/list/StringItemList;->mBytesCount:I

    if-nez v0, :cond_0

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->size()I

    move-result v1

    if-eqz v1, :cond_0

    .line 139
    invoke-super {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->countBytes()I

    move-result v0

    .line 140
    iput v0, p0, Lcom/reandroid/arsc/list/StringItemList;->mBytesCount:I

    :cond_0
    return v0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 5

    if-eqz p1, :cond_0

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->size()I

    move-result v0

    .line 185
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    add-int v2, v0, v1

    .line 186
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/list/StringItemList;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 188
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/list/StringItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/reandroid/arsc/item/StringItem;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StringItemList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getAlignment()Lcom/reandroid/arsc/item/AlignItem;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/reandroid/arsc/list/StringItemList;->alignment:Lcom/reandroid/arsc/item/AlignItem;

    return-object p0
.end method

.method public isSortRequired()Z
    .locals 0

    .line 174
    iget-boolean p0, p0, Lcom/reandroid/arsc/list/StringItemList;->mSortRequired:Z

    return p0
.end method

.method public isUtf8()Z
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/reandroid/arsc/list/StringItemList;->header:Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->isUtf8()Z

    move-result p0

    return p0
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    .line 147
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    .line 150
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 151
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_1

    const/4 p0, 0x1

    .line 152
    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 155
    :cond_1
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    instance-of v0, v0, Lcom/reandroid/arsc/item/StringItem;

    if-nez v0, :cond_2

    instance-of v0, p1, Lcom/reandroid/arsc/base/BlockLocator;

    if-nez v0, :cond_2

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->countBytes()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->addCount(I)V

    return-void

    .line 156
    :cond_2
    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 129
    invoke-super {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->onPreRefresh()V

    .line 130
    iget-boolean v0, p0, Lcom/reandroid/arsc/list/StringItemList;->mSortRequired:Z

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->sort()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StringItemList;->onPreRemove(Lcom/reandroid/arsc/item/StringItem;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    .line 74
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/StringPool;->onStringRemoved(Lcom/reandroid/arsc/item/StringItem;)V

    .line 75
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->onRemoved()V

    .line 76
    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    .line 77
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->resetCountBytes()V

    const/4 p1, 0x1

    .line 78
    iput-boolean p1, p0, Lcom/reandroid/arsc/list/StringItemList;->mSortRequired:Z

    return-void
.end method

.method public onStringChanged(Ljava/lang/String;Lcom/reandroid/arsc/item/StringItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    .line 119
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 121
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->resetCountBytes()V

    .line 122
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/pool/StringPool;->onStringChanged(Ljava/lang/String;Lcom/reandroid/arsc/item/StringItem;)V

    :cond_0
    const/4 p1, 0x1

    .line 124
    iput-boolean p1, p0, Lcom/reandroid/arsc/list/StringItemList;->mSortRequired:Z

    return-void
.end method

.method onStringEncodingChanged(Z)V
    .locals 3

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 66
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/StringItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/item/StringItem;->setUtf8(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 68
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->resetCountBytes()V

    return-void
.end method

.method public readChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 169
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->resetCountBytes()V

    const/4 p1, 0x0

    .line 170
    iput-boolean p1, p0, Lcom/reandroid/arsc/list/StringItemList;->mSortRequired:Z

    return-void
.end method

.method public setUtf8(Z)V
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/arsc/list/StringItemList;->header:Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->setUtf8(Z)V

    return-void
.end method

.method public sort()V
    .locals 1

    .line 82
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StringItemList;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lcom/reandroid/arsc/list/StringItemList;->mSortRequired:Z

    .line 87
    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p1

    .line 88
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StringItemList;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 90
    invoke-virtual {v1}, Lcom/reandroid/arsc/pool/StringPool;->onSortedInternal()V

    .line 92
    :cond_0
    iput-boolean v0, p0, Lcom/reandroid/arsc/list/StringItemList;->mSortRequired:Z

    return p1
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 0

    .line 179
    invoke-static {p0}, Lcom/reandroid/arsc/container/BlockList;->toJsonArray(Lcom/reandroid/arsc/container/BlockList;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
