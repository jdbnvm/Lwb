.class public Lcom/reandroid/utils/collection/ArraySort$ObjectSort;
.super Lcom/reandroid/utils/collection/Sorter;
.source "ArraySort.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/utils/collection/ArraySort;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ObjectSort"
.end annotation


# instance fields
.field private final comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final elementData:[Ljava/lang/Object;

.field private final length:I

.field private mid:Ljava/lang/Object;

.field private final start:I


# direct methods
.method public constructor <init>([Ljava/lang/Object;IILjava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "II",
            "Ljava/util/Comparator<",
            "*>;)V"
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Lcom/reandroid/utils/collection/Sorter;-><init>()V

    .line 96
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->elementData:[Ljava/lang/Object;

    .line 97
    iput-object p4, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->comparator:Ljava/util/Comparator;

    .line 98
    iput p2, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->start:I

    .line 99
    iput p3, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->length:I

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;Ljava/util/Comparator;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/util/Comparator<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 102
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public compareToMid(I)I
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->elementData:[Ljava/lang/Object;

    aget-object p1, v0, p1

    .line 116
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->mid:Ljava/lang/Object;

    if-ne v0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 120
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->comparator:Ljava/util/Comparator;

    invoke-interface {p0, p1, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public onSwap(II)V
    .locals 2

    .line 124
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->elementData:[Ljava/lang/Object;

    .line 125
    aget-object v0, p0, p1

    .line 126
    aget-object v1, p0, p2

    aput-object v1, p0, p1

    .line 127
    aput-object v0, p0, p2

    return-void
.end method

.method public setMid(I)V
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->elementData:[Ljava/lang/Object;

    aget-object p1, v0, p1

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->mid:Ljava/lang/Object;

    return-void
.end method

.method public sort()Z
    .locals 2

    .line 106
    iget v0, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->start:I

    iget v1, p0, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->length:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort(II)Z

    move-result p0

    return p0
.end method
