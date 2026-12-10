.class public Lcom/reandroid/dex/sections/Section;
.super Lcom/reandroid/dex/base/FixedDexContainer;
.source "Section.java"

# interfaces
.implements Lcom/reandroid/dex/base/DexArraySupplier;
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/common/FullRefresh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">",
        "Lcom/reandroid/dex/base/FixedDexContainer;",
        "Lcom/reandroid/dex/base/DexArraySupplier<",
        "TT;>;",
        "Lcom/reandroid/arsc/base/OffsetSupplier;",
        "Ljava/lang/Iterable<",
        "TT;>;",
        "Lcom/reandroid/dex/common/FullRefresh;"
    }
.end annotation


# instance fields
.field private dexSectionPool:Lcom/reandroid/dex/pool/DexSectionPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final itemArray:Lcom/reandroid/dex/sections/SectionArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionArray<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final sectionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)V"
        }
    .end annotation

    .line 54
    new-instance v0, Lcom/reandroid/dex/sections/SectionArray;

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/dex/sections/SectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    invoke-direct {p0, p2, v0}, Lcom/reandroid/dex/sections/Section;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionArray;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/sections/SectionArray<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x2

    .line 46
    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/FixedDexContainer;-><init>(I)V

    .line 47
    iput-object p1, p0, Lcom/reandroid/dex/sections/Section;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 48
    iput-object p2, p0, Lcom/reandroid/dex/sections/Section;->itemArray:Lcom/reandroid/dex/sections/SectionArray;

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/SectionType;->sectionAlignment()I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/dex/sections/Section;->fixedAligner(I)Lcom/reandroid/dex/base/DexPositionAlign;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/dex/sections/Section;->sectionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    const/4 v0, 0x0

    .line 50
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/sections/Section;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 51
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/Section;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private static fixedAligner(I)Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 1

    .line 315
    new-instance v0, Lcom/reandroid/dex/sections/Section$1;

    invoke-direct {v0, p0, p0}, Lcom/reandroid/dex/sections/Section$1;-><init>(II)V

    return-object v0
.end method

.method static synthetic lambda$clearUnused$0(Lcom/reandroid/dex/common/SectionItem;)Z
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getUsageType()I

    move-result p0

    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public addCountAndOffset(Lcom/reandroid/dex/base/IntegerPair;)V
    .locals 0

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->addCountAndOffset(Lcom/reandroid/dex/base/IntegerPair;)V

    return-void
.end method

.method public arrayIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public clear()V
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->clearPoolMap()V

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->clear()V

    return-void
.end method

.method public clearDuplicates()I
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/pool/DexSectionPool;->clearDuplicates()I

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->refresh()V

    :cond_0
    return v0
.end method

.method public clearPoolMap()V
    .locals 1

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getLoadedPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {v0}, Lcom/reandroid/dex/pool/DexSectionPool;->clear()V

    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Lcom/reandroid/dex/sections/Section;->dexSectionPool:Lcom/reandroid/dex/pool/DexSectionPool;

    :cond_0
    return-void
.end method

.method clearUnused()I
    .locals 2

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result v0

    .line 68
    new-instance v1, Lcom/reandroid/dex/sections/Section$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/reandroid/dex/sections/Section$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/Section;->removeEntries(Ljava/util/function/Predicate;)Z

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method clearUsageTypes()V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/base/UsageMarker;->clearUsageTypes(Ljava/util/Iterator;)V

    return-void
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method compareOffset(Lcom/reandroid/dex/sections/Section;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;)I"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 258
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method public createItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/SectionItem;

    return-object p0
.end method

.method createPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "TT;>;"
        }
    .end annotation

    .line 153
    new-instance v0, Lcom/reandroid/dex/pool/DexSectionPool;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/pool/DexSectionPool;-><init>(Lcom/reandroid/dex/sections/Section;)V

    return-object v0
.end method

.method public get(I)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/SectionItem;

    return-object p0
.end method

.method public get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/SectionItem;

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->get(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0
.end method

.method public getAll(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->getAll(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getBytes()[B
    .locals 1

    .line 298
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    invoke-direct {v0}, Lcom/reandroid/common/BytesOutputStream;-><init>()V

    .line 300
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/Section;->writeBytes(Ljava/io/OutputStream;)I

    .line 301
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 304
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getCount()I

    move-result p0

    return p0
.end method

.method public getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;
    .locals 0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getCountAndOffset()Lcom/reandroid/dex/base/IntegerPair;

    move-result-object p0

    return-object p0
.end method

.method public getItemArray()Lcom/reandroid/dex/sections/SectionArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionArray<",
            "TT;>;"
        }
    .end annotation

    .line 199
    iget-object p0, p0, Lcom/reandroid/dex/sections/Section;->itemArray:Lcom/reandroid/dex/sections/SectionArray;

    return-object p0
.end method

.method public getLoadedPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "TT;>;"
        }
    .end annotation

    .line 149
    iget-object p0, p0, Lcom/reandroid/dex/sections/Section;->dexSectionPool:Lcom/reandroid/dex/pool/DexSectionPool;

    return-object p0
.end method

.method getNextSection()Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;"
        }
    .end annotation

    .line 232
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 234
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->indexOf(Lcom/reandroid/dex/sections/Section;)I

    move-result p0

    if-ltz p0, :cond_0

    add-int/lit8 p0, p0, 0x1

    .line 236
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->get(I)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOffset()I
    .locals 0

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0
.end method

.method public getPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/pool/DexSectionPool<",
            "TT;>;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lcom/reandroid/dex/sections/Section;->dexSectionPool:Lcom/reandroid/dex/pool/DexSectionPool;

    if-nez v0, :cond_0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->createPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object v0

    .line 143
    iput-object v0, p0, Lcom/reandroid/dex/sections/Section;->dexSectionPool:Lcom/reandroid/dex/pool/DexSectionPool;

    .line 144
    invoke-virtual {v0}, Lcom/reandroid/dex/pool/DexSectionPool;->load()V

    :cond_0
    return-object v0
.end method

.method getPreviousSection()Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;"
        }
    .end annotation

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->indexOf(Lcom/reandroid/dex/sections/Section;)I

    move-result p0

    if-ltz p0, :cond_0

    add-int/lit8 p0, p0, -0x1

    .line 246
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->get(I)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionItem(I)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/SectionItem;

    return-object p0
.end method

.method public getSectionList()Lcom/reandroid/dex/sections/SectionList;
    .locals 1

    .line 252
    const-class v0, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/Section;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/SectionList;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation

    .line 160
    iget-object p0, p0, Lcom/reandroid/dex/sections/Section;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected isValidOffset(I)Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    sget-object p1, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    if-lez p1, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 220
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method keyChanged(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getLoadedPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 135
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, v0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->updateKey(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 272
    invoke-super {p0}, Lcom/reandroid/dex/base/FixedDexContainer;->onPreRefresh()V

    .line 273
    new-instance v0, Lcom/reandroid/dex/sections/Section$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/Section$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/Section;->removeEntries(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/reandroid/dex/sections/Section;->sectionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/DexPositionAlign;->setAlignment(I)V

    .line 119
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/FixedDexContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 2

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result v0

    .line 279
    iget-object v1, p0, Lcom/reandroid/dex/sections/Section;->sectionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/base/DexPositionAlign;->align(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 281
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/Section;->onRefreshed(I)V

    .line 282
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->clearPoolMap()V

    return-void
.end method

.method onRefreshed(I)V
    .locals 1

    .line 286
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionArray;->countBytes()I

    move-result v0

    add-int/2addr p1, v0

    .line 287
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->updateNextSection(I)V

    return-void
.end method

.method onRemove(Lcom/reandroid/dex/sections/SectionList;)V
    .locals 1

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->clear()V

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/sections/MapList;->remove(Lcom/reandroid/dex/sections/SectionType;)V

    const/4 p1, 0x0

    .line 102
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p1, -0x1

    .line 103
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->setIndex(I)V

    return-void
.end method

.method onRemoving(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 290
    iget-object p0, p0, Lcom/reandroid/dex/sections/Section;->dexSectionPool:Lcom/reandroid/dex/pool/DexSectionPool;

    if-eqz p0, :cond_0

    .line 292
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->remove(Lcom/reandroid/dex/common/SectionItem;)V

    :cond_0
    return-void
.end method

.method public refreshFull()V
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->clearPoolMap()V

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionArray;->refreshFull()V

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->sort()Z

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->refresh()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public removeEntries(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeSelf()V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->remove(Lcom/reandroid/dex/sections/Section;)V

    :cond_0
    return-void
.end method

.method public removeWithKeys(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)Z"
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public sort()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassCastException;
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionArray;->getFirst()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    .line 203
    instance-of v0, v0, Ljava/lang/Comparable;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 206
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparatorUnchecked()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/Section;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionArray;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", offset = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", count = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 310
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method updateNextSection(I)V
    .locals 0

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getNextSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method
