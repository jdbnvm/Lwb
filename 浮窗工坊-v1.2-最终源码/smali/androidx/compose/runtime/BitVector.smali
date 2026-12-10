.class public final Landroidx/compose/runtime/BitVector;
.super Ljava/lang/Object;
.source "SlotTable.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSlotTable.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SlotTable.kt\nandroidx/compose/runtime/BitVector\n+ 2 SlotTable.kt\nandroidx/compose/runtime/SlotTableKt\n*L\n1#1,4061:1\n3601#1,5:4065\n3606#1,27:4071\n3601#1,5:4098\n3606#1,27:4104\n3911#2:4062\n3911#2:4063\n3911#2:4064\n3681#2:4070\n3681#2:4103\n3681#2:4131\n3681#2:4132\n3681#2:4133\n3911#2:4134\n3911#2:4135\n*S KotlinDebug\n*F\n+ 1 SlotTable.kt\nandroidx/compose/runtime/BitVector\n*L\n3591#1:4065,5\n3591#1:4071,27\n3593#1:4098,5\n3593#1:4104,27\n3568#1:4062\n3574#1:4063\n3588#1:4064\n3591#1:4070\n3593#1:4103\n3605#1:4131\n3611#1:4132\n3628#1:4133\n3645#1:4134\n3656#1:4135\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0016\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0011\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\nH\u0086\u0002J\u0019\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u000eH\u0086\u0002J\u000e\u0010\u0013\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\nJ\u000e\u0010\u0014\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\nJ%\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\n2\u0012\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0017H\u0082\u0008J\u0016\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\nJ\u0008\u0010\u001b\u001a\u00020\u001cH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u001d"
    }
    d2 = {
        "Landroidx/compose/runtime/BitVector;",
        "",
        "<init>",
        "()V",
        "first",
        "",
        "second",
        "others",
        "",
        "size",
        "",
        "getSize",
        "()I",
        "get",
        "",
        "index",
        "set",
        "",
        "value",
        "nextSet",
        "nextClear",
        "nextBit",
        "valueSelector",
        "Lkotlin/Function1;",
        "setRange",
        "start",
        "end",
        "toString",
        "",
        "runtime"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private first:J

.field private others:[J

.field private second:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 3542
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3545
    invoke-static {}, Landroidx/compose/runtime/SlotTableKt;->access$getEmptyLongArray$p()[J

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/runtime/BitVector;->others:[J

    return-void
.end method

.method private final nextBit(ILkotlin/jvm/functions/Function1;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    const/16 v0, 0x40

    if-ge p1, v0, :cond_0

    .line 3605
    iget-wide v1, p0, Landroidx/compose/runtime/BitVector;->first:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    ushr-long/2addr v1, p1

    shl-long/2addr v1, p1

    .line 4131
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v1

    if-ge v1, v0, :cond_0

    return v1

    :cond_0
    const/16 v1, 0x80

    if-ge p1, v1, :cond_1

    add-int/lit8 v2, p1, -0x40

    .line 3611
    iget-wide v3, p0, Landroidx/compose/runtime/BitVector;->second:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p2, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    ushr-long/2addr v3, v2

    shl-long/2addr v3, v2

    .line 4132
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v2

    if-ge v2, v0, :cond_1

    add-int/2addr v2, v0

    return v2

    .line 3615
    :cond_1
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 3616
    div-int/lit8 v2, p1, 0x40

    add-int/lit8 v2, v2, -0x2

    .line 3617
    iget-object p0, p0, Landroidx/compose/runtime/BitVector;->others:[J

    .line 3619
    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_4

    .line 3620
    aget-wide v5, p0, v4

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {p2, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    if-ne v4, v2, :cond_2

    .line 3625
    rem-int/lit8 v7, p1, 0x40

    ushr-long/2addr v5, v7

    shl-long/2addr v5, v7

    .line 4133
    :cond_2
    invoke-static {v5, v6}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v5

    if-ge v5, v0, :cond_3

    shl-int/lit8 v4, v4, 0x6

    add-int/2addr v4, v1

    add-int/2addr v4, v5

    return v4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    const p0, 0x7fffffff

    return p0
.end method


# virtual methods
.method public final get(I)Z
    .locals 9

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x40

    if-ge p1, v6, :cond_1

    .line 3551
    iget-wide v6, p0, Landroidx/compose/runtime/BitVector;->first:J

    shl-long/2addr v3, p1

    and-long/2addr v6, v3

    cmp-long p0, v6, v1

    if-eqz p0, :cond_0

    return v0

    :cond_0
    return v5

    :cond_1
    const/16 v7, 0x80

    if-ge p1, v7, :cond_3

    .line 3552
    iget-wide v7, p0, Landroidx/compose/runtime/BitVector;->second:J

    sub-int/2addr p1, v6

    shl-long/2addr v3, p1

    and-long/2addr v7, v3

    cmp-long p0, v7, v1

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v5

    .line 3554
    :cond_3
    iget-object p0, p0, Landroidx/compose/runtime/BitVector;->others:[J

    .line 3555
    array-length v7, p0

    if-nez v7, :cond_4

    return v5

    .line 3558
    :cond_4
    div-int/lit8 v8, p1, 0x40

    add-int/lit8 v8, v8, -0x2

    if-lt v8, v7, :cond_5

    return v5

    .line 3561
    :cond_5
    rem-int/2addr p1, v6

    .line 3562
    aget-wide v6, p0, v8

    shl-long/2addr v3, p1

    and-long/2addr v6, v3

    cmp-long p0, v6, v1

    if-eqz p0, :cond_6

    return v0

    :cond_6
    return v5
.end method

.method public final getSize()I
    .locals 0

    .line 3548
    iget-object p0, p0, Landroidx/compose/runtime/BitVector;->others:[J

    array-length p0, p0

    add-int/lit8 p0, p0, 0x2

    shl-int/lit8 p0, p0, 0x6

    return p0
.end method

.method public final nextClear(I)I
    .locals 8

    const/16 v0, 0x40

    if-ge p1, v0, :cond_0

    .line 4102
    iget-wide v1, p0, Landroidx/compose/runtime/BitVector;->first:J

    not-long v1, v1

    ushr-long/2addr v1, p1

    shl-long/2addr v1, p1

    .line 4103
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v1

    if-ge v1, v0, :cond_0

    return v1

    :cond_0
    const/16 v1, 0x80

    if-ge p1, v1, :cond_1

    add-int/lit8 v2, p1, -0x40

    .line 4109
    iget-wide v3, p0, Landroidx/compose/runtime/BitVector;->second:J

    not-long v3, v3

    ushr-long/2addr v3, v2

    shl-long/2addr v3, v2

    .line 4103
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v2

    if-ge v2, v0, :cond_1

    add-int/2addr v2, v0

    return v2

    .line 4113
    :cond_1
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 4114
    div-int/lit8 v2, p1, 0x40

    add-int/lit8 v2, v2, -0x2

    .line 4115
    iget-object p0, p0, Landroidx/compose/runtime/BitVector;->others:[J

    .line 4117
    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_4

    .line 4118
    aget-wide v5, p0, v4

    not-long v5, v5

    if-ne v4, v2, :cond_2

    .line 4123
    rem-int/lit8 v7, p1, 0x40

    ushr-long/2addr v5, v7

    shl-long/2addr v5, v7

    .line 4103
    :cond_2
    invoke-static {v5, v6}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v5

    if-ge v5, v0, :cond_3

    shl-int/lit8 v4, v4, 0x6

    add-int/2addr v4, v1

    add-int/2addr v4, v5

    return v4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    const p0, 0x7fffffff

    return p0
.end method

.method public final nextSet(I)I
    .locals 8

    const/16 v0, 0x40

    if-ge p1, v0, :cond_0

    .line 4069
    iget-wide v1, p0, Landroidx/compose/runtime/BitVector;->first:J

    ushr-long/2addr v1, p1

    shl-long/2addr v1, p1

    .line 4070
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v1

    if-ge v1, v0, :cond_0

    return v1

    :cond_0
    const/16 v1, 0x80

    if-ge p1, v1, :cond_1

    add-int/lit8 v2, p1, -0x40

    .line 4076
    iget-wide v3, p0, Landroidx/compose/runtime/BitVector;->second:J

    ushr-long/2addr v3, v2

    shl-long/2addr v3, v2

    .line 4070
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v2

    if-ge v2, v0, :cond_1

    add-int/2addr v2, v0

    return v2

    .line 4080
    :cond_1
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 4081
    div-int/lit8 v2, p1, 0x40

    add-int/lit8 v2, v2, -0x2

    .line 4082
    iget-object p0, p0, Landroidx/compose/runtime/BitVector;->others:[J

    .line 4084
    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_4

    .line 4085
    aget-wide v5, p0, v4

    if-ne v4, v2, :cond_2

    .line 4090
    rem-int/lit8 v7, p1, 0x40

    ushr-long/2addr v5, v7

    shl-long/2addr v5, v7

    .line 4070
    :cond_2
    invoke-static {v5, v6}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v5

    if-ge v5, v0, :cond_3

    shl-int/lit8 v4, v4, 0x6

    add-int/2addr v4, v1

    add-int/2addr v4, v5

    return v4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    const p0, 0x7fffffff

    return p0
.end method

.method public final set(IZ)V
    .locals 7

    const-wide/16 v0, 0x1

    const/16 v2, 0x40

    if-ge p1, v2, :cond_0

    shl-long/2addr v0, p1

    .line 3568
    iget-wide v2, p0, Landroidx/compose/runtime/BitVector;->first:J

    not-long v0, v0

    and-long/2addr v2, v0

    int-to-long v0, p2

    shl-long/2addr v0, p1

    or-long/2addr v2, v0

    iput-wide v2, p0, Landroidx/compose/runtime/BitVector;->first:J

    return-void

    :cond_0
    const/16 v3, 0x80

    if-ge p1, v3, :cond_1

    add-int/lit8 v2, p1, -0x40

    shl-long/2addr v0, v2

    .line 3574
    iget-wide v2, p0, Landroidx/compose/runtime/BitVector;->second:J

    not-long v0, v0

    and-long/2addr v2, v0

    int-to-long v0, p2

    shl-long/2addr v0, p1

    or-long/2addr v2, v0

    iput-wide v2, p0, Landroidx/compose/runtime/BitVector;->second:J

    return-void

    .line 3578
    :cond_1
    div-int/lit8 v3, p1, 0x40

    add-int/lit8 v4, v3, -0x2

    .line 3579
    rem-int/2addr p1, v2

    shl-long/2addr v0, p1

    .line 3581
    iget-object v2, p0, Landroidx/compose/runtime/BitVector;->others:[J

    .line 3582
    array-length v5, v2

    if-lt v4, v5, :cond_2

    add-int/lit8 v3, v3, -0x1

    .line 3583
    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    const-string v3, "copyOf(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3584
    iput-object v2, p0, Landroidx/compose/runtime/BitVector;->others:[J

    .line 3587
    :cond_2
    aget-wide v5, v2, v4

    not-long v0, v0

    and-long/2addr v5, v0

    int-to-long v0, p2

    shl-long/2addr v0, p1

    or-long/2addr v5, v0

    .line 3588
    aput-wide v5, v2, v4

    return-void
.end method

.method public final setRange(II)V
    .locals 9

    if-ge p1, p2, :cond_0

    const-wide/16 v0, -0x1

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x40

    if-ge p1, v4, :cond_1

    move v5, v3

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    int-to-long v5, v5

    mul-long/2addr v5, v0

    .line 3650
    invoke-static {v4, p2}, Ljava/lang/Math;->min(II)I

    move-result v7

    sub-int/2addr v7, p1

    rsub-int/lit8 v7, v7, 0x40

    ushr-long/2addr v5, v7

    shl-long/2addr v5, p1

    .line 3651
    iget-wide v7, p0, Landroidx/compose/runtime/BitVector;->first:J

    or-long/2addr v7, v5

    iput-wide v7, p0, Landroidx/compose/runtime/BitVector;->first:J

    if-le p2, v4, :cond_3

    .line 3653
    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/16 v5, 0x80

    if-ge v4, v5, :cond_2

    move v2, v3

    :cond_2
    int-to-long v6, v2

    mul-long/2addr v0, v6

    .line 3658
    invoke-static {v5, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v2, v4

    rsub-int v2, v2, 0x80

    ushr-long/2addr v0, v2

    shl-long/2addr v0, v4

    .line 3659
    iget-wide v6, p0, Landroidx/compose/runtime/BitVector;->second:J

    or-long/2addr v6, v0

    iput-wide v6, p0, Landroidx/compose/runtime/BitVector;->second:J

    if-le p2, v5, :cond_3

    .line 3661
    invoke-static {p1, v5}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_2
    if-ge p1, p2, :cond_3

    .line 3663
    invoke-virtual {p0, p1, v3}, Landroidx/compose/runtime/BitVector;->set(IZ)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 3666
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BitVector ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3669
    invoke-virtual {p0}, Landroidx/compose/runtime/BitVector;->getSize()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_2

    .line 3670
    invoke-virtual {p0, v4}, Landroidx/compose/runtime/BitVector;->get(I)Z

    move-result v5

    if-eqz v5, :cond_1

    if-nez v2, :cond_0

    .line 3671
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3673
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v2, v3

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const/16 p0, 0x5d

    .line 3676
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3666
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
