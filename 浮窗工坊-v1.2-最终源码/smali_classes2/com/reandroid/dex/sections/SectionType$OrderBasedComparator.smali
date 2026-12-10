.class Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;
.super Ljava/lang/Object;
.source "SectionType.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/SectionType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "OrderBasedComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T1:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "TT1;>;"
    }
.end annotation


# instance fields
.field private final function:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "-TT1;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final sortOrder:[Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Function;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;",
            "Ljava/util/function/Function<",
            "-TT1;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)V"
        }
    .end annotation

    .line 856
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 857
    iput-object p1, p0, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->sortOrder:[Lcom/reandroid/dex/sections/SectionType;

    .line 858
    iput-object p2, p0, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->function:Ljava/util/function/Function;

    return-void
.end method

.method private getOrder(Lcom/reandroid/dex/sections/SectionType;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)I"
        }
    .end annotation

    .line 861
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->sortOrder:[Lcom/reandroid/dex/sections/SectionType;

    .line 862
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 864
    aget-object v2, p0, v1

    if-ne v2, p1, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, -0x2

    return v0
.end method

.method private getOrder(Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;)I"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 872
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->sortOrder:[Lcom/reandroid/dex/sections/SectionType;

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    return p0

    .line 874
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->function:Ljava/util/function/Function;

    invoke-interface {v0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->getOrder(Lcom/reandroid/dex/sections/SectionType;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;TT1;)I"
        }
    .end annotation

    .line 878
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->getOrder(Ljava/lang/Object;)I

    move-result p1

    invoke-direct {p0, p2}, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;->getOrder(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method
