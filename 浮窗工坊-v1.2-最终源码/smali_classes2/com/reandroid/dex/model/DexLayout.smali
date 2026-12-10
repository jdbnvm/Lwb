.class public Lcom/reandroid/dex/model/DexLayout;
.super Ljava/lang/Object;
.source "DexLayout.java"

# interfaces
.implements Lcom/reandroid/dex/model/DexClassModule;
.implements Ljava/io/Closeable;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/model/DexClassModule;",
        "Ljava/io/Closeable;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/model/DexClass;",
        ">;"
    }
.end annotation


# static fields
.field public static final DIRECTORY_PREFIX:Ljava/lang/String;


# instance fields
.field private closed:Z

.field private final dexFile:Lcom/reandroid/dex/model/DexFile;

.field private final dexLayoutBlock:Lcom/reandroid/dex/sections/DexLayoutBlock;


# direct methods
.method public static synthetic $r8$lambda$kcCBH9XntkmpRemVcbnPEDzFtGo(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->create(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 475
    const-string v0, "layout."

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/model/DexLayout;->DIRECTORY_PREFIX:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/model/DexFile;Lcom/reandroid/dex/sections/DexLayoutBlock;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/reandroid/dex/model/DexLayout;->dexFile:Lcom/reandroid/dex/model/DexFile;

    .line 48
    iput-object p2, p0, Lcom/reandroid/dex/model/DexLayout;->dexLayoutBlock:Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 49
    invoke-virtual {p2, p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method private create(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;
    .locals 1

    .line 182
    new-instance v0, Lcom/reandroid/dex/model/DexClass;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexClass;-><init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V

    return-object v0
.end method

.method public static findDexFile(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexLayout;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 462
    :cond_0
    const-class v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-static {p0}, Lcom/reandroid/dex/model/DexLayout;->findDexFile(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0
.end method

.method public static findDexFile(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/model/DexLayout;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 468
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 469
    instance-of v1, p0, Lcom/reandroid/dex/model/DexLayout;

    if-nez v1, :cond_1

    return-object v0

    .line 472
    :cond_1
    check-cast p0, Lcom/reandroid/dex/model/DexLayout;

    return-object p0
.end method

.method private requireNotClosed()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 405
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->isClosed()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 406
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addMarker(Lcom/reandroid/dex/sections/Marker;)V
    .locals 1

    .line 201
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Marker;->getStringId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-nez v0, :cond_0

    .line 203
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexLayout;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    .line 204
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->createItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    .line 205
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/Marker;->setStringId(Lcom/reandroid/dex/id/StringId;)V

    .line 207
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Marker;->save()V

    return-void
.end method

.method public clearDuplicateData()I
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clearDuplicateData()I

    move-result p0

    return p0
.end method

.method public clearPoolMap()V
    .locals 0

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->clearPoolMap()V

    return-void
.end method

.method public close()V
    .locals 1

    .line 414
    iget-boolean v0, p0, Lcom/reandroid/dex/model/DexLayout;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 415
    iput-boolean v0, p0, Lcom/reandroid/dex/model/DexLayout;->closed:Z

    .line 416
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->clear()V

    :cond_0
    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexClass;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 331
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexLayout;->requireNotClosed()V

    .line 332
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliClass;-><init>()V

    .line 333
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 334
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexLayout;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    .line 335
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    return-object p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)Lcom/reandroid/dex/model/DexClass;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 339
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexLayout;->requireNotClosed()V

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)Lcom/reandroid/dex/id/ClassId;

    move-result-object p1

    .line 341
    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->create(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public fromSmaliAll(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 324
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 325
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 326
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->fromSmali(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexClass;

    .line 327
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getBytes()[B
    .locals 1

    .line 369
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 372
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    .line 373
    new-array p0, p0, [B

    return-object p0

    .line 375
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
    .locals 1

    .line 147
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexLayout;->getItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/ClassId;

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 151
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->create(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public getDexClasses(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 155
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/function/Predicate;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexLayout;->getItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexLayout;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexClassesCloned(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 159
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 160
    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/function/Predicate;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexLayout;->getClonedItemsIfKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexLayout;)V

    .line 159
    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDexClassesCountForDebug()I
    .locals 1

    .line 421
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexLayout;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 423
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result p0

    return p0

    .line 425
    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexLayout;->getSectionInfo(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/model/DexSectionInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 427
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getCount()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getDexFile()Lcom/reandroid/dex/model/DexFile;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/reandroid/dex/model/DexLayout;->dexFile:Lcom/reandroid/dex/model/DexFile;

    return-object p0
.end method

.method public getDexInstructions()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 233
    new-instance v0, Lcom/reandroid/dex/model/DexLayout$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexClasses()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexLayout$1;-><init>(Lcom/reandroid/dex/model/DexLayout;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexInstructionsCloned()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 241
    new-instance v0, Lcom/reandroid/dex/model/DexLayout$2;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexClassesCloned()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/model/DexLayout$2;-><init>(Lcom/reandroid/dex/model/DexLayout;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 0

    .line 261
    iget-object p0, p0, Lcom/reandroid/dex/model/DexLayout;->dexLayoutBlock:Lcom/reandroid/dex/sections/DexLayoutBlock;

    return-object p0
.end method

.method public getExtendingClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getExtendingClassIds(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexLayout;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getImplementClasses(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getImplementationIds(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/DexLayout;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getIndex()I

    move-result p0

    return p0
.end method

.method public getMarkers()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/reandroid/dex/model/DexLayout;->DIRECTORY_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOffset()I
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexHeader;->getOffset()I

    move-result p0

    return p0
.end method

.method public getOrCreateClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;
    .locals 1

    .line 111
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->searchClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 115
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->getOrCreateClassId(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/id/ClassId;

    move-result-object p1

    .line 116
    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->create(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateClassId(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/id/ClassId;
    .locals 1

    .line 169
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexLayout;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    .line 170
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/ClassId;

    if-eqz v0, :cond_0

    return-object v0

    .line 174
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getOrCreateClassData()Lcom/reandroid/dex/data/ClassData;

    .line 176
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/ClassId;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    .line 177
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/dex/common/DexUtils;->toSourceFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->setSourceFile(Ljava/lang/String;)V

    .line 178
    sget-object p1, Lcom/reandroid/dex/common/AccessFlag;->PUBLIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    return-object p0
.end method

.method public getOrCreateMarker()Lcom/reandroid/dex/sections/Marker;
    .locals 2

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getMarkers()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/Marker;

    if-eqz v0, :cond_0

    return-object v0

    .line 189
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/sections/Marker;->createR8()Lcom/reandroid/dex/sections/Marker;

    move-result-object v0

    .line 190
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexLayout;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->createItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    .line 193
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/Marker;->setStringId(Lcom/reandroid/dex/id/StringId;)V

    .line 195
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Marker;->save()V

    return-object v0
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

    .line 254
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0
.end method

.method public getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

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

    .line 250
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0
.end method

.method public getSectionInfo()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexSectionInfo;",
            ">;"
        }
    .end annotation

    .line 215
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object v0

    .line 216
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/DexLayout;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getVersion()I
    .locals 0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getVersion()I

    move-result p0

    return p0
.end method

.method public isClosed()Z
    .locals 0

    .line 410
    iget-boolean p0, p0, Lcom/reandroid/dex/model/DexLayout;->closed:Z

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public isMultiLayoutEntry()Z
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isMultiLayout()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;"
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexClasses()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$getSectionInfo$1$com-reandroid-dex-model-DexLayout(Lcom/reandroid/dex/sections/MapItem;)Lcom/reandroid/dex/model/DexSectionInfo;
    .locals 1

    .line 217
    new-instance v0, Lcom/reandroid/dex/model/DexSectionInfo;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexSectionInfo;-><init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/sections/MapItem;)V

    return-object v0
.end method

.method synthetic lambda$removeClasses$0$com-reandroid-dex-model-DexLayout(Ljava/util/function/Predicate;Lcom/reandroid/dex/id/ClassId;)Z
    .locals 0

    .line 130
    invoke-direct {p0, p2}, Lcom/reandroid/dex/model/DexLayout;->create(Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/id/ClassId;)Z
    .locals 2

    .line 274
    new-instance v0, Lcom/reandroid/dex/model/DexMergeOptions;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>(Z)V

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexLayout;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/model/DexClass;)Z
    .locals 2

    .line 268
    new-instance v0, Lcom/reandroid/dex/model/DexMergeOptions;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/model/DexMergeOptions;-><init>(Z)V

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexLayout;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z
    .locals 0

    .line 277
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexClass;)Z
    .locals 0

    .line 271
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/model/DexLayout;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/model/DexLayout;)Z
    .locals 1

    if-eqz p2, :cond_0

    .line 280
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 283
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/DexLayoutBlock;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public modules()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexClassModule;",
            ">;"
        }
    .end annotation

    .line 121
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public parseSmaliDirectory(Lcom/reandroid/dex/smali/SmaliReaderSetting;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexLayout;->requireNotClosed()V

    .line 290
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 293
    new-instance v0, Lcom/reandroid/utils/io/FileIterator;

    const-string v1, ".smali"

    invoke-static {v1}, Lcom/reandroid/utils/io/FileIterator;->getExtensionFilter(Ljava/lang/String;)Ljava/util/function/Predicate;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Lcom/reandroid/utils/io/FileIterator;-><init>(Ljava/io/File;Ljava/util/function/Predicate;)V

    .line 294
    new-instance p2, Lcom/reandroid/utils/io/FileByteSource;

    invoke-direct {p2}, Lcom/reandroid/utils/io/FileByteSource;-><init>()V

    .line 295
    new-instance v1, Lcom/reandroid/dex/smali/SmaliReader;

    invoke-direct {v1, p2}, Lcom/reandroid/dex/smali/SmaliReader;-><init>(Lcom/reandroid/common/ByteSource;)V

    .line 296
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/SmaliReader;->setReaderSetting(Lcom/reandroid/dex/smali/SmaliReaderSetting;)V

    .line 297
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p1

    const/4 v2, 0x0

    .line 299
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FileIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 300
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliReader;->reset()V

    .line 301
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FileIterator;->next()Ljava/io/File;

    move-result-object v3

    .line 302
    invoke-virtual {p2, v3}, Lcom/reandroid/utils/io/FileByteSource;->setFile(Ljava/io/File;)V

    .line 303
    invoke-static {v3}, Lcom/reandroid/common/Origin;->createNew(Ljava/lang/Object;)Lcom/reandroid/common/Origin;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/smali/SmaliReader;->setOrigin(Lcom/reandroid/common/Origin;)V

    .line 304
    new-instance v3, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-direct {v3}, Lcom/reandroid/dex/smali/model/SmaliClass;-><init>()V

    .line 305
    invoke-virtual {v3, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    if-nez v2, :cond_0

    .line 307
    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/model/DexLayout;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v2

    :cond_0
    if-eqz v2, :cond_1

    .line 309
    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/reandroid/dex/sections/Section;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 310
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliClass;->getOrigin()Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " Class: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 311
    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " has already been interned"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 313
    :cond_1
    invoke-virtual {p1, v3}, Lcom/reandroid/dex/sections/DexLayoutBlock;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)Lcom/reandroid/dex/id/ClassId;

    goto :goto_0

    .line 315
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->sort()Z

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->shrink()I

    return-void

    .line 291
    :cond_3
    new-instance p0, Ljava/io/FileNotFoundException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No such directory: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public parseSmaliDirectory(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 286
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/model/DexLayout;->parseSmaliDirectory(Lcom/reandroid/dex/smali/SmaliReaderSetting;Ljava/io/File;)V

    return-void
.end method

.method public parseSmaliFile(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 320
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexLayout;->requireNotClosed()V

    .line 321
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/io/File;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->fromSmali(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/model/DexClass;

    return-void
.end method

.method public printSectionInfo(Z)Ljava/lang/String;
    .locals 6

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->isMultiLayoutEntry()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 381
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    const-string v1, ", offset = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getOffset()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 386
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getSectionInfo()Ljava/util/Iterator;

    move-result-object p0

    .line 387
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 388
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexSectionInfo;

    const/16 v4, 0xa

    if-eqz v1, :cond_1

    .line 390
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    const/16 v1, 0x20

    .line 392
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 393
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexSectionInfo;->getIndex()I

    move-result v5

    if-ge v5, v4, :cond_2

    .line 395
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 397
    :cond_2
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 398
    const-string v1, ") "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/model/DexSectionInfo;->print(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, v2

    goto :goto_1

    .line 402
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public refresh()V
    .locals 0

    .line 258
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->refresh()V

    return-void
.end method

.method public refreshFull()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/dex/base/DexException;
        }
    .end annotation

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->refreshFull()V

    return-void
.end method

.method public removeClasses(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/model/DexClass;",
            ">;)Z"
        }
    .end annotation

    .line 130
    new-instance v0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/model/DexLayout;Ljava/util/function/Predicate;)V

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    sget-object p1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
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

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->removeEntries(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeEntriesWithKey(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z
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

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->removeWithKeys(Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeEntry(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z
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

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/DexLayoutBlock;->removeWithKey(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method

.method public setVersion(I)V
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->setVersion(I)V

    return-void
.end method

.method public shrink()I
    .locals 0

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->shrink()I

    move-result p0

    return p0
.end method

.method public sort()Z
    .locals 0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->sortStrings()Z

    move-result p0

    return p0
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

    .line 224
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->refresh()V

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->sortSection([Lcom/reandroid/dex/sections/SectionType;)V

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->refresh()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 434
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 435
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->isMultiLayoutEntry()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 436
    const-string v1, "offset = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getOffset()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 438
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 440
    :cond_0
    const-string v1, "version = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getVersion()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 442
    const-string v1, ", classes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexLayout;->getSections(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 445
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexClassesCount()I

    move-result p0

    goto :goto_0

    .line 447
    :cond_1
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexLayout;->getSectionInfo(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/model/DexSectionInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 449
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSectionInfo;->getCount()I

    move-result p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 454
    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 455
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 345
    new-instance v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;-><init>(Ljava/io/File;)V

    .line 346
    sget-object p2, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexLayout;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    .line 347
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 348
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/id/ClassId;

    .line 349
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->getUniqueFilenameForClass(Lcom/reandroid/dex/key/TypeKey;)Ljava/io/File;

    move-result-object v1

    .line 350
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/File;)V

    .line 351
    invoke-virtual {p2, p1}, Lcom/reandroid/dex/id/ClassId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 352
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 356
    new-instance v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;-><init>(Ljava/io/File;)V

    .line 357
    sget-object p2, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexLayout;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    .line 358
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 359
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/id/ClassId;

    .line 360
    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1, p1}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V

    .line 361
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->getUniqueFilenameForClass(Lcom/reandroid/dex/key/TypeKey;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/File;)V

    .line 362
    invoke-virtual {p2, v1}, Lcom/reandroid/dex/id/ClassId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 363
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    goto :goto_0

    :cond_0
    return-void
.end method
