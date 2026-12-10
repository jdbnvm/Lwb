.class public Lcom/reandroid/dex/dexopt/ProfileDataBody;
.super Lcom/reandroid/dex/dexopt/ProfileBody;
.source "ProfileDataBody.java"


# instance fields
.field private final dataList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/dexopt/DexProfileData;",
            ">;"
        }
    .end annotation
.end field

.field private final headerList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/dexopt/ProfileDataHeader;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    const/4 v0, 0x2

    .line 34
    invoke-direct {p0, v0, p1, p3, p4}, Lcom/reandroid/dex/dexopt/ProfileBody;-><init>(ILcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 36
    new-instance p1, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object p3, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p1, p3, p2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->headerList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 38
    new-instance p3, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;

    invoke-direct {p3, p0}, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;-><init>(Lcom/reandroid/dex/dexopt/ProfileDataBody;)V

    .line 52
    new-instance p4, Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-direct {p4, p3, p2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object p4, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    const/4 p2, 0x0

    .line 54
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 55
    invoke-virtual {p0, p1, p4}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method static synthetic access$000(Lcom/reandroid/dex/dexopt/ProfileDataBody;)Lcom/reandroid/arsc/container/CountedBlockList;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->headerList:Lcom/reandroid/arsc/container/CountedBlockList;

    return-object p0
.end method

.method static synthetic lambda$removeIfName$0(Ljava/util/function/Predicate;Lcom/reandroid/dex/dexopt/DexProfileData;)Z
    .locals 0

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/DexProfileData;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public get(I)Lcom/reandroid/dex/dexopt/DexProfileData;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/DexProfileData;

    return-object p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;
    .locals 0

    .line 72
    invoke-super {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;

    return-object p0
.end method

.method public bridge synthetic get(I)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->get(I)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/dexopt/DexProfileData;",
            ">;"
        }
    .end annotation

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public removeData(I)Z
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->remove(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeIfName(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 80
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDataBody$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataBody$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public setSize(I)V
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    return p0
.end method
