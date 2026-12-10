.class public Lcom/reandroid/utils/collection/SingleIterator;
.super Ljava/lang/Object;
.source "SingleIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private mItem:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/reandroid/utils/collection/SingleIterator;->mItem:Ljava/lang/Object;

    return-void
.end method

.method public static of(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(TT1;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 38
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 40
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/SingleIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/SingleIterator;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/reandroid/utils/collection/SingleIterator;->mItem:Ljava/lang/Object;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/reandroid/utils/collection/SingleIterator;->mItem:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 32
    iput-object v1, p0, Lcom/reandroid/utils/collection/SingleIterator;->mItem:Ljava/lang/Object;

    return-object v0
.end method
