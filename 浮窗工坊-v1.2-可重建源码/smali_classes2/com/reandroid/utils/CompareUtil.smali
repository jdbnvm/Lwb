.class public Lcom/reandroid/utils/CompareUtil;
.super Ljava/lang/Object;
.source "CompareUtil.java"


# static fields
.field private static final COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Comparable<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final INVERSE_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Comparable<",
            "*>;>;"
        }
    .end annotation
.end field

.field public static final STRING_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TO_STRING_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 124
    new-instance v0, Lcom/reandroid/utils/CompareUtil$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/utils/CompareUtil$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/utils/CompareUtil;->STRING_COMPARATOR:Ljava/util/Comparator;

    .line 125
    new-instance v0, Lcom/reandroid/utils/CompareUtil$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/utils/CompareUtil$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/reandroid/utils/CompareUtil;->TO_STRING_COMPARATOR:Ljava/util/Comparator;

    .line 128
    new-instance v0, Lcom/reandroid/utils/CompareUtil$1;

    invoke-direct {v0}, Lcom/reandroid/utils/CompareUtil$1;-><init>()V

    sput-object v0, Lcom/reandroid/utils/CompareUtil;->COMPARATOR:Ljava/util/Comparator;

    .line 135
    new-instance v0, Lcom/reandroid/utils/CompareUtil$2;

    invoke-direct {v0}, Lcom/reandroid/utils/CompareUtil$2;-><init>()V

    sput-object v0, Lcom/reandroid/utils/CompareUtil;->INVERSE_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compare(II)I
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-le p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>(TT;TT;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, -0x1

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x1

    if-nez p1, :cond_2

    return v2

    .line 97
    :cond_2
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-nez p0, :cond_3

    return v0

    :cond_3
    if-lez p0, :cond_4

    return v2

    :cond_4
    return v1
.end method

.method public static compare(ZZ)I
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static compare([Ljava/lang/Comparable;[Ljava/lang/Comparable;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>([TT;[TT;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-ne p0, p1, :cond_0

    return v0

    .line 30
    :cond_0
    invoke-static {p0}, Lcom/reandroid/utils/CompareUtil;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    .line 31
    invoke-static {p1}, Lcom/reandroid/utils/CompareUtil;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v1, :cond_2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    const/4 p0, -0x1

    return p0

    :cond_2
    if-eqz v2, :cond_3

    const/4 p0, 0x1

    return p0

    .line 41
    :cond_3
    array-length v1, p0

    .line 42
    array-length v2, p1

    if-le v1, v2, :cond_4

    move v3, v2

    goto :goto_0

    :cond_4
    move v3, v1

    :goto_0
    if-ge v0, v3, :cond_6

    .line 48
    aget-object v4, p0, v0

    aget-object v5, p1, v0

    invoke-static {v4, v5}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v4

    if-eqz v4, :cond_5

    return v4

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 53
    :cond_6
    invoke-static {v1, v2}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static compareUnsigned(II)I
    .locals 4

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    int-to-long p0, p1

    and-long/2addr p0, v2

    cmp-long p0, v0, p0

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static computeComparator(Ljava/util/function/Function;)Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "E::",
            "Ljava/lang/Comparable<",
            "TE;>;>(",
            "Ljava/util/function/Function<",
            "-TT;TE;>;)",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .line 24
    new-instance v0, Lcom/reandroid/utils/CompareUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/CompareUtil$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Function;)V

    return-object v0
.end method

.method public static getComparableComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            "T::",
            "Ljava/lang/Comparable<",
            "TE;>;>()",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .line 117
    sget-object v0, Lcom/reandroid/utils/CompareUtil;->COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method public static getComparatorUnchecked()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .line 108
    sget-object v0, Lcom/reandroid/utils/CompareUtil;->COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method public static getInverseComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            "T::",
            "Ljava/lang/Comparable<",
            "TE;>;>()",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .line 113
    sget-object v0, Lcom/reandroid/utils/CompareUtil;->INVERSE_COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method public static getToStringComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/Comparator<",
            "TT1;>;"
        }
    .end annotation

    .line 121
    sget-object v0, Lcom/reandroid/utils/CompareUtil;->TO_STRING_COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method private static isEmpty([Ljava/lang/Object;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 56
    array-length p0, p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$computeComparator$0(Ljava/util/function/Function;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 24
    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Comparable;

    invoke-interface {p0, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Comparable;

    invoke-static {p1, p0}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method
