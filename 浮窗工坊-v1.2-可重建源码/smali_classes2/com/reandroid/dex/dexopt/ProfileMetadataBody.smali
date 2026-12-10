.class public Lcom/reandroid/dex/dexopt/ProfileMetadataBody;
.super Lcom/reandroid/dex/dexopt/ProfileBody;
.source "ProfileMetadataBody.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;


# instance fields
.field private final dataList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/dexopt/ProfileMetadata;",
            ">;"
        }
    .end annotation
.end field

.field private final headerList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;",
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
    new-instance p3, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;

    invoke-direct {p3, p0, p1, p2}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;-><init>(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 55
    new-instance p4, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object v0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p4, v0, p3}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object p4, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->headerList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 57
    new-instance p3, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;

    invoke-direct {p3, p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;-><init>(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;Lcom/reandroid/dex/dexopt/ProfileVersion;)V

    .line 77
    new-instance p1, Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-direct {p1, p3, p2}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    const/4 p2, 0x0

    .line 79
    invoke-virtual {p0, p2, p4}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p2, 0x1

    .line 80
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method static synthetic access$000(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;)Lcom/reandroid/arsc/container/CountedBlockList;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->headerList:Lcom/reandroid/arsc/container/CountedBlockList;

    return-object p0
.end method

.method static synthetic lambda$removeIfName$0(Ljava/util/function/Predicate;Lcom/reandroid/dex/dexopt/ProfileMetadata;)Z
    .locals 0

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/dex/dexopt/ProfileMetadata;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public bridge synthetic get(I)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->get(I)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lcom/reandroid/dex/dexopt/ProfileMetadata;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/ProfileMetadata;

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/dexopt/ProfileMetadata;",
            ">;"
        }
    .end annotation

    .line 97
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public removeData(I)Z
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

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

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public setSize(I)V
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->dataList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    return p0
.end method
