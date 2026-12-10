.class Lorg/jf/dexlib2/analysis/ClassProto$4;
.super Ljava/lang/Object;
.source "ClassProto.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/analysis/ClassProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lorg/jf/util/SparseArray<",
        "Lorg/jf/dexlib2/iface/reference/FieldReference;",
        ">;>;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/analysis/ClassProto;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 505
    const-class v0, Lorg/jf/dexlib2/analysis/ClassProto;

    return-void
.end method

.method constructor <init>(Lorg/jf/dexlib2/analysis/ClassProto;)V
    .locals 0

    .line 505
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassProto$4;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getSortedInstanceFields(Lorg/jf/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ")",
            "Ljava/util/ArrayList<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 652
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p0

    .line 653
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object p0
.end method

.method private swap([BLjava/util/List;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/Field;",
            ">;II)V"
        }
    .end annotation

    .line 658
    aget-byte p0, p1, p3

    .line 659
    aget-byte v0, p1, p4

    aput-byte v0, p1, p3

    .line 660
    aput-byte p0, p1, p4

    .line 662
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/Field;

    invoke-interface {p2, p3, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/Field;

    .line 663
    invoke-interface {p2, p4, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 505
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto$4;->get()Lorg/jf/util/SparseArray;

    move-result-object p0

    return-object p0
.end method

.method public get()Lorg/jf/util/SparseArray;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/util/SparseArray<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;"
        }
    .end annotation

    .line 511
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto$4;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ClassProto;->getClassDef()Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/analysis/ClassProto$4;->getSortedInstanceFields(Lorg/jf/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;

    move-result-object v0

    .line 512
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 514
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    .line 516
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-static {v5}, Lorg/jf/dexlib2/analysis/ClassProto;->access$000(Lorg/jf/dexlib2/iface/reference/FieldReference;)B

    move-result v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 521
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    move v6, v3

    :goto_1
    if-ge v6, v1, :cond_3

    .line 524
    aget-byte v7, v2, v6

    if-eqz v7, :cond_2

    :goto_2
    if-le v4, v6, :cond_2

    .line 526
    aget-byte v7, v2, v4

    if-nez v7, :cond_1

    add-int/lit8 v7, v4, -0x1

    .line 527
    invoke-direct {p0, v2, v0, v6, v4}, Lorg/jf/dexlib2/analysis/ClassProto$4;->swap([BLjava/util/List;II)V

    move v4, v7

    goto :goto_3

    :cond_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_2

    .line 534
    :cond_2
    :goto_3
    aget-byte v7, v2, v6

    if-nez v7, :cond_3

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 540
    :cond_3
    iget-object v4, p0, Lorg/jf/dexlib2/analysis/ClassProto$4;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-virtual {v4}, Lorg/jf/dexlib2/analysis/ClassProto;->getSuperclass()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0x8

    if-eqz v4, :cond_4

    .line 543
    iget-object v8, p0, Lorg/jf/dexlib2/analysis/ClassProto$4;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object v8, v8, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v8, v4}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/analysis/ClassProto;

    .line 544
    invoke-static {v4}, Lorg/jf/dexlib2/analysis/ClassProto;->access$100(Lorg/jf/dexlib2/analysis/ClassProto;)I

    move-result v8

    goto :goto_4

    :cond_4
    const/4 v4, 0x0

    move v8, v7

    .line 548
    :goto_4
    rem-int/2addr v8, v7

    if-nez v8, :cond_5

    move v8, v3

    goto :goto_5

    :cond_5
    move v8, v5

    :goto_5
    if-ge v6, v1, :cond_8

    .line 558
    rem-int/lit8 v9, v6, 0x2

    if-eq v9, v8, :cond_8

    .line 559
    aget-byte v8, v2, v6

    if-ne v8, v5, :cond_7

    add-int/lit8 v8, v1, -0x1

    :goto_6
    if-le v8, v6, :cond_8

    .line 563
    aget-byte v9, v2, v8

    const/4 v10, 0x2

    if-ne v9, v10, :cond_6

    add-int/lit8 v9, v6, 0x1

    .line 564
    invoke-direct {p0, v2, v0, v6, v8}, Lorg/jf/dexlib2/analysis/ClassProto$4;->swap([BLjava/util/List;II)V

    move v6, v9

    goto :goto_7

    :cond_6
    add-int/lit8 v8, v8, -0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v6, v6, 0x1

    :cond_8
    :goto_7
    add-int/lit8 v8, v1, -0x1

    :goto_8
    if-ge v6, v1, :cond_b

    .line 578
    aget-byte v9, v2, v6

    if-eq v9, v5, :cond_a

    :goto_9
    if-le v8, v6, :cond_a

    .line 580
    aget-byte v9, v2, v8

    if-ne v9, v5, :cond_9

    add-int/lit8 v9, v8, -0x1

    .line 581
    invoke-direct {p0, v2, v0, v6, v8}, Lorg/jf/dexlib2/analysis/ClassProto$4;->swap([BLjava/util/List;II)V

    move v8, v9

    goto :goto_a

    :cond_9
    add-int/lit8 v8, v8, -0x1

    goto :goto_9

    .line 588
    :cond_a
    :goto_a
    aget-byte v9, v2, v6

    if-ne v9, v5, :cond_b

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_b
    if-eqz v4, :cond_c

    .line 595
    invoke-virtual {v4}, Lorg/jf/dexlib2/analysis/ClassProto;->getInstanceFields()Lorg/jf/util/SparseArray;

    move-result-object p0

    goto :goto_b

    .line 597
    :cond_c
    new-instance p0, Lorg/jf/util/SparseArray;

    invoke-direct {p0}, Lorg/jf/util/SparseArray;-><init>()V

    .line 599
    :goto_b
    invoke-virtual {p0}, Lorg/jf/util/SparseArray;->size()I

    move-result v6

    add-int v8, v6, v1

    .line 603
    new-instance v9, Lorg/jf/util/SparseArray;

    invoke-direct {v9, v8}, Lorg/jf/util/SparseArray;-><init>(I)V

    if-eqz v4, :cond_f

    if-lez v6, :cond_f

    move v4, v3

    :goto_c
    if-ge v4, v6, :cond_d

    .line 609
    invoke-virtual {p0, v4}, Lorg/jf/util/SparseArray;->keyAt(I)I

    move-result v8

    invoke-virtual {p0, v4}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-virtual {v9, v8, v10}, Lorg/jf/util/SparseArray;->append(ILjava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_d
    sub-int/2addr v6, v5

    .line 612
    invoke-virtual {v9, v6}, Lorg/jf/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 614
    invoke-virtual {p0, v6}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 615
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v6, 0x4a

    if-eq p0, v6, :cond_e

    const/16 v6, 0x44

    if-eq p0, v6, :cond_e

    add-int/lit8 v4, v4, 0x4

    goto :goto_d

    :cond_e
    add-int/2addr v4, v7

    :goto_d
    move v7, v4

    :cond_f
    move p0, v3

    :goto_e
    if-ge v3, v1, :cond_13

    .line 628
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 631
    aget-byte v6, v2, v3

    if-ne v6, v5, :cond_11

    if-nez p0, :cond_11

    .line 632
    rem-int/lit8 p0, v7, 0x8

    if-eqz p0, :cond_10

    add-int/lit8 v7, v7, 0x4

    :cond_10
    move p0, v5

    .line 639
    :cond_11
    invoke-virtual {v9, v7, v4}, Lorg/jf/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 640
    aget-byte v4, v2, v3

    if-ne v4, v5, :cond_12

    add-int/lit8 v7, v7, 0x8

    goto :goto_f

    :cond_12
    add-int/lit8 v7, v7, 0x4

    :goto_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_13
    return-object v9
.end method
