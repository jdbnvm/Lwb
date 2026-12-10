.class public Lcom/reandroid/utils/collection/LinkedIterator;
.super Ljava/lang/Object;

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
.field private final function:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "-TT;TT;>;"
        }
    .end annotation
.end field

.field private mComputed:Z

.field private mNext:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLjava/lang/Object;Ljava/util/function/Function;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZTT;",
            "Ljava/util/function/Function<",
            "-TT;TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/reandroid/utils/collection/LinkedIterator;->mNext:Ljava/lang/Object;

    iput-object p3, p0, Lcom/reandroid/utils/collection/LinkedIterator;->function:Ljava/util/function/Function;

    iput-boolean p1, p0, Lcom/reandroid/utils/collection/LinkedIterator;->mComputed:Z

    return-void
.end method

.method private computeNext()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/LinkedIterator;->mNext:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/reandroid/utils/collection/LinkedIterator;->mComputed:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/reandroid/utils/collection/LinkedIterator;->function:Ljava/util/function/Function;

    invoke-interface {v1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/utils/collection/LinkedIterator;->mNext:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/LinkedIterator;->mComputed:Z

    :cond_1
    return-object v0
.end method

.method public static of(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/function/Function<",
            "-TT1;TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lcom/reandroid/utils/collection/LinkedIterator;->of(ZLjava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(ZLjava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(ZTT1;",
            "Ljava/util/function/Function<",
            "-TT1;TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/LinkedIterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/LinkedIterator;-><init>(ZLjava/lang/Object;Ljava/util/function/Function;)V

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/utils/collection/LinkedIterator;->computeNext()Ljava/lang/Object;

    move-result-object p0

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

    invoke-direct {p0}, Lcom/reandroid/utils/collection/LinkedIterator;->computeNext()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/LinkedIterator;->mComputed:Z

    return-object v0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
