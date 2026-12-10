.class public Lcom/reandroid/utils/collection/ArraySort;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/utils/collection/ArraySort$ObjectSort;,
        Lcom/reandroid/utils/collection/ArraySort$IntSort;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static sort([I)Z
    .locals 3

    new-instance v0, Lcom/reandroid/utils/collection/ArraySort$IntSort;

    const/4 v1, 0x0

    array-length v2, p0

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/utils/collection/ArraySort$IntSort;-><init>([III)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArraySort$IntSort;->sort()Z

    move-result p0

    return p0
.end method

.method public static sort([III)Z
    .locals 1

    new-instance v0, Lcom/reandroid/utils/collection/ArraySort$IntSort;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/ArraySort$IntSort;-><init>([III)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArraySort$IntSort;->sort()Z

    move-result p0

    return p0
.end method

.method public static sort([Ljava/lang/Object;IILjava/util/Comparator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "II",
            "Ljava/util/Comparator<",
            "*>;)Z"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p0

    return p0
.end method

.method public static sort([Ljava/lang/Object;Ljava/util/Comparator;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/lang/Object;",
            "Ljava/util/Comparator<",
            "TT;>;)Z"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;

    const/4 v1, 0x0

    array-length v2, p0

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p0

    return p0
.end method

.method public static sort([Ljava/lang/Object;Ljava/util/Comparator;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/util/Comparator<",
            "*>;I)Z"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p2, p1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p0

    return p0
.end method
