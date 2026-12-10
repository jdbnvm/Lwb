.class Lorg/jf/dexlib2/analysis/ClassProto$5;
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


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/analysis/ClassProto;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/ClassProto;)V
    .locals 0

    .line 703
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassProto$5;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$300(Lorg/jf/dexlib2/analysis/ClassProto$5;Lorg/jf/dexlib2/iface/reference/FieldReference;)I
    .locals 0

    .line 703
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/analysis/ClassProto$5;->getFieldSortOrder(Lorg/jf/dexlib2/iface/reference/FieldReference;)I

    move-result p0

    return p0
.end method

.method private addFieldGap(IILjava/util/PriorityQueue;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/PriorityQueue<",
            "Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;",
            ">;)V"
        }
    .end annotation

    :goto_0
    if-ge p1, p2, :cond_2

    sub-int v0, p2, p1

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 765
    rem-int/lit8 v2, p1, 0x4

    if-nez v2, :cond_0

    .line 766
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto$5;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object v0, v0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget v0, v0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    invoke-static {p1, v1, v0}, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->newFieldGap(III)Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    .line 768
    rem-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_1

    .line 769
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto$5;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object v0, v0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget v0, v0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    invoke-static {p1, v1, v0}, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->newFieldGap(III)Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x2

    goto :goto_0

    .line 772
    :cond_1
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto$5;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object v0, v0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget v0, v0, Lorg/jf/dexlib2/analysis/ClassPath;->oatVersion:I

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->newFieldGap(III)Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private getFieldSize(Lorg/jf/dexlib2/iface/reference/FieldReference;)I
    .locals 0

    .line 832
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lorg/jf/dexlib2/analysis/ClassProto;->access$400(C)I

    move-result p0

    return p0
.end method

.method private getFieldSortOrder(Lorg/jf/dexlib2/iface/reference/FieldReference;)I
    .locals 2

    .line 802
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x46

    if-eq p0, v1, :cond_5

    const/16 v1, 0x4c

    if-eq p0, v1, :cond_4

    const/16 v1, 0x53

    if-eq p0, v1, :cond_3

    const/16 v1, 0x49

    if-eq p0, v1, :cond_2

    const/16 v1, 0x4a

    if-eq p0, v1, :cond_1

    const/16 v1, 0x5a

    if-eq p0, v1, :cond_0

    const/16 v1, 0x5b

    if-eq p0, v1, :cond_4

    packed-switch p0, :pswitch_data_0

    .line 828
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Invalid field type: %s"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :pswitch_0
    const/4 p0, 0x2

    return p0

    :pswitch_1
    const/4 p0, 0x5

    return p0

    :pswitch_2
    const/16 p0, 0x8

    return p0

    :cond_0
    const/4 p0, 0x7

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x3

    return p0

    :cond_3
    const/4 p0, 0x6

    return p0

    :cond_4
    return v0

    :cond_5
    const/4 p0, 0x4

    return p0

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getSortedInstanceFields(Lorg/jf/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;
    .locals 1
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

    .line 780
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p1

    .line 781
    new-instance v0, Lorg/jf/dexlib2/analysis/ClassProto$5$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/analysis/ClassProto$5$1;-><init>(Lorg/jf/dexlib2/analysis/ClassProto$5;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p1
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 703
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto$5;->get()Lorg/jf/util/SparseArray;

    move-result-object p0

    return-object p0
.end method

.method public get()Lorg/jf/util/SparseArray;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/util/SparseArray<",
            "Lorg/jf/dexlib2/iface/reference/FieldReference;",
            ">;"
        }
    .end annotation

    .line 710
    new-instance v0, Ljava/util/PriorityQueue;

    invoke-direct {v0}, Ljava/util/PriorityQueue;-><init>()V

    .line 712
    new-instance v1, Lorg/jf/util/SparseArray;

    invoke-direct {v1}, Lorg/jf/util/SparseArray;-><init>()V

    .line 713
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/ClassProto$5;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-virtual {v2}, Lorg/jf/dexlib2/analysis/ClassProto;->getClassDef()Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/jf/dexlib2/analysis/ClassProto$5;->getSortedInstanceFields(Lorg/jf/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;

    move-result-object v2

    .line 716
    iget-object v3, p0, Lorg/jf/dexlib2/analysis/ClassProto$5;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-virtual {v3}, Lorg/jf/dexlib2/analysis/ClassProto;->getSuperclass()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 719
    iget-object v5, p0, Lorg/jf/dexlib2/analysis/ClassProto$5;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object v5, v5, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {v5, v3}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/analysis/ClassProto;

    .line 720
    invoke-virtual {v3}, Lorg/jf/dexlib2/analysis/ClassProto;->getInstanceFields()Lorg/jf/util/SparseArray;

    move-result-object v3

    const/4 v5, 0x0

    move v6, v4

    move v7, v6

    .line 723
    :goto_0
    invoke-virtual {v3}, Lorg/jf/util/SparseArray;->size()I

    move-result v8

    if-ge v6, v8, :cond_0

    .line 724
    invoke-virtual {v3, v6}, Lorg/jf/util/SparseArray;->keyAt(I)I

    move-result v7

    .line 725
    invoke-virtual {v3, v6}, Lorg/jf/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 726
    invoke-virtual {v1, v7, v5}, Lorg/jf/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    if-eqz v5, :cond_1

    .line 730
    invoke-direct {p0, v5}, Lorg/jf/dexlib2/analysis/ClassProto$5;->getFieldSize(Lorg/jf/dexlib2/iface/reference/FieldReference;)I

    move-result v3

    add-int v4, v7, v3

    .line 734
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/Field;

    .line 735
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/analysis/ClassProto$5;->getFieldSize(Lorg/jf/dexlib2/iface/reference/FieldReference;)I

    move-result v5

    .line 737
    invoke-static {v4, v5}, Lorg/jf/dexlib2/util/AlignmentUtils;->isAligned(II)Z

    move-result v6

    if-nez v6, :cond_3

    .line 739
    invoke-static {v4, v5}, Lorg/jf/dexlib2/util/AlignmentUtils;->alignOffset(II)I

    move-result v6

    .line 740
    invoke-direct {p0, v4, v6, v0}, Lorg/jf/dexlib2/analysis/ClassProto$5;->addFieldGap(IILjava/util/PriorityQueue;)V

    move v4, v6

    .line 743
    :cond_3
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;

    if-eqz v6, :cond_4

    .line 744
    iget v7, v6, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->size:I

    if-lt v7, v5, :cond_4

    .line 745
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    .line 746
    iget v7, v6, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->offset:I

    invoke-virtual {v1, v7, v3}, Lorg/jf/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 747
    iget v3, v6, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->size:I

    if-le v3, v5, :cond_2

    .line 748
    iget v3, v6, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->offset:I

    add-int/2addr v3, v5

    iget v5, v6, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->offset:I

    iget v6, v6, Lorg/jf/dexlib2/analysis/ClassProto$FieldGap;->size:I

    add-int/2addr v5, v6

    invoke-direct {p0, v3, v5, v0}, Lorg/jf/dexlib2/analysis/ClassProto$5;->addFieldGap(IILjava/util/PriorityQueue;)V

    goto :goto_1

    .line 751
    :cond_4
    invoke-virtual {v1, v4, v3}, Lorg/jf/util/SparseArray;->append(ILjava/lang/Object;)V

    add-int/2addr v4, v5

    goto :goto_1

    :cond_5
    return-object v1
.end method
