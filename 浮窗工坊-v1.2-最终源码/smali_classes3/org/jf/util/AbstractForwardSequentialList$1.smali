.class Lorg/jf/util/AbstractForwardSequentialList$1;
.super Lorg/jf/util/AbstractListIterator;
.source "AbstractForwardSequentialList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/util/AbstractForwardSequentialList;->listIterator(I)Ljava/util/ListIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/util/AbstractListIterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private forwardIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end field

.field private index:I

.field final synthetic this$0:Lorg/jf/util/AbstractForwardSequentialList;

.field final synthetic val$initialIndex:I

.field final synthetic val$initialIterator:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/jf/util/AbstractForwardSequentialList;ILjava/util/Iterator;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->this$0:Lorg/jf/util/AbstractForwardSequentialList;

    iput p2, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->val$initialIndex:I

    iput-object p3, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->val$initialIterator:Ljava/util/Iterator;

    invoke-direct {p0}, Lorg/jf/util/AbstractListIterator;-><init>()V

    add-int/lit8 p2, p2, -0x1

    .line 68
    iput p2, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    .line 69
    iput-object p3, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    return-void
.end method

.method private getForwardIterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    if-nez v0, :cond_0

    .line 75
    :try_start_0
    iget-object v0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->this$0:Lorg/jf/util/AbstractForwardSequentialList;

    iget v1, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lorg/jf/util/AbstractForwardSequentialList;->access$000(Lorg/jf/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 77
    :catch_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 84
    invoke-direct {p0}, Lorg/jf/util/AbstractForwardSequentialList$1;->getForwardIterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasPrevious()Z
    .locals 0

    .line 88
    iget p0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    if-ltz p0, :cond_0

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

    .line 92
    invoke-direct {p0}, Lorg/jf/util/AbstractForwardSequentialList$1;->getForwardIterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 93
    iget v1, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    return-object v0
.end method

.method public nextIndex()I
    .locals 0

    .line 98
    iget p0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public previous()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    .line 104
    :try_start_0
    iget-object v0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->this$0:Lorg/jf/util/AbstractForwardSequentialList;

    iget v1, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    invoke-static {v0, v1}, Lorg/jf/util/AbstractForwardSequentialList;->access$000(Lorg/jf/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 106
    :catch_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public previousIndex()I
    .locals 0

    .line 111
    iget p0, p0, Lorg/jf/util/AbstractForwardSequentialList$1;->index:I

    return p0
.end method
