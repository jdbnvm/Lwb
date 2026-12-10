.class public Lcom/reandroid/arsc/value/Entry;
.super Lcom/reandroid/arsc/base/Block;
.source "Entry.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/Block;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation
.end field

.field public static final NAME_id:Ljava/lang/String; = "id"


# instance fields
.field private mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

.field private mTableEntry:Lcom/reandroid/arsc/value/TableEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 697
    new-instance v0, Lcom/reandroid/arsc/value/Entry$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/Entry$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/value/Entry;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    return-void
.end method

.method private canMerge(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 1

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 664
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-nez v0, :cond_1

    .line 667
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 670
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/TableEntry;->canMerge(Lcom/reandroid/arsc/value/TableEntry;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private createTableEntry(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/value/TableEntry;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            ")",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 610
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    const/4 v1, 0x2

    .line 611
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 612
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readShort()S

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    .line 613
    :cond_0
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 614
    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/Entry;->createTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    return-object p0
.end method

.method private createTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 618
    new-instance p0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;-><init>()V

    return-object p0

    .line 620
    :cond_0
    new-instance p0, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResTableEntry;-><init>()V

    return-object p0
.end method

.method private ensureScalar()Lcom/reandroid/arsc/value/ResValue;
    .locals 1

    const/4 v0, 0x0

    .line 491
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/Entry;->ensureTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResValue;

    return-object p0
.end method

.method private ensureTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;"
        }
    .end annotation

    .line 494
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 496
    instance-of v1, v0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_0
    instance-of v1, v0, Lcom/reandroid/arsc/value/ResTableEntry;

    if-eqz v1, :cond_2

    :cond_1
    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    return-object v0

    .line 498
    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->createTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p1

    .line 499
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->setTableEntry(Lcom/reandroid/arsc/value/TableEntry;)V

    return-object p1
.end method

.method private getPackageName()Ljava/lang/String;
    .locals 0

    .line 467
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 469
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;
    .locals 0

    .line 338
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;
    .locals 0

    .line 457
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 459
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getParentSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private isSameSpecString(Lcom/reandroid/arsc/item/SpecString;)Z
    .locals 3

    .line 285
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecReference()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    if-gez v0, :cond_0

    return v1

    :cond_0
    return v2

    .line 289
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/SpecString;->getIndex()I

    move-result p1

    if-eq v0, p1, :cond_2

    return v2

    .line 292
    :cond_2
    iget-object p1, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    if-eqz p1, :cond_3

    .line 293
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method private linkNullSpecString(I)V
    .locals 1

    if-gez p1, :cond_0

    .line 297
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    return-void

    .line 300
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v0

    if-nez v0, :cond_1

    .line 302
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    return-void

    .line 305
    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/item/SpecString;

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->linkNullSpecString(Lcom/reandroid/arsc/item/SpecString;)V

    return-void
.end method

.method private linkNullSpecString(Lcom/reandroid/arsc/item/SpecString;)V
    .locals 2

    if-nez p1, :cond_0

    .line 309
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    return-void

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    if-eqz v0, :cond_1

    .line 313
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/SpecString;->getIndex()I

    move-result v1

    if-ne v0, v1, :cond_1

    return-void

    .line 316
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    .line 317
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 318
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v1, 0x1

    .line 319
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;->setIndex(I)V

    .line 320
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/SpecString;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 321
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/SpecString;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 322
    iput-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    return-void
.end method

.method private onTableEntryRemoved()V
    .locals 2

    .line 600
    iget-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mTableEntry:Lcom/reandroid/arsc/value/TableEntry;

    if-nez v0, :cond_0

    return-void

    .line 604
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/TableEntry;->onRemoved()V

    const/4 v1, -0x1

    .line 605
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/TableEntry;->setIndex(I)V

    const/4 v1, 0x0

    .line 606
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/TableEntry;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 607
    iput-object v1, p0, Lcom/reandroid/arsc/value/Entry;->mTableEntry:Lcom/reandroid/arsc/value/TableEntry;

    return-void
.end method

.method private transferSpecReference(Lcom/reandroid/arsc/value/TableEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation

    .line 588
    iget-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    if-eqz v0, :cond_0

    .line 592
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result v0

    .line 593
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    .line 594
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    .line 595
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result p1

    if-gez p1, :cond_0

    .line 596
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setKey(I)V

    :cond_0
    return-void
.end method

.method private unlinkNullSpecString()V
    .locals 3

    .line 325
    iget-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    if-nez v0, :cond_0

    return-void

    .line 329
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 331
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/pool/SpecStringPool;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;

    :cond_1
    const/4 v1, 0x0

    .line 333
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/item/IntegerItem;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v2, -0x1

    .line 334
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/item/IntegerItem;->setIndex(I)V

    .line 335
    iput-object v1, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    return-void
.end method


# virtual methods
.method public allValues()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->allValues()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 61
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public countBytes()I
    .locals 1

    .line 534
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 537
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->countBytes()I

    move-result p0

    return p0
.end method

.method public ensureComplex(Z)V
    .locals 0

    .line 122
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->ensureTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 48
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 634
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    return-void

    .line 637
    :cond_0
    const-string v0, "is_complex"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 638
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/Entry;->createTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v0

    .line 639
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/Entry;->setTableEntry(Lcom/reandroid/arsc/value/TableEntry;)V

    .line 640
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/TableEntry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public getBytes()[B
    .locals 1

    .line 527
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 530
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getHeader()Lcom/reandroid/arsc/value/ValueHeader;
    .locals 0

    .line 508
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 510
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getId()I
    .locals 2

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getIndex()I

    move-result v0

    .line 126
    const-class v1, Lcom/reandroid/arsc/list/EntryItemList;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/value/Entry;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/list/EntryItemList;

    if-eqz p0, :cond_0

    .line 128
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/EntryItemList;->getEntryId(I)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecString()Lcom/reandroid/arsc/item/SpecString;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 474
    const-class v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/Entry;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public getResConfig()Lcom/reandroid/arsc/value/ResConfig;
    .locals 0

    .line 443
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 445
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;
    .locals 1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    .line 88
    instance-of v0, p0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    if-eqz v0, :cond_0

    .line 89
    check-cast p0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResValue()Lcom/reandroid/arsc/value/ResValue;
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    .line 74
    instance-of v0, p0, Lcom/reandroid/arsc/value/ResTableEntry;

    if-eqz v0, :cond_0

    .line 75
    check-cast p0, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResValue;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResourceEntry()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    .line 477
    new-instance v0, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object v0
.end method

.method public getResourceId()I
    .locals 3

    .line 206
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 210
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    if-nez v2, :cond_1

    return v1

    .line 214
    :cond_1
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    .line 215
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v1, v0

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result p0

    or-int/2addr v1, p0

    return v1
.end method

.method public getResourceName()Lcom/reandroid/arsc/model/ResourceName;
    .locals 3

    .line 480
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 484
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v1

    .line 488
    :cond_1
    new-instance v1, Lcom/reandroid/arsc/model/ResourceName;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v0, p0, v2}, Lcom/reandroid/arsc/model/ResourceName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;
    .locals 0

    .line 450
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 452
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSpecFlag()Lcom/reandroid/arsc/item/SpecFlag;
    .locals 1

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecBlock()Lcom/reandroid/arsc/chunk/SpecBlock;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 119
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/SpecBlock;->getSpecFlag(I)Lcom/reandroid/arsc/item/SpecFlag;

    move-result-object p0

    return-object p0
.end method

.method public getSpecReference()I
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    if-eqz v0, :cond_0

    .line 221
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0

    .line 223
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueHeader;->getKey()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public getSpecString()Lcom/reandroid/arsc/item/SpecString;
    .locals 2

    .line 431
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecReference()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    .line 435
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    .line 439
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    .line 440
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/SpecStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/SpecString;

    return-object p0
.end method

.method public getTableEntry()Lcom/reandroid/arsc/value/TableEntry;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;"
        }
    .end annotation

    .line 505
    iget-object p0, p0, Lcom/reandroid/arsc/value/Entry;->mTableEntry:Lcom/reandroid/arsc/value/TableEntry;

    return-object p0
.end method

.method public getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;
    .locals 1

    .line 464
    const-class v0, Lcom/reandroid/arsc/chunk/TypeBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/Entry;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/TypeBlock;

    return-object p0
.end method

.method public getTypeId()I
    .locals 0

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getId()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 0

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeString()Lcom/reandroid/arsc/item/TypeString;
    .locals 0

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 232
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeString()Lcom/reandroid/arsc/item/TypeString;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsBoolean()Ljava/lang/Boolean;
    .locals 0

    .line 366
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsBoolean()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsColor()Lcom/reandroid/graphics/AndroidColor;
    .locals 0

    .line 373
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 375
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsColor()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsFloat()Ljava/lang/Float;
    .locals 0

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 382
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsFloat()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsInteger()Ljava/lang/Integer;
    .locals 0

    .line 387
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 389
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsReference()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 394
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 396
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsReference()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsString()Ljava/lang/String;
    .locals 0

    .line 352
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 354
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueAsStyleDocument()Lcom/reandroid/xml/StyleDocument;
    .locals 0

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 361
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 347
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getXmlTag()Ljava/lang/String;
    .locals 2

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/item/TypeString;->toXmlTagName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 95
    const-string v1, "array"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->isAllSameValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 106
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v1, :cond_0

    .line 107
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "string-"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 109
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v1, :cond_1

    .line 110
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "integer-"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public isComplex()Z
    .locals 0

    .line 569
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/arsc/value/CompoundEntry;

    return p0
.end method

.method public isDefault()Z
    .locals 0

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDefined()Z
    .locals 1

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecReference()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNull()Z
    .locals 0

    .line 517
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isScalar()Z
    .locals 0

    .line 572
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/arsc/value/ResTableEntry;

    return p0
.end method

.method public linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    .line 70
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V

    return-void
.end method

.method public linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    .line 65
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/TableEntry;->linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V

    return-void
.end method

.method public merge(Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    .line 649
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->canMerge(Lcom/reandroid/arsc/value/Entry;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 650
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p1

    .line 651
    instance-of v0, p1, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/Entry;->ensureTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    .line 652
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/TableEntry;->merge(Lcom/reandroid/arsc/value/TableEntry;)V

    :cond_0
    return-void
.end method

.method public mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    .line 656
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/value/Entry;->canMerge(Lcom/reandroid/arsc/value/Entry;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 657
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    .line 658
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p2

    .line 659
    instance-of v0, p2, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/Entry;->ensureTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    .line 660
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/TableEntry;->mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/TableEntry;)V

    :cond_0
    return-void
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    .line 541
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-nez v0, :cond_1

    .line 544
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 545
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    .line 546
    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 549
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-void

    .line 552
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/TableEntry;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 563
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->createTableEntry(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v0

    .line 564
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/Entry;->setTableEntry(Lcom/reandroid/arsc/value/TableEntry;)V

    .line 565
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/TableEntry;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 556
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 559
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/TableEntry;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method

.method public reName(Ljava/lang/String;)Lcom/reandroid/arsc/item/SpecString;
    .locals 3

    .line 136
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecTypePair()Lcom/reandroid/arsc/container/SpecTypePair;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 141
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result p0

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2}, Lcom/reandroid/arsc/container/SpecTypePair;->getEntries(IZ)Ljava/util/Iterator;

    move-result-object p0

    .line 142
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 143
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    if-nez v1, :cond_1

    .line 145
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;)Lcom/reandroid/arsc/item/SpecString;

    move-result-object v0

    move-object v1, v0

    goto :goto_0

    .line 147
    :cond_1
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/Entry;->updateSpecReference(Lcom/reandroid/arsc/item/SpecString;)V

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public resolve(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 644
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    .line 645
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 646
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lcom/reandroid/arsc/item/SpecString;
    .locals 1

    const/4 v0, 0x0

    .line 153
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;Z)Lcom/reandroid/arsc/item/SpecString;

    move-result-object p0

    return-object p0
.end method

.method public setName(Ljava/lang/String;Z)Lcom/reandroid/arsc/item/SpecString;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 160
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setKey(Lcom/reandroid/arsc/item/StringItem;)V

    :cond_0
    return-object v0

    :cond_1
    if-nez p2, :cond_2

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result p2

    if-eqz p2, :cond_2

    return-object v0

    .line 170
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p2

    if-nez p2, :cond_3

    return-object v0

    .line 174
    :cond_3
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p2

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecReference()I

    move-result v1

    .line 176
    invoke-virtual {p2, v1}, Lcom/reandroid/arsc/pool/SpecStringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/SpecString;

    if-eqz v1, :cond_4

    .line 177
    invoke-virtual {v1}, Lcom/reandroid/arsc/item/SpecString;->get()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-object v0

    .line 180
    :cond_4
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/pool/SpecStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/item/SpecString;

    .line 181
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->setSpecReference(Lcom/reandroid/arsc/item/SpecString;)V

    return-object p1
.end method

.method public setNull(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 522
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/Entry;->setTableEntry(Lcom/reandroid/arsc/value/TableEntry;)V

    :cond_0
    return-void
.end method

.method public setSpecReference(I)V
    .locals 1

    .line 273
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecReference()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 276
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v0

    if-nez v0, :cond_1

    .line 278
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->linkNullSpecString(I)V

    return-void

    .line 281
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    .line 282
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setKey(I)V

    return-void
.end method

.method public setSpecReference(Lcom/reandroid/arsc/item/SpecString;)V
    .locals 1

    .line 247
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->isSameSpecString(Lcom/reandroid/arsc/item/SpecString;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 250
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 252
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setKey(Lcom/reandroid/arsc/item/StringItem;)V

    .line 253
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    return-void

    .line 256
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->linkNullSpecString(Lcom/reandroid/arsc/item/SpecString;)V

    return-void
.end method

.method public setTableEntry(Lcom/reandroid/arsc/value/TableEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation

    .line 575
    iget-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mTableEntry:Lcom/reandroid/arsc/value/TableEntry;

    if-eq p1, v0, :cond_0

    .line 578
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->onTableEntryRemoved()V

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 582
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/value/TableEntry;->setIndex(I)V

    .line 583
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/TableEntry;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 584
    iput-object p1, p0, Lcom/reandroid/arsc/value/Entry;->mTableEntry:Lcom/reandroid/arsc/value/TableEntry;

    .line 585
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->transferSpecReference(Lcom/reandroid/arsc/value/TableEntry;)V

    return-void
.end method

.method public setValueAsBoolean(Z)Lcom/reandroid/arsc/value/ResValue;
    .locals 0

    .line 406
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->ensureScalar()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    .line 407
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValueAsBoolean(Z)V

    return-object p0
.end method

.method public setValueAsColor(Lcom/reandroid/graphics/AndroidColor;)Lcom/reandroid/arsc/value/ResValue;
    .locals 0

    .line 425
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->ensureScalar()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    .line 426
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValue(Lcom/reandroid/graphics/AndroidColor;)V

    return-object p0
.end method

.method public setValueAsRaw(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/ResValue;
    .locals 0

    .line 401
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->ensureScalar()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    .line 402
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/ResValue;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p0
.end method

.method public setValueAsReference(I)Lcom/reandroid/arsc/value/ResValue;
    .locals 1

    .line 411
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/Entry;->setValueAsRaw(Lcom/reandroid/arsc/value/ValueType;I)Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    return-object p0
.end method

.method public setValueAsString(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/value/ResValue;
    .locals 1

    const/4 v0, 0x0

    .line 414
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/Entry;->ensureTableEntry(Z)Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResValue;

    .line 416
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValueAsString(Lcom/reandroid/xml/StyleDocument;)V

    return-object p0
.end method

.method public setValueAsString(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResValue;
    .locals 0

    .line 420
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->ensureScalar()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    .line 421
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValueAsString(Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 1

    .line 626
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 627
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 674
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 675
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    .line 676
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 677
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 679
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 680
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 682
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getSpecFlag()Lcom/reandroid/arsc/item/SpecFlag;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 684
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 685
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 687
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 688
    const-string v1, "NULL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const/16 v1, 0x40

    .line 690
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 691
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    .line 692
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 693
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateSpecReference(Lcom/reandroid/arsc/item/SpecString;)V
    .locals 1

    .line 259
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->isSameSpecString(Lcom/reandroid/arsc/item/SpecString;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 264
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->setKey(Lcom/reandroid/arsc/item/StringItem;)V

    .line 265
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    return-void

    .line 266
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/Entry;->mNullSpecReference:Lcom/reandroid/arsc/item/IntegerItem;

    if-eqz v0, :cond_1

    .line 267
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/Entry;->linkNullSpecString(Lcom/reandroid/arsc/item/SpecString;)V

    return-void

    :cond_1
    if-nez p1, :cond_2

    .line 269
    invoke-direct {p0}, Lcom/reandroid/arsc/value/Entry;->unlinkNullSpecString()V

    :cond_2
    return-void
.end method
