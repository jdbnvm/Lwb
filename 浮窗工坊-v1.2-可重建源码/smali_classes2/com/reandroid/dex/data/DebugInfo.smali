.class public Lcom/reandroid/dex/data/DebugInfo;
.super Lcom/reandroid/dex/data/DataItem;
.source "DebugInfo.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/DataItem;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/DebugInfo;",
        ">;"
    }
.end annotation


# static fields
.field private static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/debug/DebugParameterBlock;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final debugKey:Lcom/reandroid/dex/key/DataKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/key/DataKey<",
            "Lcom/reandroid/dex/data/DebugInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

.field private debugParametersArray:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/debug/DebugParameterBlock;",
            ">;"
        }
    .end annotation
.end field

.field private final debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

.field private final lineStart:Lcom/reandroid/dex/base/Ule128Item;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 302
    new-instance v0, Lcom/reandroid/dex/data/DebugInfo$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/DebugInfo$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/DebugInfo;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    const/4 v0, 0x4

    .line 49
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 50
    new-instance v0, Lcom/reandroid/dex/base/Ule128Item;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/base/Ule128Item;-><init>(Z)V

    iput-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    .line 51
    new-instance v2, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v2}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

    .line 53
    new-instance v3, Lcom/reandroid/dex/debug/DebugSequence;

    invoke-direct {v3, v0}, Lcom/reandroid/dex/debug/DebugSequence;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v3, p0, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    const/4 v4, 0x0

    .line 55
    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/data/DebugInfo;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 56
    invoke-virtual {p0, v1, v2}, Lcom/reandroid/dex/data/DebugInfo;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 58
    invoke-virtual {p0, v0, v3}, Lcom/reandroid/dex/data/DebugInfo;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 60
    new-instance v0, Lcom/reandroid/dex/key/DataKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/DataKey;-><init>(Lcom/reandroid/dex/data/DataItem;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugKey:Lcom/reandroid/dex/key/DataKey;

    return-void
.end method

.method private initParametersArray()Lcom/reandroid/arsc/container/BlockList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/debug/DebugParameterBlock;",
            ">;"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-nez v0, :cond_0

    .line 160
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    .line 161
    iput-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x2

    .line 162
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/DebugInfo;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 163
    sget-object p0, Lcom/reandroid/dex/data/DebugInfo;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/container/BlockList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    :cond_0
    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/data/DebugInfo;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 245
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getParameterCount()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DebugInfo;->getParameterCount()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 249
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    iget-object v1, p1, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->compareSequence(Lcom/reandroid/dex/debug/DebugSequence;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 39
    check-cast p1, Lcom/reandroid/dex/data/DebugInfo;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DebugInfo;->compareTo(Lcom/reandroid/dex/data/DebugInfo;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 261
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_3

    .line 264
    check-cast p1, Lcom/reandroid/dex/data/DebugInfo;

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->isEmpty()Z

    move-result v2

    .line 266
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DebugInfo;->isEmpty()Z

    move-result v3

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    if-eqz v2, :cond_2

    return v0

    .line 272
    :cond_2
    iget-object v2, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v2}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v2

    iget-object v3, p1, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v3}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v3

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    iget-object v3, p1, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    .line 273
    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    iget-object p1, p1, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    .line 274
    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method public getDebugParameter(I)Lcom/reandroid/dex/debug/DebugParameterBlock;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 101
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugParameterBlock;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    return-object p0
.end method

.method public getExtraLines()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getExtraLines()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/DataKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/DataKey<",
            "Lcom/reandroid/dex/data/DebugInfo;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugKey:Lcom/reandroid/dex/key/DataKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getKey()Lcom/reandroid/dex/key/DataKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateDebugParameter(I)Lcom/reandroid/dex/debug/DebugParameterBlock;
    .locals 1

    .line 106
    invoke-direct {p0}, Lcom/reandroid/dex/data/DebugInfo;->initParametersArray()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    add-int/lit8 v0, p1, 0x1

    .line 107
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->ensureSize(I)V

    .line 108
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugParameterBlock;

    return-object p0
.end method

.method public getParameterCount()I
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getParameters()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugParameterBlock;",
            ">;"
        }
    .end annotation

    .line 134
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 137
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/DebugInfo;",
            ">;"
        }
    .end annotation

    .line 89
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public hasParameters()Z
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasSequence()Z
    .locals 0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hashCode()I
    .locals 3

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 281
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    .line 282
    iget-object v2, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    mul-int/2addr v0, v1

    if-eqz v2, :cond_0

    .line 285
    invoke-virtual {v2}, Lcom/reandroid/arsc/container/BlockList;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    :cond_0
    mul-int/2addr v0, v1

    .line 288
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public isBlank()Z
    .locals 0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->hasParameters()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->hasSequence()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/DebugInfo;)V
    .locals 5

    if-ne p1, p0, :cond_0

    return-void

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    iget-object v1, p1, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    .line 207
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DebugInfo;->getParameterCount()I

    move-result v0

    .line 208
    iget-object v1, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    if-eqz v0, :cond_1

    .line 210
    invoke-direct {p0}, Lcom/reandroid/dex/data/DebugInfo;->initParametersArray()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v1

    .line 211
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 213
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/data/DebugInfo;->getDebugParameter(I)Lcom/reandroid/dex/debug/DebugParameterBlock;

    move-result-object v3

    .line 214
    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/debug/DebugParameterBlock;

    .line 215
    invoke-virtual {v4, v3}, Lcom/reandroid/dex/debug/DebugParameterBlock;->merge(Lcom/reandroid/dex/debug/DebugParameterBlock;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 218
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->merge(Lcom/reandroid/dex/debug/DebugSequence;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 179
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onPreRefresh()V

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->removeInvalidElements()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 149
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 150
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v0

    if-lez v0, :cond_0

    .line 151
    invoke-direct {p0}, Lcom/reandroid/dex/data/DebugInfo;->initParametersArray()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    .line 152
    iget-object v1, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    .line 153
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 155
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 185
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onRefreshed()V

    .line 187
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    .line 188
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 190
    :goto_0
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    return-void
.end method

.method public onRemove()V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 171
    iput-object v1, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    .line 172
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    .line 174
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->clear()V

    return-void
.end method

.method public removeDebugParameter(I)V
    .locals 2

    .line 111
    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 115
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/debug/DebugParameterBlock;

    if-nez v0, :cond_1

    :cond_0
    return-void

    .line 119
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_2

    .line 120
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 122
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/debug/DebugParameterBlock;->set(I)V

    .line 124
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->refresh()V

    return-void
.end method

.method public removeInvalidElements()V
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->removeInvalid()V

    :cond_0
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 84
    check-cast p1, Lcom/reandroid/dex/key/DataKey;

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DebugInfo;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DebugInfo;->merge(Lcom/reandroid/dex/data/DebugInfo;)V

    return-void
.end method

.method public startsWith(Lcom/reandroid/dex/data/DebugInfo;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 225
    iget-object v2, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v2}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v2

    iget-object v3, p1, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v3}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v3

    if-ne v2, v3, :cond_4

    .line 228
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DebugInfo;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    .line 232
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 235
    :cond_2
    iget-object v0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    iget-object v2, p1, Lcom/reandroid/dex/data/DebugInfo;->debugParametersArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-static {v0, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    .line 238
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->startsWith(Lcom/reandroid/dex/debug/DebugSequence;)Z

    move-result p0

    return p0

    :cond_4
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DebugInfo{lineStart="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/data/DebugInfo;->lineStart:Lcom/reandroid/dex/base/Ule128Item;

    .line 296
    invoke-virtual {v1}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", parameterCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/DebugInfo;->debugParameterCount:Lcom/reandroid/dex/base/Ule128Item;

    .line 297
    invoke-virtual {v1}, Lcom/reandroid/dex/base/Ule128Item;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sequence=("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/data/DebugInfo;->debugSequence:Lcom/reandroid/dex/debug/DebugSequence;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 194
    new-instance v0, Lcom/reandroid/dex/data/DebugInfo$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getParameters()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/data/DebugInfo$1;-><init>(Lcom/reandroid/dex/data/DebugInfo;Ljava/util/Iterator;)V

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
