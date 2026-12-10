.class public Lcom/reandroid/utils/collection/ArrayCollection;
.super Ljava/lang/Object;
.source "ArrayCollection.java"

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

    .line 1226
    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    .line 1230
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection$2;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection$2;-><init>()V

    sput-object v0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    .line 40
    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    goto :goto_0

    .line 42
    :cond_0
    new-array p1, p1, [Ljava/lang/Object;

    .line 44
    :goto_0
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 p1, 0x0

    .line 45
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

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 58
    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    goto :goto_0

    .line 60
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v1

    .line 61
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v2, Lcom/reandroid/utils/collection/ArrayCollection;

    if-eq p1, v2, :cond_1

    .line 62
    invoke-virtual {v1}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    goto :goto_0

    :cond_1
    move-object p1, v1

    .line 65
    :goto_0
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 66
    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 48
    array-length v0, p1

    if-nez v0, :cond_1

    .line 49
    :cond_0
    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    .line 51
    :cond_1
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 52
    array-length p1, p1

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    return-void
.end method

.method private arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V
    .locals 1

    const/4 p0, 0x0

    :goto_0
    if-ge p0, p3, :cond_0

    .line 1069
    aget-object v0, p1, p0

    aput-object v0, p2, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private calculateGrow()I
    .locals 6

    .line 1113
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 1116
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

    .line 1133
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

    .line 1223
    sget-object v0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object v0
.end method

.method private ensureCapacity()V
    .locals 1

    .line 1084
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v0

    if-lez v0, :cond_0

    return-void

    .line 1087
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->calculateGrow()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    return-void
.end method

.method private fillElements([Ljava/lang/Object;II)V
    .locals 2

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getInitializer()Lcom/reandroid/utils/collection/ArrayCollection$Initializer;

    move-result-object v0

    if-eqz v0, :cond_0

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    .line 365
    invoke-interface {v0, p2}, Lcom/reandroid/utils/collection/ArrayCollection$Initializer;->createNewItem(I)Ljava/lang/Object;

    move-result-object v1

    .line 366
    aput-object v1, p1, p2

    .line 367
    invoke-direct {p0, p2, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyAdd(ILjava/lang/Object;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getNewArray(I)[Ljava/lang/Object;
    .locals 0

    if-nez p1, :cond_0

    .line 1079
    sget-object p0, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    return-object p0

    .line 1081
    :cond_0
    new-array p0, p1, [Ljava/lang/Object;

    return-object p0
.end method

.method private getNewArray([Ljava/lang/Object;I)[Ljava/lang/Object;
    .locals 1

    .line 1073
    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object v0

    .line 1074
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

    .line 562
    :cond_1
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_2

    return v0

    .line 566
    :cond_2
    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    move v4, p2

    :goto_0
    if-ge v4, v2, :cond_4

    .line 568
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

    .line 576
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

    .line 599
    :cond_0
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 600
    iget p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_3

    .line 602
    aget-object v3, v1, v2

    if-eqz v3, :cond_2

    if-eqz p2, :cond_1

    if-ne p1, v3, :cond_2

    goto :goto_1

    .line 610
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

    .line 592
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

    .line 1144
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1146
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

    .line 1150
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1152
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

    .line 1209
    invoke-static {}, Lcom/reandroid/utils/collection/ArrayCollection;->empty()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    return-object p0

    .line 1211
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 1212
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addIterable(Ljava/lang/Iterable;)V

    .line 1213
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

    .line 1217
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 1218
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    .line 1219
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    return-object v0
.end method

.method private shrinkWithNotify(I)V
    .locals 6

    .line 343
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    .line 344
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 345
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr v2, v1

    sub-int/2addr p1, v1

    .line 347
    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-le v2, p1, :cond_0

    .line 349
    aget-object v4, v3, v2

    .line 350
    iget v5, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr v5, v1

    iput v5, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v5, 0x0

    .line 351
    aput-object v5, v3, v2

    .line 352
    invoke-direct {p0, v2, v4}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 355
    :cond_0
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 356
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method private slideLeft(II)V
    .locals 5

    if-eqz p2, :cond_2

    if-ltz p1, :cond_2

    .line 1011
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    .line 1012
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 1013
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 1014
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int v3, v2, p2

    :goto_0
    if-ge p1, v3, :cond_0

    add-int v4, p1, p2

    .line 1017
    aget-object v4, v1, v4

    aput-object v4, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_1
    if-ge p1, v2, :cond_1

    const/4 p2, 0x0

    .line 1020
    aput-object p2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 1022
    :cond_1
    iput v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 1023
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 1024
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    :cond_2
    return-void
.end method

.method private slideRight(II)V
    .locals 6

    .line 1027
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    .line 1028
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 1029
    invoke-virtual {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    .line 1030
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 1031
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    add-int/lit8 v3, v2, -0x1

    :goto_0
    if-lt v3, p1, :cond_0

    add-int v4, v3, p2

    .line 1034
    aget-object v5, v1, v3

    aput-object v5, v1, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    add-int/2addr v2, p2

    .line 1037
    iput v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    add-int/2addr p2, p1

    :goto_1
    if-ge p1, p2, :cond_1

    const/4 v2, 0x0

    .line 1040
    aput-object v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 1042
    :cond_1
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 1043
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method private trimToSize([Ljava/lang/Object;I)[Ljava/lang/Object;
    .locals 1

    .line 1057
    array-length v0, p1

    if-lt p2, v0, :cond_0

    return-object p1

    :cond_0
    if-nez p2, :cond_1

    const/4 p1, 0x0

    .line 1061
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1063
    :cond_1
    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object v0

    .line 1064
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

    .line 906
    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    .line 907
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 908
    invoke-direct {p0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideRight(II)V

    .line 909
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aput-object p2, v1, p1

    .line 910
    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyAdd(ILjava/lang/Object;)V

    .line 911
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 912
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

    .line 890
    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    .line 891
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 892
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity()V

    .line 893
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 894
    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aput-object p1, v3, v2

    add-int/lit8 v3, v2, 0x1

    .line 895
    iput v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 896
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 897
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    .line 898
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

    .line 650
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 651
    invoke-virtual {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->setElements([Ljava/lang/Object;)V

    return-void

    .line 654
    :cond_0
    array-length v0, p2

    .line 655
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    add-int v2, p1, v1

    .line 657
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

    .line 670
    instance-of v0, p1, Lcom/reandroid/utils/collection/SizedIterator;

    if-eqz v0, :cond_0

    .line 671
    move-object v0, p1

    check-cast v0, Lcom/reandroid/utils/collection/SizedIterator;

    invoke-interface {v0}, Lcom/reandroid/utils/collection/SizedIterator;->getRemainingSize()I

    move-result v0

    .line 672
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    .line 674
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 675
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

    .line 664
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

    .line 973
    :cond_0
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 977
    :cond_1
    iget-boolean v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v3, 0x1

    .line 978
    iput-boolean v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 979
    invoke-direct {p0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideRight(II)V

    .line 980
    iget-object v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 982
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

    .line 983
    invoke-virtual {p0, v6}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 986
    aput-object v6, v4, v5

    .line 987
    invoke-direct {p0, v5, v6}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyAdd(ILjava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    sub-int p1, v5, p1

    sub-int p1, v1, p1

    .line 991
    invoke-direct {p0, v5, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideLeft(II)V

    .line 992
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

    .line 693
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 695
    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    .line 696
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->setElements([Ljava/lang/Object;)V

    return v2

    .line 699
    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    .line 701
    iput-boolean v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 702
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

    .line 703
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v5

    if-nez v5, :cond_3

    .line 704
    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    .line 706
    :cond_3
    invoke-virtual {p0, v4}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v3, v2

    goto :goto_0

    .line 711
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

    .line 682
    :cond_0
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_1

    .line 683
    check-cast p1, Ljava/util/Collection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 686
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

    .line 392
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

    .line 1109
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    array-length v0, v0

    iget p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public clear()V
    .locals 4

    .line 869
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, 0x0

    .line 870
    iput v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 871
    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 872
    sget-object v3, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 873
    iput v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    .line 874
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    :goto_0
    if-ge v1, v0, :cond_0

    const/4 v3, 0x0

    .line 876
    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 878
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public clearTemporarily()V
    .locals 4

    .line 858
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, 0x0

    .line 859
    iput v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 860
    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 861
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    :goto_0
    if-ge v1, v0, :cond_0

    const/4 v3, 0x0

    .line 863
    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 865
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

    .line 395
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

    .line 398
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 399
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 401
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

    .line 1186
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1191
    :cond_0
    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v3, 0x1

    move v4, v1

    :goto_0
    if-ge v4, v0, :cond_2

    .line 1193
    aget-object v5, v2, v4

    if-nez v5, :cond_1

    move v5, v1

    goto :goto_1

    .line 1194
    :cond_1
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    :goto_1
    mul-int/lit8 v3, v3, 0x1f

    add-int/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1197
    :cond_2
    iput v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mHashCode:I

    return v3
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 225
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

    .line 638
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 639
    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 643
    :cond_1
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public containsEquals(Ljava/lang/Object;)Z
    .locals 0

    .line 266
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

    .line 273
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

    .line 270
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

    .line 234
    :cond_0
    iget v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v1, :cond_1

    return v0

    .line 238
    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v1, :cond_3

    .line 240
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

    .line 228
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

    .line 253
    :cond_0
    iget v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v1, :cond_1

    return v0

    .line 257
    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v1, :cond_3

    .line 259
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

    .line 247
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

    .line 87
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

    .line 124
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

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    .line 129
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    if-ge v2, p2, :cond_1

    .line 134
    aget-object v3, p0, v1

    .line 135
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

    .line 108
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

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    if-ge v2, p2, :cond_1

    .line 117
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

    .line 149
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-lt v1, p1, :cond_1

    .line 150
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

    .line 142
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->countFromLast(ILjava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public ensureCapacity(I)V
    .locals 3

    if-lez p1, :cond_0

    .line 1093
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v0

    sub-int/2addr p1, v0

    if-gtz p1, :cond_1

    :cond_0
    return-void

    .line 1097
    :cond_1
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    add-int/2addr p1, v0

    .line 1099
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    .line 1100
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 1101
    array-length v2, v1

    if-eqz v2, :cond_2

    if-eqz v0, :cond_2

    .line 1105
    invoke-direct {p0, v1, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    .line 1106
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return-void

    .line 1102
    :cond_2
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return-void
.end method

.method public ensureSize(I)V
    .locals 1

    .line 312
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 313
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

    .line 1169
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_3

    .line 1172
    check-cast p1, Lcom/reandroid/utils/collection/ArrayCollection;

    .line 1173
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v2

    .line 1174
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

    .line 1178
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

    .line 99
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->count(Ljava/lang/Class;)I

    move-result v0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-object p0

    .line 103
    :cond_0
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 104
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

    .line 90
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->count(Ljava/util/function/Predicate;)I

    move-result v0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-object p0

    .line 94
    :cond_0
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 95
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

    .line 305
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 372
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

    .line 297
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 299
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getElements()[Ljava/lang/Object;
    .locals 0

    .line 433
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

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 287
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

    .line 80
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

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 294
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

    .line 73
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mMonitor:Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 1157
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mHashCode:I

    if-eqz v0, :cond_0

    return v0

    .line 1160
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->computeHashCode()I

    move-result v0

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mHashCode:I

    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x0

    .line 509
    invoke-direct {p0, p1, v0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOf(Ljava/lang/Object;I)I
    .locals 1

    const/4 v0, 0x0

    .line 521
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOfExact(Ljava/lang/Object;)I
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 518
    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOfExact(Ljava/lang/Object;I)I
    .locals 1

    const/4 v0, 0x1

    .line 528
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;IZ)I

    move-result p0

    return p0
.end method

.method public indexOfFast(Ljava/lang/Object;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 515
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public indexOfFast(Ljava/lang/Object;I)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    .line 525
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

    .line 624
    :cond_0
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v1, -0x1

    if-nez v0, :cond_1

    return v1

    .line 628
    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v0, :cond_3

    .line 630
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

    .line 618
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfIf(ILjava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 277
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

    .line 383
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

    .line 386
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

    .line 389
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

    .line 376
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

    .line 379
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x0

    .line 531
    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->lastIndexOf(Ljava/lang/Object;Z)I

    move-result p0

    return p0
.end method

.method public lastIndexOfExact(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x1

    .line 552
    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->lastIndexOf(Ljava/lang/Object;Z)I

    move-result p0

    return p0
.end method

.method public lastIndexOfFast(Ljava/lang/Object;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 549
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

    .line 540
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

    .line 544
    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ListItr;->of(Ljava/util/List;I)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public move(II)V
    .locals 5

    if-eq p1, p2, :cond_2

    if-ltz p2, :cond_2

    add-int/lit8 v0, p2, 0x1

    .line 936
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureSize(I)V

    .line 937
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    .line 938
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 939
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 940
    aget-object v2, v1, p1

    if-le p1, p2, :cond_0

    :goto_0
    if-le p1, p2, :cond_1

    add-int/lit8 v3, p1, -0x1

    .line 943
    aget-object v3, v1, v3

    aput-object v3, v1, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge p1, p2, :cond_1

    add-int/lit8 v3, p1, 0x1

    .line 947
    aget-object v4, v1, v3

    aput-object v4, v1, p1

    move p1, v3

    goto :goto_1

    .line 950
    :cond_1
    aput-object v2, v1, p2

    .line 951
    iput-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 952
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 953
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    :cond_2
    return-void
.end method

.method public move(Ljava/lang/Object;I)V
    .locals 0

    .line 927
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 929
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->move(II)V

    :cond_0
    return-void
.end method

.method public onChanged()V
    .locals 1

    const/4 v0, 0x0

    .line 1141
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

    .line 997
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    .line 998
    invoke-direct {p0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->slideLeft(II)V

    .line 999
    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 0

    .line 883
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

    .line 717
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 721
    :cond_0
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_1

    return v1

    :cond_1
    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_4

    .line 727
    aget-object v5, v0, v3

    .line 728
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

    .line 730
    aput-object v6, v0, v3

    .line 731
    invoke-direct {p0, v3, v5}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    if-nez v4, :cond_5

    return v1

    .line 740
    :cond_5
    iget-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne p1, v0, :cond_9

    .line 743
    iget p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr p1, v4

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v3, 0x1

    if-nez p1, :cond_6

    .line 745
    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    .line 748
    :cond_6
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    move v4, v1

    :goto_1
    if-ge v1, v2, :cond_8

    .line 751
    aget-object v5, v0, v1

    if-eqz v5, :cond_7

    .line 755
    aput-object v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 758
    :cond_8
    iput v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 759
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    .line 741
    :cond_9
    new-instance p0, Ljava/util/ConcurrentModificationException;

    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p0
.end method

.method public removeAllIndexes([I)Z
    .locals 9

    .line 807
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 808
    array-length v2, p1

    if-eqz v2, :cond_7

    .line 811
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_0

    return v1

    .line 816
    :cond_0
    array-length v3, p1

    move v4, v1

    move v5, v4

    :goto_0
    if-ge v4, v3, :cond_2

    .line 818
    aget v6, p1, v4

    if-ltz v6, :cond_1

    if-ge v6, v2, :cond_1

    .line 822
    aget-object v7, v0, v6

    const/4 v8, 0x0

    .line 823
    aput-object v8, v0, v6

    .line 824
    invoke-direct {p0, v4, v7}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v5, :cond_3

    return v1

    .line 830
    :cond_3
    iget p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr p1, v5

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v3, 0x1

    if-nez p1, :cond_4

    .line 832
    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    .line 835
    :cond_4
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    move v4, v1

    :goto_1
    if-ge v1, v2, :cond_6

    .line 838
    aget-object v5, v0, v1

    if-eqz v5, :cond_5

    .line 842
    aput-object v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 845
    :cond_6
    iput v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 846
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

    .line 764
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 768
    :cond_0
    iget v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-nez v2, :cond_1

    return v1

    :cond_1
    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_3

    .line 774
    aget-object v5, v0, v3

    .line 775
    invoke-interface {p1, v5}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v6, 0x0

    .line 776
    aput-object v6, v0, v3

    .line 777
    invoke-direct {p0, v3, v5}, Lcom/reandroid/utils/collection/ArrayCollection;->notifyRemoved(ILjava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-nez v4, :cond_4

    return v1

    .line 784
    :cond_4
    iget-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne p1, v0, :cond_8

    .line 787
    iget p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    sub-int/2addr p1, v4

    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    const/4 v3, 0x1

    if-nez p1, :cond_5

    .line 789
    sget-object p1, Lcom/reandroid/utils/collection/ArrayCollection;->EMPTY_OBJECTS:[Ljava/lang/Object;

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    .line 792
    :cond_5
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p1

    move v4, v1

    :goto_1
    if-ge v1, v2, :cond_7

    .line 795
    aget-object v5, v0, v1

    if-eqz v5, :cond_6

    .line 799
    aput-object v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 802
    :cond_7
    iput v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 803
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    return v3

    .line 785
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

    .line 466
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 470
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 471
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    .line 472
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

    .line 1003
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    .line 1004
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

    .line 851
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

    .line 415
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

    .line 418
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

    .line 421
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

    .line 499
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArray()[Ljava/lang/Object;

    move-result-object v0

    .line 500
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne v0, p0, :cond_0

    array-length p0, v0

    if-eqz p0, :cond_0

    .line 501
    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    .line 503
    :cond_0
    invoke-static {v0}, Lcom/reandroid/utils/collection/ArrayUtil;->reverse([Ljava/lang/Object;)V

    .line 504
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

    .line 405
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

    .line 408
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

    .line 411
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

    .line 960
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureSize(I)V

    .line 961
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    aget-object v1, v0, p1

    .line 962
    aput-object p2, v0, p1

    if-eq p2, v1, :cond_0

    .line 964
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    :cond_0
    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public setElements([Ljava/lang/Object;)V
    .locals 1

    .line 436
    array-length v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->setElements([Ljava/lang/Object;I)V

    return-void
.end method

.method public setElements([Ljava/lang/Object;I)V
    .locals 0

    .line 439
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 440
    iput p2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 441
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

    .line 83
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

    .line 76
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mMonitor:Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    .line 317
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->setSize(IZ)V

    return-void
.end method

.method public setSize(IZ)V
    .locals 2

    .line 320
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    if-ge p1, v0, :cond_2

    if-eqz p2, :cond_1

    .line 326
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->shrinkWithNotify(I)V

    return-void

    .line 328
    :cond_1
    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void

    .line 333
    :cond_2
    iget-boolean p2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x1

    .line 334
    iput-boolean v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    sub-int v1, p1, v0

    .line 336
    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    .line 337
    iput p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    .line 338
    iget-object p1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->fillElements([Ljava/lang/Object;II)V

    .line 339
    iput-boolean p2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public size()I
    .locals 0

    .line 309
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

    .line 158
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    if-nez v0, :cond_0

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 165
    new-instance v1, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;

    iget-object v2, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v0, p1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    .line 166
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 167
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

    .line 196
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 199
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v6

    const/4 v0, 0x2

    if-ge v6, v0, :cond_1

    return v1

    :cond_1
    if-eqz p2, :cond_3

    .line 206
    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection$1;

    iget-object v4, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/reandroid/utils/collection/ArrayCollection$1;-><init>(Lcom/reandroid/utils/collection/ArrayCollection;[Ljava/lang/Object;IILjava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)V

    .line 213
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 214
    invoke-virtual {v3}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1

    .line 204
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

    .line 193
    invoke-static {p2}, Lcom/reandroid/utils/collection/SwapListener;->redirectTo(Lcom/reandroid/utils/collection/Swappable;)Lcom/reandroid/utils/collection/SwapListener;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)Z

    move-result p0

    return p0

    .line 191
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "swappable == this"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 188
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

    .line 171
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 174
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_1

    return v1

    .line 178
    :cond_1
    new-instance v2, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;

    iget-object v3, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    invoke-direct {v2, v3, v1, v0, p1}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;-><init>([Ljava/lang/Object;IILjava/util/Comparator;)V

    .line 179
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/ArraySort$ObjectSort;->sort()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 180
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

    .line 536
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

    .line 484
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    if-le v0, v1, :cond_0

    move v0, v1

    :cond_0
    if-nez p1, :cond_1

    if-ne v0, v1, :cond_1

    return-object p0

    .line 491
    :cond_1
    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->getNewArray(I)[Ljava/lang/Object;

    move-result-object p2

    .line 492
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    :goto_0
    if-ge p1, v0, :cond_2

    .line 494
    aget-object v1, p0, p1

    aput-object v1, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 496
    :cond_2
    new-instance p0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    return-object p0
.end method

.method public bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    .line 24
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

    .line 477
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 478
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

    .line 919
    :cond_0
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 920
    aget-object v1, v0, p1

    .line 921
    aget-object v2, v0, p2

    aput-object v2, v0, p1

    .line 922
    aput-object v1, v0, p2

    .line 923
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    const/4 p0, 0x1

    return p0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 2

    .line 426
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->getElements()[Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    .line 427
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    if-ne v0, p0, :cond_0

    .line 428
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

    .line 446
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 450
    :cond_0
    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 451
    array-length v2, p1

    if-eqz v2, :cond_1

    if-gt v2, v0, :cond_1

    .line 453
    invoke-direct {p0, v1, p1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object p1

    .line 456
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

    .line 459
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 460
    array-length v1, p1

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v1

    .line 461
    invoke-direct {p0, v0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayCopy([Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1202
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 1203
    const-string p0, "EMPTY"

    return-object p0

    .line 1205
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

    .line 1046
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLocked:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->availableCapacity()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1052
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    iget v1, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    invoke-direct {p0, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mElements:[Ljava/lang/Object;

    .line 1053
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->size:I

    div-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    return-void

    .line 1047
    :cond_0
    iget v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    if-nez v0, :cond_1

    .line 1048
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/reandroid/utils/collection/ArrayCollection;->mLastGrow:I

    :cond_1
    return-void
.end method
