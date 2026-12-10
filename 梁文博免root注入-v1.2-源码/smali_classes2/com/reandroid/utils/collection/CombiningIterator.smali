.class public Lcom/reandroid/utils/collection/CombiningIterator;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "E:TT;>",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private iterator1:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private iterator2:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private iterator3:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private iterator4:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private iteratorIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/util/Iterator<",
            "TE;>;>;"
        }
    .end annotation
.end field

.field private mCurrentItem:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mCurrentIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Ljava/util/Iterator<",
            "TE;>;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, v0, p1}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/lang/Void;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "Ljava/util/Iterator<",
            "TE;>;>;",
            "Ljava/lang/Void;",
            ")V"
        }
    .end annotation

    const/4 p3, 0x0

    invoke-direct {p0, p1, p3, p3, p2}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "Ljava/util/Iterator<",
            "TE;>;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator1:Ljava/util/Iterator;

    iput-object p2, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator2:Ljava/util/Iterator;

    iput-object p3, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator3:Ljava/util/Iterator;

    iput-object p4, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iteratorIterator:Ljava/util/Iterator;

    return-void
.end method

.method public static four(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V

    iput-object p3, v0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator4:Ljava/util/Iterator;

    return-object v0
.end method

.method private getCurrentItem()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentItem:Ljava/lang/Object;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/utils/collection/CombiningIterator;->readNext()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentItem:Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private getCurrentIterator()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentIterator:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iteratorIterator:Ljava/util/Iterator;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    if-nez v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Iterator;

    goto :goto_0

    :cond_2
    iput-object v1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentIterator:Ljava/util/Iterator;

    return-object v1
.end method

.method public static of(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            "E1:TT1;>(TT1;",
            "Ljava/util/Iterator<",
            "Ljava/util/Iterator<",
            "TE1;>;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    iput-object p0, v0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentItem:Ljava/lang/Object;

    iput-object p1, v0, Lcom/reandroid/utils/collection/CombiningIterator;->iteratorIterator:Ljava/util/Iterator;

    return-object v0
.end method

.method public static of(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            "E1:TT1;>(",
            "Ljava/util/Iterator<",
            "TT1;>;",
            "Ljava/util/Iterator<",
            "Ljava/util/Iterator<",
            "TE1;>;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    iput-object p1, v0, Lcom/reandroid/utils/collection/CombiningIterator;->iteratorIterator:Ljava/util/Iterator;

    return-object v0
.end method

.method private readCurrentIterator()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/utils/collection/CombiningIterator;->getCurrentIterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    :cond_1
    iput-object v1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentIterator:Ljava/util/Iterator;

    invoke-direct {p0}, Lcom/reandroid/utils/collection/CombiningIterator;->getCurrentIterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method private readNext()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator1:Ljava/util/Iterator;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    :cond_1
    iput-object v1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator1:Ljava/util/Iterator;

    :cond_2
    iget-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator2:Ljava/util/Iterator;

    if-eqz v0, :cond_5

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    return-object v2

    :cond_4
    iput-object v1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator2:Ljava/util/Iterator;

    :cond_5
    iget-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator3:Ljava/util/Iterator;

    if-eqz v0, :cond_8

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_6

    return-object v2

    :cond_7
    iput-object v1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator3:Ljava/util/Iterator;

    :cond_8
    iget-object v0, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator4:Ljava/util/Iterator;

    if-eqz v0, :cond_b

    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_9

    return-object v2

    :cond_a
    iput-object v1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->iterator4:Ljava/util/Iterator;

    :cond_b
    invoke-direct {p0}, Lcom/reandroid/utils/collection/CombiningIterator;->readCurrentIterator()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/Iterator<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    iput-object p0, v0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentItem:Ljava/lang/Object;

    return-object v0
.end method

.method public static singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-direct {v0, p1, p2, p3}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V

    iput-object p0, v0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentItem:Ljava/lang/Object;

    return-object v0
.end method

.method public static singleTwo(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    invoke-static {p1, p2}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    iput-object p0, v0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentItem:Ljava/lang/Object;

    return-object v0
.end method

.method public static three(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/Iterator<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    return-object p0

    :cond_1
    new-instance v0, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/utils/collection/CombiningIterator;->getCurrentItem()Ljava/lang/Object;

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

    invoke-direct {p0}, Lcom/reandroid/utils/collection/CombiningIterator;->getCurrentItem()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/utils/collection/CombiningIterator;->mCurrentItem:Ljava/lang/Object;

    return-object v0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
