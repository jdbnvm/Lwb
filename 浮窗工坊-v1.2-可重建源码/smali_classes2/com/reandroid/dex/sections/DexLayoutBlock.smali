.class public Lcom/reandroid/dex/sections/DexLayoutBlock;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "DexLayoutBlock.java"

# interfaces
.implements Lcom/reandroid/dex/common/FullRefresh;


# instance fields
.field private final extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/MultiMap<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation
.end field

.field private final interfaceMap:Lcom/reandroid/utils/collection/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/MultiMap<",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation
.end field

.field private mTag:Ljava/lang/Object;

.field private final sectionList:Lcom/reandroid/dex/sections/SectionList;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    .line 50
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 51
    new-instance v0, Lcom/reandroid/dex/sections/SectionList;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/SectionList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->sectionList:Lcom/reandroid/dex/sections/SectionList;

    const/4 v1, 0x0

    .line 52
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 54
    new-instance v0, Lcom/reandroid/utils/collection/MultiMap;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/MultiMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;

    .line 55
    new-instance v0, Lcom/reandroid/utils/collection/MultiMap;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/MultiMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->interfaceMap:Lcom/reandroid/utils/collection/MultiMap;

    return-void
.end method

.method public static createDefault([Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)",
            "Lcom/reandroid/dex/sections/DexLayoutBlock;"
        }
    .end annotation

    .line 354
    new-instance v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;-><init>()V

    .line 355
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v1

    .line 356
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object v2

    .line 357
    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/sections/MapList;->getOrCreate(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    .line 358
    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/sections/MapList;->getOrCreate(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    .line 359
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p0, v3

    .line 360
    invoke-virtual {v1, v4}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 362
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object p0

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/MapList;->linkHeader(Lcom/reandroid/dex/header/DexHeader;)V

    return-object v0
.end method

.method private getPreviousLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 1

    .line 198
    const-class v0, Lcom/reandroid/dex/sections/DexContainerBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/DexContainerBlock;

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private loadExtendingClassMap()V
    .locals 4

    .line 97
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/MultiMap;->setInitialSize(I)V

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/ClassId;

    .line 105
    invoke-virtual {v1}, Lcom/reandroid/dex/id/ClassId;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    .line 106
    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/dex/common/DexUtils;->isJavaFramework(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 107
    invoke-virtual {v0, v2, v1}, Lcom/reandroid/utils/collection/MultiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private loadInterfacesMap()V
    .locals 5

    .line 112
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->interfaceMap:Lcom/reandroid/utils/collection/MultiMap;

    .line 113
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/ClassId;

    .line 119
    invoke-virtual {v1}, Lcom/reandroid/dex/id/ClassId;->getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeListKey;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/TypeKey;

    .line 120
    invoke-virtual {v3}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/dex/common/DexUtils;->isJavaFramework(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 121
    invoke-virtual {v0, v3, v1}, Lcom/reandroid/utils/collection/MultiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private updateChecksumAndSignature()V
    .locals 3

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v0

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_2

    .line 175
    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->updateChecksum()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->refresh()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 179
    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->updateSignature()V

    .line 180
    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->updateChecksum()Z

    :cond_1
    return-void

    .line 186
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to update checksums, trial = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private updateHeaderOffset()V
    .locals 2

    .line 189
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getPreviousLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 192
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Lcom/reandroid/dex/header/DexHeader;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    iget-object v0, v0, Lcom/reandroid/dex/header/DexHeader;->fileSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    add-int/2addr v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 195
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0, v1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 93
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->interfaceMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clear()V

    return-void
.end method

.method public clearEmptySections()I
    .locals 0

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clearEmptySections()I

    move-result p0

    return p0
.end method

.method public clearPoolMap()V
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 217
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->interfaceMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clearPoolMap()V

    return-void
.end method

.method public clearPoolMap(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->clearPoolMap(Lcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)Lcom/reandroid/dex/id/ClassId;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 315
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    return-object p0
.end method

.method public getAll(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 225
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 227
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->getAll(Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 229
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getBytes()[B
    .locals 2

    .line 319
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getFileSize()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/common/BytesOutputStream;-><init>(I)V

    .line 321
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->writeBytes(Ljava/io/OutputStream;)I

    .line 322
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public getClonedItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 134
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;
    .locals 1

    .line 302
    const-class v0, Lcom/reandroid/dex/sections/DexContainerBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexContainerBlock;

    return-object p0
.end method

.method public getExtendingClassIds(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 80
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->loadExtendingClassMap()V

    .line 82
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->getAll(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getExtendingOrImplementing(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation

    .line 69
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getExtendingClassIds(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object v0

    .line 70
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getImplementationIds(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p1

    .line 69
    invoke-static {v0, p1}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p1

    .line 71
    new-instance v0, Lcom/reandroid/dex/sections/DexLayoutBlock$1;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock$1;-><init>(Lcom/reandroid/dex/sections/DexLayoutBlock;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getFileSize()I
    .locals 0

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->getFileSize()I

    move-result p0

    return p0
.end method

.method public getHeader()Lcom/reandroid/dex/header/DexHeader;
    .locals 0

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    return-object p0
.end method

.method public getImplementationIds(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->interfaceMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 86
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->loadInterfacesMap()V

    .line 88
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->interfaceMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->getAll(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")TT1;"
        }
    .end annotation

    .line 253
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 255
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->getSectionItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 141
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getMapList()Lcom/reandroid/dex/sections/MapList;
    .locals 0

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object p0

    return-object p0
.end method

.method public getMarkers()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    .line 65
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/sections/Marker;->parse(Lcom/reandroid/dex/sections/Section;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0
.end method

.method public getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0
.end method

.method public getSectionList()Lcom/reandroid/dex/sections/SectionList;
    .locals 0

    .line 272
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->sectionList:Lcom/reandroid/dex/sections/SectionList;

    return-object p0
.end method

.method public getStrings()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation

    .line 127
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 0

    .line 339
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method public getVersion()I
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->getVersion()I

    move-result p0

    return p0
.end method

.method varargs initialize([Lcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 346
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object v0

    .line 348
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/MapList;->getOrCreate(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    .line 349
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/MapList;->getOrCreate(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    .line 350
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->ensureInitialized([Lcom/reandroid/dex/sections/SectionType;)V

    .line 351
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/MapList;->linkHeader(Lcom/reandroid/dex/header/DexHeader;)V

    return-void
.end method

.method public isEmpty()Z
    .locals 3

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    .line 279
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/SectionList;->getOwnedSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 280
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/Section;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return v2

    .line 283
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isMultiLayout()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 285
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->getOwnedSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 286
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    return v2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v2
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z
    .locals 0

    .line 305
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionList;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexLayoutBlock;)Z
    .locals 1

    if-ne p2, p0, :cond_0

    .line 309
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p2

    const-string v0, "Can not merge dex file to self"

    invoke-interface {p1, p0, p2, v0}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/sections/SectionList;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 312
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionList;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/SectionList;)Z

    move-result p0

    return p0
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 152
    invoke-super {p0}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onPreRefresh()V

    .line 153
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->interfaceMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 154
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->extendingClassMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 155
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->updateHeaderOffset()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 159
    invoke-direct {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->updateChecksumAndSignature()V

    return-void
.end method

.method public readBytes(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V
    .locals 0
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

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionList;->readSections(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public refreshFull()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/dex/base/DexException;
        }
    .end annotation

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->onPreRefresh()V

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->sortStrings()Z

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionList;->refreshFull()V

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->onRefreshed()V

    return-void
.end method

.method public removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "TT1;>;)Z"
        }
    .end annotation

    .line 232
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 234
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->removeEntries(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeSelf()V
    .locals 1

    .line 296
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 298
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->remove(Lcom/reandroid/arsc/base/Block;)Z

    :cond_0
    return-void
.end method

.method public removeWithKey(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")Z"
        }
    .end annotation

    .line 246
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 248
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->remove(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeWithKeys(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/Key;",
            ">;)Z"
        }
    .end annotation

    .line 239
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 241
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->removeWithKeys(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    .line 342
    iput-object p1, p0, Lcom/reandroid/dex/sections/DexLayoutBlock;->mTag:Ljava/lang/Object;

    return-void
.end method

.method public setVersion(I)V
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/header/DexHeader;->setVersion(I)V

    return-void
.end method

.method public sortSection([Lcom/reandroid/dex/sections/SectionType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->refresh()V

    .line 206
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/SectionList;->sortSection([Lcom/reandroid/dex/sections/SectionType;)V

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->refresh()V

    return-void
.end method

.method public sortStrings()Z
    .locals 0

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->sortStrings()Z

    move-result p0

    return p0
.end method

.method transferSharedSectionsFrom(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 0

    if-eq p1, p0, :cond_0

    .line 292
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->transferSharedSectionsFrom(Lcom/reandroid/dex/sections/SectionList;)V

    :cond_0
    return-void
.end method

.method public write(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p1

    .line 333
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->writeBytes(Ljava/io/OutputStream;)I

    .line 334
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method
