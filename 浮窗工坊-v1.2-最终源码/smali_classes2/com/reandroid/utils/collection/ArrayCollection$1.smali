.class Lcom/reandroid/utils/collection/ArrayCollection$1;
.super Lcom/reandroid/utils/collection/ArraySort$ObjectSort;
.source "ArrayCollection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/utils/collection/ArrayCollection;

.field final synthetic val$swapListener:Lcom/reandroid/utils/collection/SwapListener;


# direct methods
.method constructor <init>(Lcom/reandroid/utils/collection/ArrayCollection;[Ljava/lang/Object;IILjava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection$1;->this$0:Lcom/reandroid/utils/collection/ArrayCollection;

    iput-object p6, p0, Lcom/reandroid/utils/collection/ArrayCollection$1;->val$swapListener:Lcom/reandroid/utils/collection/SwapListener;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public onSwap(II)V
    .locals 0

    .line 209
    invoke-super {p0, p1, p2}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->onSwap(II)V

    .line 210
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection$1;->val$swapListener:Lcom/reandroid/utils/collection/SwapListener;

    invoke-interface {p0, p1, p2}, Lcom/reandroid/utils/collection/SwapListener;->onSwap(II)V

    return-void
.end method
