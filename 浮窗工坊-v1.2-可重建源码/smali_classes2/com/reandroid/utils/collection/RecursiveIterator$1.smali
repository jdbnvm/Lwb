.class final Lcom/reandroid/utils/collection/RecursiveIterator$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "RecursiveIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/utils/collection/RecursiveIterator;->compute(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;Ljava/util/function/Function;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "TT1;TE;>;"
    }
.end annotation


# instance fields
.field final synthetic val$computer:Ljava/util/function/Function;


# direct methods
.method constructor <init>(Ljava/util/Iterator;Ljava/util/function/Function;)V
    .locals 0

    .line 137
    iput-object p2, p0, Lcom/reandroid/utils/collection/RecursiveIterator$1;->val$computer:Ljava/util/function/Function;

    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;)",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 140
    iget-object p0, p0, Lcom/reandroid/utils/collection/RecursiveIterator$1;->val$computer:Ljava/util/function/Function;

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method
