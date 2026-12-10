.class public Lcom/reandroid/dex/sections/DexContainerBlock;
.super Lcom/reandroid/arsc/container/BlockList;
.source "DexContainerBlock.java"

# interfaces
.implements Lcom/reandroid/dex/common/FullRefresh;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/dex/sections/DexLayoutBlock;",
        ">;",
        "Lcom/reandroid/dex/common/FullRefresh;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/sections/DexLayoutBlock;",
        ">;"
    }
.end annotation


# instance fields
.field private layoutBlockChangedListener:Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;

.field private mReading:Z

.field private mSimpleName:Ljava/lang/String;

.field private mTag:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    return-void
.end method

.method private clearUnusedItems()I
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 79
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionList;->clearUnused()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private clearUsageTypes()V
    .locals 2

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 85
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/Section;

    .line 86
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/Section;->clearUsageTypes()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static createDefault()Lcom/reandroid/dex/sections/DexContainerBlock;
    .locals 1

    .line 348
    new-instance v0, Lcom/reandroid/dex/sections/DexContainerBlock;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/DexContainerBlock;-><init>()V

    .line 349
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->createNextDefault()Lcom/reandroid/dex/sections/DexLayoutBlock;

    return-object v0
.end method

.method private fixMinimumVersion()V
    .locals 3

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isMultiLayout()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 152
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getVersion()I

    move-result v1

    const/16 v2, 0x29

    if-ge v1, v2, :cond_0

    .line 153
    invoke-virtual {v0, v2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->setVersion(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getCheckSums()[I
    .locals 4

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result v0

    .line 183
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 185
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/sections/DexContainerBlock;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 186
    invoke-virtual {v3}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v3

    iget-object v3, v3, Lcom/reandroid/dex/header/DexHeader;->checksum:Lcom/reandroid/dex/header/DexChecksum;

    invoke-virtual {v3}, Lcom/reandroid/dex/header/DexChecksum;->getValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static isDexFile(Lcom/reandroid/dex/header/DexHeader;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 374
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/header/DexHeader;->magic:Lcom/reandroid/dex/header/Magic;

    invoke-virtual {v1}, Lcom/reandroid/dex/header/Magic;->isValid()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 377
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->getVersion()I

    move-result p0

    if-lez p0, :cond_2

    const/16 v1, 0x3e8

    if-ge p0, v1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public static isDexFile(Ljava/io/File;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 361
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 365
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/dex/header/DexHeader;->readHeader(Ljava/io/File;)Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isDexFile(Lcom/reandroid/dex/header/DexHeader;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return v0
.end method

.method public static isDexFile(Ljava/io/InputStream;)Z
    .locals 0

    .line 355
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/dex/header/DexHeader;->readHeader(Ljava/io/InputStream;)Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isDexFile(Lcom/reandroid/dex/header/DexHeader;)Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getSections$0(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionList;)Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 284
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0
.end method

.method private notifyAdded(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 0

    .line 215
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->layoutBlockChangedListener:Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;

    if-eqz p0, :cond_0

    .line 217
    invoke-interface {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;->onLayoutAdded(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    :cond_0
    return-void
.end method

.method private notifyLayoutsCleared()V
    .locals 0

    .line 227
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->layoutBlockChangedListener:Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;

    if-eqz p0, :cond_0

    .line 229
    invoke-interface {p0}, Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;->onLayoutsCleared()V

    :cond_0
    return-void
.end method

.method private notifyRemoved(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 0

    .line 221
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->layoutBlockChangedListener:Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;

    if-eqz p0, :cond_0

    .line 223
    invoke-interface {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;->onLayoutRemoved(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    :cond_0
    return-void
.end method

.method private onCreatedNew(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 1

    .line 141
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getIndex()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 144
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->fixMinimumVersion()V

    const/4 v0, 0x0

    .line 145
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getVersion()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->setVersion(I)V

    return-void
.end method

.method private refreshFullLayouts()V
    .locals 1

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clearUnused()I

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clearEmptyLayouts()V

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 194
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->refreshFull()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private transferSharedToLast()V
    .locals 4

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-lt v0, v1, :cond_0

    .line 259
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 261
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/sections/DexContainerBlock;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/sections/DexLayoutBlock;->transferSharedSectionsFrom(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic add(ILcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 35
    check-cast p2, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexContainerBlock;->add(ILcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-void
.end method

.method public add(ILcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 0

    .line 110
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->add(ILcom/reandroid/arsc/base/Block;)V

    .line 111
    invoke-direct {p0, p2}, Lcom/reandroid/dex/sections/DexContainerBlock;->notifyAdded(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-void
.end method

.method public bridge synthetic add(Lcom/reandroid/arsc/base/Block;)Z
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->add(Lcom/reandroid/dex/sections/DexLayoutBlock;)Z

    move-result p0

    return p0
.end method

.method public add(Lcom/reandroid/dex/sections/DexLayoutBlock;)Z
    .locals 1

    .line 104
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    move-result v0

    .line 105
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->notifyAdded(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return v0
.end method

.method public clear()V
    .locals 0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clearChildes()V

    return-void
.end method

.method public clearChildes()V
    .locals 0

    .line 115
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    .line 116
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->notifyLayoutsCleared()V

    return-void
.end method

.method public clearEmptyLayouts()V
    .locals 1

    .line 91
    new-instance v0, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public clearEmptySections()V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->clearEmptySections()I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearUnused()I
    .locals 2

    const/4 v0, 0x0

    .line 66
    :goto_0
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clearUsageTypes()V

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->refresh()V

    .line 68
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->clearUnusedItems()I

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0
.end method

.method public combineFrom(Lcom/reandroid/dex/sections/DexContainerBlock;)V
    .locals 1

    .line 321
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 322
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->combineFrom(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public combineFrom(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 1

    .line 307
    sget-object v0, Lcom/reandroid/dex/sections/MergeOptions;->DEFAULT:Lcom/reandroid/dex/sections/MergeOptions;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-void
.end method

.method public combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexContainerBlock;)V
    .locals 1

    .line 326
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 327
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public combineFrom(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 2

    .line 310
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/DexContainerBlock;->containsExact(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 313
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getLast()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    if-eqz v0, :cond_0

    .line 314
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 315
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->createNextDefault()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    .line 317
    :cond_1
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexLayoutBlock;)Z

    .line 318
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->fixMinimumVersion()V

    :cond_2
    return-void
.end method

.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->createNext()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 1

    .line 121
    new-instance v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;-><init>()V

    .line 122
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->add(Lcom/reandroid/dex/sections/DexLayoutBlock;)Z

    .line 123
    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->onCreatedNew(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-object v0
.end method

.method public createNextDefault()Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 2

    .line 133
    new-instance v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;-><init>()V

    .line 134
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->add(Lcom/reandroid/dex/sections/DexLayoutBlock;)Z

    .line 135
    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->onCreatedNew(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    .line 136
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->getR8Order()[Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->initialize([Lcom/reandroid/dex/sections/SectionType;)V

    .line 137
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->transferSharedToLast()V

    return-object v0
.end method

.method public ensureSize(I)V
    .locals 1

    .line 128
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result v0

    if-ge v0, p1, :cond_0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->createNextDefault()Lcom/reandroid/dex/sections/DexLayoutBlock;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getBytes()[B
    .locals 2

    .line 274
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getFileSize()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/common/BytesOutputStream;-><init>(I)V

    .line 276
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->writeBytes(Ljava/io/OutputStream;)I

    .line 277
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public getFileSize()I
    .locals 2

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 268
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getFileSize()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getSectionLists()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/SectionList;",
            ">;"
        }
    .end annotation

    .line 287
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;>;"
        }
    .end annotation

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getSectionLists()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 0

    .line 331
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->mSimpleName:Ljava/lang/String;

    return-object p0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 0

    .line 337
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method public getVersion()I
    .locals 0

    .line 295
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getFirst()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    if-eqz p0, :cond_0

    .line 297
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getVersion()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasMultiLayoutVersion()Z
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getVersion()I

    move-result p0

    const/16 v0, 0x29

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 56
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public isMultiLayout()Z
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isReading()Z
    .locals 0

    .line 291
    iget-boolean p0, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->mReading:Z

    return p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 200
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onPreRefresh()V

    .line 201
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->fixMinimumVersion()V

    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->onPreRemove(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 0

    .line 210
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    .line 211
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->notifyRemoved(Lcom/reandroid/dex/sections/DexLayoutBlock;)V

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 205
    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onRefreshed()V

    return-void
.end method

.method public readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 242
    iput-boolean v0, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->mReading:Z

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 245
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/sections/DexContainerBlock;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 246
    invoke-virtual {v3, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 248
    :cond_0
    :goto_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->createNext()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    goto :goto_1

    .line 251
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->transferSharedToLast()V

    .line 252
    iput-boolean v1, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->mReading:Z

    return-void
.end method

.method public readChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 239
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public refreshFull()V
    .locals 5

    .line 161
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getCheckSums()[I

    move-result-object v0

    .line 162
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v1, v3, :cond_0

    move v3, v2

    .line 163
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->size()I

    move-result v1

    :goto_0
    if-ge v2, v1, :cond_2

    .line 165
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->refreshFullLayouts()V

    if-eqz v3, :cond_1

    .line 167
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getCheckSums()[I

    move-result-object v4

    .line 168
    invoke-static {v0, v4}, Lcom/reandroid/utils/collection/ArrayUtil;->areEqual([I[I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->refresh()V

    .line 173
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getCheckSums()[I

    move-result-object v0

    .line 174
    invoke-static {v4, v0}, Lcom/reandroid/utils/collection/ArrayUtil;->areEqual([I[I)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setLayoutBlockChangedListener(Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->layoutBlockChangedListener:Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;

    return-void
.end method

.method public setSimpleName(Ljava/lang/String;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->mSimpleName:Ljava/lang/String;

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/reandroid/dex/sections/DexContainerBlock;->mTag:Ljava/lang/Object;

    return-void
.end method

.method public setVersion(I)V
    .locals 1

    .line 302
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 303
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->setVersion(I)V

    goto :goto_0

    :cond_0
    return-void
.end method
