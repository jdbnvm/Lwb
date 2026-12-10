.class public Lcom/reandroid/utils/collection/ArrayCollection;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;
.implements Ljava/util/List;
.implements Ljava/util/Set;
.implements Lcom/reandroid/utils/collection/Swappable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/utils/collection/ArrayCollection$Monitor;,
        Lcom/reandroid/utils/collection/ArrayCollection$Initializer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "TT;>;",
        "Ljava/util/List<",
        "TT;>;",
        "Ljava/util/Set<",
        "TT;>;",
        "Lcom/reandroid/utils/collection/Swappable;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "*>;"
        }
    .end annotation
.end field

.field static final EMPTY_OBJECTS:[Ljava/lang/Object;

.field private static final GROW_LIMIT:I = 0x2000


# instance fields
.field private mElements:[Ljava/lang/Object;

.field private mHashCode:I

.field private mInitializer:Lcom/reandroid/utils/collection/ArrayCollection$Initializer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection$Initializer<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mLastGrow:I

.field private mLocked:Z

.field private mMonitor:Lcom/reandroid/utils/collection/ArrayCollection$Monitor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection$Monitor<",
            "TT;>;"
        }
    .end annotation
.end field

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection$2;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection$2;-><init>()V

    sput-object v0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-array p1, p1, [Ljava/lang/Object;

    :goto_0
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-nez v0, :cond_0

    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v2, Lcom/reandroid/utils/collection/ArrayCollection;

    if-eq p1, v2, :cond_1

    invoke-virtual {v1}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    array-length v0, p1

    if-nez v0, :cond_1

    :cond_0
    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    :cond_1
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    array-length p1, p1

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    return-void
.end method

.method private arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V
    .locals 1

    const/4 p0, 0x0

    :goto_0
    if-ge p0, p3, :cond_0

    aget-object v0, p1, p0

    aput-object v0, p2, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private calculateGrow()I
    .locals 6

    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    const/16 v3, 0x2000

    if-lt v2, v3, :cond_1

    return v2

    :cond_1
    if-nez v2, :cond_2

    move v2, v1

    :cond_2
    shl-int/lit8 v4, v2, 0x1

    const/16 v5, 0x20

    if-le v4, v5, :cond_3

    shl-int/lit8 v4, v2, 0x2

    :cond_3
    if-le v4, v5, :cond_4

    const/16 v2, 0x100

    if-ge v4, v2, :cond_4

    shl-int/lit8 v4, v4, 0x1

    :cond_4
    if-gt v4, v3, :cond_5

    move v3, v4

    :cond_5
    iput v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    const/4 p0, 0x4

    if-ge v0, p0, :cond_6

    return v1

    :cond_6
    return v3
.end method

.method public static empty()Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object v0
.end method

.method private ensureCapacity()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v0

    if-lez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->calculateGrow()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    return-void
.end method

.method private fillElements([Ljava/lang/Object;II)V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getInitializer()Lcom/reandroid/utils/collection/ArrayCollection$Initializer;

    move-result-object v0

    if-eqz v0, :cond_0

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    invoke-interface {v0, p2}, Lcom/reandroid/utils/collection/ArrayCollection$Initializer;->createNewItem(I)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, p2

    invoke-direct {p0, p2, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyAdd(ILjava/lang/Object;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getNewArray(I)[Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    sget-object p0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    return-object p0

    :cond_0
    new-array p0, p1, [Ljava/lang/Object;

    return-object p0
.end method

.method private getNewArray([Ljava/lang/Object;I)[Ljava/lang/Object;
    .locals 1

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object v0
.end method

.method private indexOf(Ljava/lang/Object;IZ)I
    .locals 7

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-gez p2, :cond_1

    move p2, v1

    :cond_1
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_2

    return v0

    :cond_2
    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    move v4, p2

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v3, v4

    const/4 v6, 0x1

    invoke-direct {p0, p1, v5, v6}, Lcom/reandroid/utils/collection/ArrayCollection;->matches(Ljava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v5

    if-eqz v5, :cond_3

    return v4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    if-eqz p3, :cond_5

    return v0

    :cond_5
    :goto_1
    if-ge p2, v2, :cond_7

    aget-object p3, v3, p2

    invoke-direct {p0, p1, p3, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->matches(Ljava/lang/Object;Ljava/lang/Object;Z)Z

    move-result p3

    if-eqz p3, :cond_6

    return p2

    :cond_6
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_7
    return v0
.end method

.method private lastIndexOf(Ljava/lang/Object;Z)I
    .locals 4

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iget p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_3

    aget-object v3, v1, v2

    if-eqz v3, :cond_2

    if-eqz p2, :cond_1

    if-ne p1, v3, :cond_2

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :goto_1
    move v0, v2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private matches(Ljava/lang/Object;Ljava/lang/Object;Z)Z
    .locals 0

    const/4 p0, 0x0

    if-nez p2, :cond_0

    return p0

    :cond_0
    if-ne p1, p2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    if-eqz p3, :cond_2

    return p0

    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private notifyAdd(ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection$Monitor;->onAdd(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private notifyRemoved(ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection$Monitor;->onRemoved(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static of(Ljava/lang/Iterable;)Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "+TT;>;)",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/ArrayCollection;->empty()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addIterable(Ljava/lang/Iterable;)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    return-object v0
.end method

.method public static of(Ljava/util/Iterator;)Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    return-object v0
.end method

.method private shrinkWithNotify(I)V
    .locals 6

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr v2, v1

    sub-int/2addr p1, v1

    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-le v2, p1, :cond_0

    aget-object v4, v3, v2

    iget v5, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr v5, v1

    iput v5, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v5, 0x0

    aput-object v5, v3, v2

    invoke-direct {p0, v2, v4}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method private slideLeft(II)V
    .locals 5

    if-eqz p2, :cond_2

    if-ltz p1, :cond_2

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int v3, v2, p2

    :goto_0
    if-ge p1, v3, :cond_0

    add-int v4, p1, p2

    aget-object v4, v1, v4

    aput-object v4, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_1
    if-ge p1, v2, :cond_1

    const/4 p2, 0x0

    aput-object p2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    iput v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    :cond_2
    return-void
.end method

.method private slideRight(II)V
    .locals 6

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    add-int/lit8 v3, v2, -0x1

    :goto_0
    if-lt v3, p1, :cond_0

    add-int v4, v3, p2

    aget-object v5, v1, v3

    aput-object v5, v1, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    add-int/2addr v2, p2

    iput v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    add-int/2addr p2, p1

    :goto_1
    if-ge p1, p2, :cond_1

    const/4 v2, 0x0

    aput-object v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method private trimToSize([Ljava/lang/Object;I)[Ljava/lang/Object;
    .locals 1

    array-length v0, p1

    if-lt p2, v0, :cond_0

    return-object p1

    :cond_0
    if-nez p2, :cond_1

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object v0
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-direct {p0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideRight(II)V

    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aput-object p2, v1, p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyAdd(ILjava/lang/Object;)V

    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity()V

    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aput-object p1, v3, v2

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    invoke-direct {p0, v2, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyAdd(ILjava/lang/Object;)V

    return v1
.end method

.method public addAll(I[Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[TT;)V"
        }
    .end annotation

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->setElements([Ljava/lang/Object;)V

    return-void

    :cond_0
    array-length v0, p2

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    add-int v2, p1, v1

    aget-object v3, p2, v1

    invoke-virtual {p0, v2, v3}, Lcom/reandroid/utils/collection/ArrayCollection;->add(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public addAll(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    instance-of v0, p1, Lcom/reandroid/utils/collection/SizedIterator;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/reandroid/utils/collection/SizedIterator;

    invoke-interface {v0}, Lcom/reandroid/utils/collection/SizedIterator;->getRemainingSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public addAll([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(I[Ljava/lang/Object;)V

    return-void
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    iget-boolean v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-direct {p0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideRight(II)V

    iget-object v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v5, p1

    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {p0, v6}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    aput-object v6, v4, v5

    invoke-direct {p0, v5, v6}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyAdd(ILjava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    sub-int p1, v5, p1

    sub-int p1, v1, p1

    invoke-direct {p0, v5, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideLeft(II)V

    iput-boolean v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    if-ge p1, v1, :cond_4

    return v3

    :cond_4
    return v0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->setElements([Ljava/lang/Object;)V

    return v2

    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    iput-boolean v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v3, v0

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    :cond_3
    invoke-virtual {p0, v4}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v3, v2

    goto :goto_0

    :cond_4
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    return v3
.end method

.method public addIterable(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TT;>;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public arrayIterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public availableCapacity()I
    .locals 1

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    array-length v0, v0

    iget p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public clear()V
    .locals 4

    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    sget-object v3, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iput v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    :goto_0
    if-ge v1, v0, :cond_0

    const/4 v3, 0x0

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public clearTemporarily()V
    .locals 4

    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    :goto_0
    if-ge v1, v0, :cond_0

    const/4 v3, 0x0

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public clonedIterator(II)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public computeHashCode()I
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v3, 0x1

    move v4, v1

    :goto_0
    if-ge v4, v0, :cond_2

    aget-object v5, v2, v4

    if-nez v5, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    :goto_1
    mul-int/lit8 v3, v3, 0x1f

    add-int/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    iput v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mHashCode:I

    return v3
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsEquals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public containsEquals(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public containsExact(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public containsFast(Ljava/lang/Object;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public containsIf(ILjava/util/function/Predicate;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-gez p1, :cond_0

    move p1, v0

    :cond_0
    iget v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v1, :cond_1

    return v0

    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v1, :cond_3

    aget-object v2, p0, p1

    invoke-interface {p2, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method public containsIf(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsIf(ILjava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public containsInstance(ILjava/lang/Class;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-gez p1, :cond_0

    move p1, v0

    :cond_0
    iget v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v1, :cond_1

    return v0

    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v1, :cond_3

    aget-object v2, p0, p1

    invoke-virtual {p2, v2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method public containsInstance(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsInstance(ILjava/lang/Class;)Z

    move-result p0

    return p0
.end method

.method public copy()Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public count(Ljava/lang/Class;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->count(Ljava/lang/Class;I)I

    move-result p0

    return p0
.end method

.method public count(Ljava/lang/Class;I)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;I)I"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    if-ge v2, p2, :cond_1

    aget-object v3, p0, v1

    invoke-virtual {p1, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public count(Ljava/util/function/Predicate;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)I"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->count(Ljava/util/function/Predicate;I)I

    move-result p0

    return p0
.end method

.method public count(Ljava/util/function/Predicate;I)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;I)I"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    if-ge v2, p2, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public countFromLast(ILjava/util/function/Predicate;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "-TT;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-gez p1, :cond_0

    move p1, v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-lt v1, p1, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public countFromLast(Ljava/util/function/Predicate;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->countFromLast(ILjava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public ensureCapacity(I)V
    .locals 3

    if-lez p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v0

    sub-int/2addr p1, v0

    if-gtz p1, :cond_1

    :cond_0
    return-void

    :cond_1
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    add-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    array-length v2, v1

    if-eqz v2, :cond_2

    if-eqz v0, :cond_2

    invoke-direct {p0, v1, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return-void

    :cond_2
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return-void
.end method

.method public ensureSize(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->setSize(I)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_3

    check-cast p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v3

    if-ne v2, v3, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->hashCode()I

    move-result v3

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->hashCode()I

    move-result v4

    if-ne v3, v4, :cond_3

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    invoke-virtual {p0, v3}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p1, v3}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    return v1
.end method

.method public filter(Ljava/lang/Class;)Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:TT;>(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT1;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->count(Ljava/lang/Class;)I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-object p0

    :cond_0
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-object v1
.end method

.method public filter(Ljava/util/function/Predicate;)Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->count(Ljava/util/function/Predicate;)I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-object p0

    :cond_0
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-object v1
.end method

.method public get(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public getElement(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getElements()[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return-object p0
.end method

.method public getFirst()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getInitializer()Lcom/reandroid/utils/collection/ArrayCollection$Initializer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/utils/collection/ArrayCollection$Initializer<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mInitializer:Lcom/reandroid/utils/collection/ArrayCollection$Initializer;

    return-object p0
.end method

.method public getLast()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/utils/collection/ArrayCollection$Monitor<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mMonitor:Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mHashCode:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->computeHashCode()I

    move-result v0

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mHashCode:I

    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOf(Ljava/lang/Object;I)I
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOfExact(Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOfExact(Ljava/lang/Object;I)I
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOfFast(Ljava/lang/Object;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public indexOfFast(Ljava/lang/Object;I)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOfIf(ILjava/util/function/Predicate;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "-TT;>;)I"
        }
    .end annotation

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, -0x1

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v0, :cond_3

    aget-object v2, p0, p1

    invoke-interface {p2, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return p1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public indexOfIf(Ljava/util/function/Predicate;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfIf(ILjava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isImmutableEmpty()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(II)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->lastIndexOf(Ljava/lang/Object;Z)I

    move-result p0

    return p0
.end method

.method public lastIndexOfExact(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->lastIndexOf(Ljava/lang/Object;Z)I

    move-result p0

    return p0
.end method

.method public lastIndexOfFast(Ljava/lang/Object;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->lastIndexOfExact(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/utils/collection/ListItr;->of(Ljava/util/List;)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ListItr;->of(Ljava/util/List;I)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public move(II)V
    .locals 5

    if-eq p1, p2, :cond_2

    if-ltz p2, :cond_2

    add-int/lit8 v0, p2, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureSize(I)V

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aget-object v2, v1, p1

    if-le p1, p2, :cond_0

    :goto_0
    if-le p1, p2, :cond_1

    add-int/lit8 v3, p1, -0x1

    aget-object v3, v1, v3

    aput-object v3, v1, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge p1, p2, :cond_1

    add-int/lit8 v3, p1, 0x1

    aget-object v4, v1, v3

    aput-object v4, v1, p1

    move p1, v3

    goto :goto_1

    :cond_1
    aput-object v2, v1, p2

    iput-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    :cond_2
    return-void
.end method

.method public move(Ljava/lang/Object;I)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->move(II)V

    :cond_0
    return-void
.end method

.method public onChanged()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mHashCode:I

    return-void
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideLeft(II)V

    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeItem(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_1

    return v1

    :cond_1
    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v5, v0, v3

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    if-ne v5, v7, :cond_2

    const/4 v6, 0x0

    aput-object v6, v0, v3

    invoke-direct {p0, v3, v5}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    if-nez v4, :cond_5

    return v1

    :cond_5
    iget-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne p1, v0, :cond_9

    iget p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr p1, v4

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v3, 0x1

    if-nez p1, :cond_6

    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    :cond_6
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    move v4, v1

    :goto_1
    if-ge v1, v2, :cond_8

    aget-object v5, v0, v1

    if-eqz v5, :cond_7

    aput-object v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_8
    iput v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    :cond_9
    new-instance p0, Ljava/util/ConcurrentModificationException;

    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p0
.end method

.method public removeAllIndexes([I)Z
    .locals 9

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    array-length v2, p1

    if-eqz v2, :cond_7

    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_0

    return v1

    :cond_0
    array-length v3, p1

    move v4, v1

    move v5, v4

    :goto_0
    if-ge v4, v3, :cond_2

    aget v6, p1, v4

    if-ltz v6, :cond_1

    if-ge v6, v2, :cond_1

    aget-object v7, v0, v6

    const/4 v8, 0x0

    aput-object v8, v0, v6

    invoke-direct {p0, v4, v7}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v5, :cond_3

    return v1

    :cond_3
    iget p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr p1, v5

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v3, 0x1

    if-nez p1, :cond_4

    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    :cond_4
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    move v4, v1

    :goto_1
    if-ge v1, v2, :cond_6

    aget-object v5, v0, v1

    if-eqz v5, :cond_5

    aput-object v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    iput v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    :cond_7
    return v1
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_1

    return v1

    :cond_1
    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v5, v0, v3

    invoke-interface {p1, v5}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v6, 0x0

    aput-object v6, v0, v3

    invoke-direct {p0, v3, v5}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-nez v4, :cond_4

    return v1

    :cond_4
    iget-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne p1, v0, :cond_8

    iget p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr p1, v4

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v3, 0x1

    if-nez p1, :cond_5

    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    :cond_5
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    move v4, v1

    :goto_1
    if-ge v1, v2, :cond_7

    aget-object v5, v0, v1

    if-eqz v5, :cond_6

    aput-object v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_7
    iput v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    :cond_8
    new-instance p0, Ljava/util/ConcurrentModificationException;

    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p0
.end method

.method public removeItem(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-object v0
.end method

.method public removeSilent(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideLeft(II)V

    return-object v0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Method not implemented"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public reversedClonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/collection/ReversedIterator;->of([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedClonedIterator(I)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ReversedIterator;->of([Ljava/lang/Object;I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedClonedIterator(II)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lcom/reandroid/utils/collection/ReversedIterator;->of([Ljava/lang/Object;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedCopy()Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArray()[Ljava/lang/Object;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne v0, p0, :cond_0

    array-length p0, v0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    :cond_0
    invoke-static {v0}, Lcom/reandroid/utils/collection/ArrayUtil;->reverse([Ljava/lang/Object;)V

    new-instance p0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    return-object p0
.end method

.method public reversedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/utils/collection/ReversedIterator;->of(Ljava/util/List;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedIterator(I)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ReversedIterator;->of(Ljava/util/List;I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedIterator(II)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/reandroid/utils/collection/ReversedIterator;->of(Ljava/util/List;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)TT;"
        }
    .end annotation

    if-eqz p2, :cond_1

    if-ltz p1, :cond_1

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureSize(I)V

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aget-object v1, v0, p1

    aput-object p2, v0, p1

    if-eq p2, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    :cond_0
    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public setElements([Ljava/lang/Object;)V
    .locals 1

    array-length v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->setElements([Ljava/lang/Object;I)V

    return-void
.end method

.method public setElements([Ljava/lang/Object;I)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iput p2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public setInitializer(Lcom/reandroid/utils/collection/ArrayCollection$Initializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/utils/collection/ArrayCollection$Initializer<",
            "TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mInitializer:Lcom/reandroid/utils/collection/ArrayCollection$Initializer;

    return-void
.end method

.method public setMonitor(Lcom/reandroid/utils/collection/ArrayCollection$Monitor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/utils/collection/ArrayCollection$Monitor<",
            "TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mMonitor:Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->setSize(IZ)V

    return-void
.end method

.method public setSize(IZ)V
    .locals 2

    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    if-ge p1, v0, :cond_2

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->shrinkWithNotify(I)V

    return-void

    :cond_1
    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void

    :cond_2
    iget-boolean p2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    sub-int v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    iget-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->fillElements([Ljava/lang/Object;II)V

    iput-boolean p2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public size()I
    .locals 0

    iget p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    return p0
.end method

.method public sort(Ljava/util/Comparator;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    new-instance v1, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;

    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v0, p1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    :cond_0
    return-void
.end method

.method public sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;",
            "Lcom/reandroid/utils/collection/SwapListener;",
            ")Z"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v6

    const/4 v0, 0x2

    if-ge v6, v0, :cond_1

    return v1

    :cond_1
    if-eqz p2, :cond_3

    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection$1;

    iget-object v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/reandroid/utils/collection/ArrayCollection$1;-><init>(Lcom/reandroid/utils/collection/ArrayCollection;[Ljava/lang/Object;IILjava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)V

    invoke-virtual {v2}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v3}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1

    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "swapListener == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;",
            "Lcom/reandroid/utils/collection/Swappable;",
            ")Z"
        }
    .end annotation

    if-eqz p2, :cond_1

    if-eq p2, p0, :cond_0

    invoke-static {p2}, Lcom/reandroid/utils/collection/SwapListener;->redirectTo(Lcom/reandroid/utils/collection/Swappable;)Lcom/reandroid/utils/collection/SwapListener;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)Z

    move-result p0

    return p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "swappable == this"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "swappable == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public sortItems(Ljava/util/Comparator;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_1

    return v1

    :cond_1
    new-instance v2, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;

    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-direct {v2, v3, v1, v0, p1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    invoke-virtual {v2}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public spliterator()Ljava/util/Spliterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "TT;>;"
        }
    .end annotation

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Not implemented"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public subList(II)Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    add-int v0, p1, p2

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    if-le v0, v1, :cond_0

    move v0, v1

    :cond_0
    if-nez p1, :cond_1

    if-ne v0, v1, :cond_1

    return-object p0

    :cond_1
    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p2

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v0, :cond_2

    aget-object v1, p0, p1

    aput-object v1, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    return-object p0
.end method

.method public bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->subList(II)Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    return-object p0
.end method

.method public subListIf(Ljava/util/function/Predicate;)Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public swap(II)Z
    .locals 3

    if-ne p1, p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aget-object v1, v0, p1

    aget-object v2, v0, p2

    aput-object v2, v0, p1

    aput-object v1, v0, p2

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    const/4 p0, 0x1

    return p0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getElements()[Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne v0, p0, :cond_0

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([TT1;)[TT1;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    array-length v2, p1

    if-eqz v2, :cond_1

    if-gt v2, v0, :cond_1

    invoke-direct {p0, v1, p1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object p1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {v1, v0, p0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    move-object p1, p0

    check-cast p1, [Ljava/lang/Object;

    return-object p0
.end method

.method public toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([TT1;)[TT1;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    array-length v1, p1

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v1

    invoke-direct {p0, v0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "EMPTY"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public trimToSize()V
    .locals 2

    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iget v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    invoke-direct {p0, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    div-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    return-void

    :cond_0
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    :cond_1
    return-void
.end method
