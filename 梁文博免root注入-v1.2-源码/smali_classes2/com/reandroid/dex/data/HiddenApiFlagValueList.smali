.class Lcom/reandroid/dex/data/HiddenApiFlagValueList;
.super Lcom/reandroid/arsc/container/BlockList;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;,
        Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/BlockList<",
        "Lcom/reandroid/dex/data/HiddenApiFlagValue;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/data/HiddenApiFlagValue;",
        ">;"
    }
.end annotation


# static fields
.field private static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/HiddenApiFlagValue;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private defArray:Lcom/reandroid/dex/data/DefArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/data/DefArray<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Creator<",
            "+",
            "Lcom/reandroid/dex/data/HiddenApiFlagValue;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private ensureDefLinked()V
    .locals 7

    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->defArray:Lcom/reandroid/dex/data/DefArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Lcom/reandroid/dex/data/HiddenApiFlagValueList$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/reandroid/dex/data/HiddenApiFlagValueList$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v2

    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_2

    invoke-virtual {v0, v3}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/data/Def;

    invoke-virtual {p0, v5}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->get(Lcom/reandroid/dex/data/Def;)Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object v6

    if-nez v4, :cond_1

    invoke-virtual {v5}, Lcom/reandroid/dex/data/Def;->getIndex()I

    move-result v4

    invoke-virtual {v6}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getIndex()I

    move-result v5

    if-eq v4, v5, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    move v4, v1

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->sort(Ljava/util/Comparator;)Z

    :cond_3
    return-void

    :cond_4
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->setSize(I)V

    return-void
.end method


# virtual methods
.method public get(Lcom/reandroid/dex/data/Def;)Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)",
            "Lcom/reandroid/dex/data/HiddenApiFlagValue;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->defArray:Lcom/reandroid/dex/data/DefArray;

    if-nez v0, :cond_1

    const-class v0, Lcom/reandroid/dex/data/DefArray;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/Def;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DefArray;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->linkDefArray(Lcom/reandroid/dex/data/DefArray;)V

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->getIndex()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    if-eqz v0, :cond_2

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getDef()Lcom/reandroid/dex/data/Def;

    move-result-object v0

    if-ne v0, p1, :cond_3

    :cond_2
    return-object v1

    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {v2}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getDef()Lcom/reandroid/dex/data/Def;

    move-result-object v3

    if-ne v3, p1, :cond_4

    return-object v2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->linkDef(Lcom/reandroid/dex/data/Def;)V

    return-object p0
.end method

.method isAllNoRestrictions()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->isNoRestriction()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method linkDefArray(Lcom/reandroid/dex/data/DefArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DefArray<",
            "*>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->defArray:Lcom/reandroid/dex/data/DefArray;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_2

    new-instance p0, Lcom/reandroid/dex/base/DexException;

    const-string p1, "Invalid link state"

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->defArray:Lcom/reandroid/dex/data/DefArray;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->setSize(I)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DefArray;->size()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->setSize(I)V

    :goto_0
    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/DefArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/Def;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->linkDef(Lcom/reandroid/dex/data/Def;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;-><init>(Lcom/reandroid/dex/data/HiddenApiFlagValueList;)V

    return-object v0
.end method

.method protected onPreRefresh()V
    .locals 0

    invoke-super {p0}, Lcom/reandroid/arsc/container/BlockList;->onPreRefresh()V

    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->ensureDefLinked()V

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method
