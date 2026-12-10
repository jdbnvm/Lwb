.class public Lcom/reandroid/dex/debug/DebugSequence;
.super Lcom/reandroid/dex/base/FixedDexContainer;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/base/FixedDexContainer;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/debug/DebugElementBlock;",
        ">;"
    }
.end annotation


# instance fields
.field private elementList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation
.end field

.field private final lineStart:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/FixedDexContainer;-><init>(I)V

    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugSequence;->lineStart:Lcom/reandroid/arsc/item/IntegerReference;

    const/4 p1, 0x1

    sget-object v0, Lcom/reandroid/dex/debug/DebugEndSequence;->INSTANCE:Lcom/reandroid/dex/debug/DebugEndSequence;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/debug/DebugSequence;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private cacheValues()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-virtual {v2, p0, v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->cacheValues(Lcom/reandroid/dex/debug/DebugSequence;Lcom/reandroid/dex/debug/DebugElementBlock;)V

    move-object v1, v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getElementList()Lcom/reandroid/arsc/container/BlockList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSequence;->elementList:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/reandroid/arsc/container/BlockList;->empty()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getAtAddress$0(ILcom/reandroid/dex/debug/DebugElementBlock;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getExtraLines$1(Lcom/reandroid/dex/debug/DebugElementBlock;)Z
    .locals 0

    instance-of p0, p0, Lcom/reandroid/dex/debug/DebugAdvance;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$iterator$2(Lcom/reandroid/dex/debug/DebugElementType;Lcom/reandroid/dex/debug/DebugElementBlock;)Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v0

    if-ne v0, p0, :cond_0

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private readNext(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/debug/DebugElementType;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            ")",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/dex/debug/DebugElementType;->readFlag(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/debug/DebugElementType;->END_SEQUENCE:Lcom/reandroid/dex/debug/DebugElementType;

    if-ne v0, v1, :cond_0

    sget-object p0, Lcom/reandroid/dex/debug/DebugEndSequence;->INSTANCE:Lcom/reandroid/dex/debug/DebugEndSequence;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/debug/DebugElementType;->newDebugBlock()Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v1

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->unlockElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    move-object p0, v1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-object v0
.end method

.method private removeInternal(Lcom/reandroid/dex/debug/DebugElementBlock;)Z
    .locals 1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/debug/DebugElementBlock;->onPreRemove(Lcom/reandroid/dex/debug/DebugSequence;)V

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->setIndex(I)V

    :cond_0
    return p0
.end method

.method private unlockElementList()Lcom/reandroid/arsc/container/BlockList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSequence;->elementList:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/reandroid/arsc/container/BlockList;->isImmutableEmpty(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/debug/DebugSequence;->elementList:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/debug/DebugSequence;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method private updateValues()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-virtual {v2, p0, v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->updateValues(Lcom/reandroid/dex/debug/DebugSequence;Lcom/reandroid/dex/debug/DebugElementBlock;)V

    move-object v1, v2

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(ILcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->unlockElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->add(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public add(Lcom/reandroid/dex/debug/DebugElementBlock;)Z
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/dex/debug/DebugEndSequence;

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->unlockElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public clear()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    return-void
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public compareSequence(Lcom/reandroid/dex/debug/DebugSequence;)I
    .locals 4

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-ne p1, p0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/debug/DebugElementBlock;->compareElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I

    move-result v2

    if-eqz v2, :cond_2

    return v2

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_5

    return v0

    :cond_5
    return v1
.end method

.method public createAtPosition(Lcom/reandroid/dex/debug/DebugElementType;I)Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">(",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "TT1;>;I)TT1;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementType;->newDebugBlock()Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/debug/DebugSequence;->add(ILcom/reandroid/dex/debug/DebugElementBlock;)V

    return-object p1
.end method

.method public createNext(Lcom/reandroid/dex/debug/DebugElementType;)Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">(",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "TT1;>;)TT1;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->END_SEQUENCE:Lcom/reandroid/dex/debug/DebugElementType;

    if-ne p1, v0, :cond_0

    sget-object p0, Lcom/reandroid/dex/debug/DebugEndSequence;->INSTANCE:Lcom/reandroid/dex/debug/DebugEndSequence;

    return-object p0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugElementType;->newDebugBlock()Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->add(Lcom/reandroid/dex/debug/DebugElementBlock;)Z

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_3

    check-cast p1, Lcom/reandroid/dex/debug/DebugSequence;

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-nez p0, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)V
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getDebugElements()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliDebugElement;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/debug/DebugSequence;->createNext(Lcom/reandroid/dex/debug/DebugElementType;)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugElementBlock;

    return-object p0
.end method

.method public getAtAddress(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getExtraLines()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/FilterIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/collection/FilterIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public getLineStart()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugSequence;->lineStart:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getOrCreateAtAddress(Lcom/reandroid/dex/debug/DebugElementType;I)Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">(",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "TT1;>;I)TT1;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->iterator(Lcom/reandroid/dex/debug/DebugElementType;)Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-virtual {v2}, Lcom/reandroid/dex/debug/DebugElementBlock;->getTargetAddress()I

    move-result v3

    if-ne v3, p2, :cond_0

    return-object v2

    :cond_0
    if-gt v3, p2, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->getIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/debug/DebugSequence;->createAtPosition(Lcom/reandroid/dex/debug/DebugElementType;I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/debug/DebugElementBlock;->setTargetAddress(I)V

    return-object p0
.end method

.method public getVisible()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    mul-int/lit8 v0, v0, 0x1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->hashCode()I

    move-result v1

    mul-int/lit8 v1, v1, 0x1f

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public isEmpty()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isRemoved()Z
    .locals 1

    const-class v0, Lcom/reandroid/dex/data/DebugInfo;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugSequence;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DebugInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->isRemoved()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Lcom/reandroid/dex/debug/DebugElementType;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">(",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/debug/DebugElementType;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/debug/DebugSequence;)V
    .locals 4

    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugSequence;->lineStart:Lcom/reandroid/arsc/item/IntegerReference;

    iget-object v1, p1, Lcom/reandroid/dex/debug/DebugSequence;->lineStart:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugSequence;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->unlockElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/BlockList;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/debug/DebugElementBlock;->getElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/debug/DebugSequence;->createNext(Lcom/reandroid/dex/debug/DebugElementType;)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/reandroid/dex/debug/DebugElementBlock;->merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->cacheValues()V

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->trimToSize()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->read()I

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->unlockElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->unlockElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/container/BlockList;->ensureCapacity(I)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->readNext(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v1

    :goto_1
    sget-object v2, Lcom/reandroid/dex/debug/DebugElementType;->END_SEQUENCE:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/debug/DebugElementType;->is(Lcom/reandroid/dex/debug/DebugElementType;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->readNext(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v1

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->trimToSize()V

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->cacheValues()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/debug/DebugElementBlock;)Z
    .locals 1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->removeInternal(Lcom/reandroid/dex/debug/DebugElementBlock;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->updateValues()V

    :cond_0
    return p1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/debug/DebugSequence;->removeInternal(Lcom/reandroid/dex/debug/DebugElementBlock;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->updateValues()V

    :cond_2
    return v0
.end method

.method public removeInvalid()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugSequence;->get(I)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/debug/DebugElementBlock;->isValid()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/debug/DebugSequence;->remove(Lcom/reandroid/dex/debug/DebugElementBlock;)Z

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setLineStart(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getLineStart()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->setLineStartInternal(I)V

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->cacheValues()V

    return-void
.end method

.method setLineStartInternal(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugSequence;->lineStart:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public size()I
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0
.end method

.method public startsWith(Lcom/reandroid/dex/debug/DebugSequence;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/debug/DebugElementBlock;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/2addr p0, v1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "start="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/debug/DebugSequence;->lineStart:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", elements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getElementList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    new-instance v0, Lcom/reandroid/dex/debug/DebugSequence$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/debug/DebugSequence$1;-><init>(Lcom/reandroid/dex/debug/DebugSequence;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public visibleSize()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugSequence;->getVisible()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method
