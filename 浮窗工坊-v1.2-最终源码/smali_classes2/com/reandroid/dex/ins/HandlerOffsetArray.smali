.class public Lcom/reandroid/dex/ins/HandlerOffsetArray;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "HandlerOffsetArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/dex/ins/HandlerOffset;",
        ">;"
    }
.end annotation


# static fields
.field private static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/ins/HandlerOffset;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private itemsStart:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 121
    new-instance v0, Lcom/reandroid/dex/ins/HandlerOffsetArray$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/HandlerOffsetArray$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/ins/HandlerOffsetArray;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/ins/HandlerOffsetArray;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method


# virtual methods
.method public getHandlerOffset(I)Lcom/reandroid/dex/ins/HandlerOffset;
    .locals 5

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/HandlerOffset;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 43
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/HandlerOffset;->getIdx()I

    move-result v2

    if-ne v2, p1, :cond_1

    return-object v0

    .line 46
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 48
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/HandlerOffset;

    .line 49
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/HandlerOffset;->getIdx()I

    move-result v4

    if-ne v4, p1, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method getItemsStart()I
    .locals 0

    .line 77
    iget p0, p0, Lcom/reandroid/dex/ins/HandlerOffsetArray;->itemsStart:I

    return p0
.end method

.method getMinStart()I
    .locals 4

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 83
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getOffset(I)I

    move-result v3

    if-eqz v1, :cond_0

    if-ge v3, v2, :cond_1

    :cond_0
    move v2, v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method getOffset(I)I
    .locals 0

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/HandlerOffset;

    if-eqz p0, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getOffset()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getOrCreate(I)Lcom/reandroid/dex/ins/HandlerOffset;
    .locals 1

    add-int/lit8 v0, p1, 0x1

    .line 35
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->ensureSize(I)V

    .line 36
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getHandlerOffset(I)Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    return-object p0
.end method

.method indexOf(I)I
    .locals 4

    const/4 v0, -0x1

    if-gez p1, :cond_0

    return v0

    .line 67
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 69
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getOffset(I)I

    move-result v3

    if-ne p1, v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public merge(Lcom/reandroid/dex/ins/HandlerOffsetArray;)V
    .locals 4

    if-eq p1, p0, :cond_0

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->size()I

    move-result v0

    .line 101
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 103
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/ins/HandlerOffset;

    .line 104
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/HandlerOffset;

    .line 105
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/ins/HandlerOffset;->merge(Lcom/reandroid/dex/ins/HandlerOffset;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p1

    iput p1, p0, Lcom/reandroid/dex/ins/HandlerOffsetArray;->itemsStart:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->size()I

    move-result v1

    .line 114
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x5b

    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v1, ", "

    invoke-static {p0, v1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    .line 117
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
