.class final Lcom/reandroid/utils/collection/ReversedIterator$2;
.super Lcom/reandroid/utils/collection/ReversedIterator;
.source "ReversedIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/utils/collection/ReversedIterator;->of([Ljava/lang/Object;II)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/ReversedIterator<",
        "TT1;>;"
    }
.end annotation


# instance fields
.field final synthetic val$elements:[Ljava/lang/Object;


# direct methods
.method constructor <init>(II[Ljava/lang/Object;)V
    .locals 0

    .line 99
    iput-object p3, p0, Lcom/reandroid/utils/collection/ReversedIterator$2;->val$elements:[Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/collection/ReversedIterator;-><init>(II)V

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT1;"
        }
    .end annotation

    .line 103
    iget-object p0, p0, Lcom/reandroid/utils/collection/ReversedIterator$2;->val$elements:[Ljava/lang/Object;

    aget-object p0, p0, p1

    return-object p0
.end method
