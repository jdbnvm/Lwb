.class Lcom/reandroid/xml/XMLPath$CombinedPath;
.super Lcom/reandroid/xml/XMLPath;
.source "XMLPath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/xml/XMLPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CombinedPath"
.end annotation


# instance fields
.field private final elements:[Lcom/reandroid/xml/XMLPath;


# direct methods
.method constructor <init>(Lcom/reandroid/xml/XMLPath;[Lcom/reandroid/xml/XMLPath;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    .line 646
    invoke-static {p2}, Lcom/reandroid/xml/XMLPath$CombinedPath;->combineNames([Lcom/reandroid/xml/XMLPath;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, p2, v1

    invoke-virtual {v2}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v2

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;II)V

    .line 647
    iput-object p2, p0, Lcom/reandroid/xml/XMLPath$CombinedPath;->elements:[Lcom/reandroid/xml/XMLPath;

    return-void
.end method

.method private static addIfAbsent(Ljava/util/List;Lcom/reandroid/xml/XMLPath;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/xml/XMLPath;",
            ">;",
            "Lcom/reandroid/xml/XMLPath;",
            ")V"
        }
    .end annotation

    .line 734
    instance-of v0, p1, Lcom/reandroid/xml/XMLPath$CombinedPath;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 735
    check-cast p1, Lcom/reandroid/xml/XMLPath$CombinedPath;

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath$CombinedPath;->elements()[Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    .line 736
    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 737
    invoke-static {p0, v2}, Lcom/reandroid/xml/XMLPath$CombinedPath;->addIfAbsent(Ljava/util/List;Lcom/reandroid/xml/XMLPath;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    .line 740
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 742
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {v2, p1}, Lcom/reandroid/xml/XMLPath;->equalsName(Lcom/reandroid/xml/XMLPath;)Z

    move-result v2

    if-nez v2, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 746
    :cond_1
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method private static combineNames([Lcom/reandroid/xml/XMLPath;)Ljava/lang/String;
    .locals 5

    .line 750
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 751
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    if-eqz v2, :cond_0

    const/16 v3, 0x7c

    .line 754
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 756
    :cond_0
    aget-object v3, p0, v2

    .line 757
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v4

    if-eqz v4, :cond_1

    .line 759
    invoke-static {v4}, Lcom/reandroid/xml/XMLPath;->encodeId(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 761
    :cond_1
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 763
    :goto_1
    invoke-virtual {v3}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/reandroid/xml/XMLPath$CombinedPath;->encodeValue(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 765
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs combined([Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/xml/XMLPath;
    .locals 7

    .line 704
    invoke-static {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->validatePaths([Lcom/reandroid/xml/XMLPath;)V

    .line 705
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 706
    aget-object p0, p0, v1

    return-object p0

    .line 708
    :cond_0
    aget-object v0, p0, v1

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLPath;->depth()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-ltz v0, :cond_3

    .line 711
    invoke-static {p0, v0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->getAtDepth([Lcom/reandroid/xml/XMLPath;I)[Lcom/reandroid/xml/XMLPath;

    move-result-object v4

    .line 712
    array-length v5, v4

    if-ne v5, v2, :cond_1

    .line 713
    aget-object v5, v4, v1

    .line 714
    invoke-virtual {v5}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v6

    if-eq v3, v6, :cond_2

    .line 719
    :cond_1
    new-instance v5, Lcom/reandroid/xml/XMLPath$CombinedPath;

    invoke-direct {v5, v3, v4}, Lcom/reandroid/xml/XMLPath$CombinedPath;-><init>(Lcom/reandroid/xml/XMLPath;[Lcom/reandroid/xml/XMLPath;)V

    :cond_2
    move-object v3, v5

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    return-object v3
.end method

.method private static getAtDepth([Lcom/reandroid/xml/XMLPath;I)[Lcom/reandroid/xml/XMLPath;
    .locals 4

    .line 724
    array-length v0, p0

    .line 725
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 727
    aget-object v3, p0, v2

    invoke-virtual {v3, p1}, Lcom/reandroid/xml/XMLPath;->getPath(I)Lcom/reandroid/xml/XMLPath;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/xml/XMLPath$CombinedPath;->addIfAbsent(Ljava/util/List;Lcom/reandroid/xml/XMLPath;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 729
    :cond_0
    new-instance p0, Lcom/reandroid/xml/XMLPath$CombinedPath$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 730
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    .line 731
    new-array p0, p0, [Lcom/reandroid/xml/XMLPath;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/xml/XMLPath;

    return-object p0
.end method

.method private static varargs validatePaths([Lcom/reandroid/xml/XMLPath;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 768
    array-length v0, p0

    if-eqz v0, :cond_3

    .line 771
    array-length v0, p0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x0

    .line 775
    aget-object v2, p0, v2

    .line 776
    invoke-virtual {v2}, Lcom/reandroid/xml/XMLPath;->depth()I

    move-result v3

    .line 777
    invoke-virtual {v2}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v2

    :goto_0
    if-ge v1, v0, :cond_2

    .line 779
    aget-object v4, p0, v1

    .line 780
    invoke-virtual {v4}, Lcom/reandroid/xml/XMLPath;->depth()I

    move-result v5

    const-string v6, " vs "

    if-ne v5, v3, :cond_1

    .line 784
    invoke-virtual {v4}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v5

    if-ne v5, v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 785
    :cond_0
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not combine different type paths: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 786
    invoke-virtual {v4}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 781
    :cond_1
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not combine different depth paths: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 782
    invoke-virtual {v4}, Lcom/reandroid/xml/XMLPath;->depth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-void

    .line 769
    :cond_3
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string v0, "Paths can not be empty"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public elements()[Lcom/reandroid/xml/XMLPath;
    .locals 0

    .line 651
    iget-object p0, p0, Lcom/reandroid/xml/XMLPath$CombinedPath;->elements:[Lcom/reandroid/xml/XMLPath;

    return-object p0
.end method

.method protected equalsName(Lcom/reandroid/xml/XMLPath;)Z
    .locals 5

    .line 669
    invoke-super {p0, p1}, Lcom/reandroid/xml/XMLPath;->equalsName(Lcom/reandroid/xml/XMLPath;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 672
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->elements()[Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v4, p0, v3

    .line 673
    invoke-virtual {v4, p1}, Lcom/reandroid/xml/XMLPath;->equalsName(Lcom/reandroid/xml/XMLPath;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method protected matchesName(Lcom/reandroid/xml/base/NamedNode;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 659
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->elements()[Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 660
    invoke-virtual {v3, p1}, Lcom/reandroid/xml/XMLPath;->matchesName(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public test(Lcom/reandroid/xml/base/NamedNode;)Z
    .locals 4

    .line 682
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->elements()[Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 683
    invoke-virtual {v3, p1}, Lcom/reandroid/xml/XMLPath;->test(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 641
    check-cast p1, Lcom/reandroid/xml/base/NamedNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath$CombinedPath;->test(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result p0

    return p0
.end method

.method public value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 692
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->isAttribute()Z

    move-result v0

    if-nez v0, :cond_0

    .line 693
    new-instance p1, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not add value on non attribute path: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 695
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->elements()[Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    invoke-virtual {v0}, [Lcom/reandroid/xml/XMLPath;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/xml/XMLPath;

    .line 696
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 698
    aget-object v3, v0, v2

    invoke-virtual {v3, p1}, Lcom/reandroid/xml/XMLPath;->value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 700
    :cond_1
    new-instance p1, Lcom/reandroid/xml/XMLPath$CombinedPath;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    invoke-direct {p1, p0, v0}, Lcom/reandroid/xml/XMLPath$CombinedPath;-><init>(Lcom/reandroid/xml/XMLPath;[Lcom/reandroid/xml/XMLPath;)V

    return-object p1
.end method
