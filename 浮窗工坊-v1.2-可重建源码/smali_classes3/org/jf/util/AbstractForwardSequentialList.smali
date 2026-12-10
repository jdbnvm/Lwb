.class public abstract Lorg/jf/util/AbstractForwardSequentialList;
.super Ljava/util/AbstractSequentialList;
.source "AbstractForwardSequentialList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractSequentialList<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/jf/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lorg/jf/util/AbstractForwardSequentialList;->iterator(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private iterator(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 49
    invoke-virtual {p0}, Lorg/jf/util/AbstractForwardSequentialList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 51
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0

    .line 46
    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method


# virtual methods
.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 117
    invoke-virtual {p0, v0}, Lorg/jf/util/AbstractForwardSequentialList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    .line 62
    :try_start_0
    invoke-direct {p0, p1}, Lorg/jf/util/AbstractForwardSequentialList;->iterator(I)Ljava/util/Iterator;

    move-result-object v0
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    new-instance v1, Lorg/jf/util/AbstractForwardSequentialList$1;

    invoke-direct {v1, p0, p1, v0}, Lorg/jf/util/AbstractForwardSequentialList$1;-><init>(Lorg/jf/util/AbstractForwardSequentialList;ILjava/util/Iterator;)V

    return-object v1

    .line 64
    :catch_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method
