.class public Lcom/reandroid/utils/io/FileIterator;
.super Ljava/lang/Object;
.source "FileIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private currentFile:Ljava/io/File;

.field private currentIterator:Lcom/reandroid/utils/io/FileIterator;

.field private final file:Ljava/io/File;

.field private final files:[Ljava/io/File;

.field private final filter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private index:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 129
    new-instance v0, Lcom/reandroid/utils/io/FileIterator$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/utils/io/FileIterator$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/utils/io/FileIterator;->NAME_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, p1, v0, v0}, Lcom/reandroid/utils/io/FileIterator;-><init>(Ljava/io/File;Ljava/util/function/Predicate;Ljava/util/Comparator;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/util/Comparator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Comparator<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/utils/io/FileIterator;-><init>(Ljava/io/File;Ljava/util/function/Predicate;Ljava/util/Comparator;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Predicate<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/io/FileIterator;-><init>(Ljava/io/File;Ljava/util/function/Predicate;Ljava/util/Comparator;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/util/function/Predicate;Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Predicate<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/Comparator<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/utils/io/FileIterator;->file:Ljava/io/File;

    .line 39
    iput-object p2, p0, Lcom/reandroid/utils/io/FileIterator;->filter:Ljava/util/function/Predicate;

    .line 40
    iput-object p3, p0, Lcom/reandroid/utils/io/FileIterator;->comparator:Ljava/util/Comparator;

    .line 42
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 43
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    .line 45
    invoke-static {p1, p3}, Lcom/reandroid/utils/collection/ArraySort;->sort([Ljava/lang/Object;Ljava/util/Comparator;)Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 50
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/reandroid/utils/io/FileIterator;->files:[Ljava/io/File;

    const/4 p1, -0x2

    .line 51
    iput p1, p0, Lcom/reandroid/utils/io/FileIterator;->index:I

    return-void
.end method

.method private computeNext()Ljava/io/File;
    .locals 2

    .line 83
    iget v0, p0, Lcom/reandroid/utils/io/FileIterator;->index:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_0

    const/4 v0, -0x1

    .line 84
    iput v0, p0, Lcom/reandroid/utils/io/FileIterator;->index:I

    .line 85
    iget-object v0, p0, Lcom/reandroid/utils/io/FileIterator;->file:Ljava/io/File;

    .line 86
    invoke-direct {p0, v0}, Lcom/reandroid/utils/io/FileIterator;->matchesFile(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 90
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/utils/io/FileIterator;->getCurrentIterator()Lcom/reandroid/utils/io/FileIterator;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FileIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FileIterator;->next()Ljava/io/File;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getCurrent()Ljava/io/File;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/reandroid/utils/io/FileIterator;->currentFile:Ljava/io/File;

    if-nez v0, :cond_0

    .line 77
    invoke-direct {p0}, Lcom/reandroid/utils/io/FileIterator;->computeNext()Ljava/io/File;

    move-result-object v0

    .line 78
    iput-object v0, p0, Lcom/reandroid/utils/io/FileIterator;->currentFile:Ljava/io/File;

    :cond_0
    return-object v0
.end method

.method private getCurrentIterator()Lcom/reandroid/utils/io/FileIterator;
    .locals 8

    .line 97
    iget-object v0, p0, Lcom/reandroid/utils/io/FileIterator;->currentIterator:Lcom/reandroid/utils/io/FileIterator;

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FileIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 101
    :cond_0
    iget v1, p0, Lcom/reandroid/utils/io/FileIterator;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/utils/io/FileIterator;->index:I

    .line 102
    iget-object v2, p0, Lcom/reandroid/utils/io/FileIterator;->files:[Ljava/io/File;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 103
    array-length v4, v2

    if-ge v1, v4, :cond_2

    .line 107
    array-length v4, v2

    :goto_0
    if-ge v1, v4, :cond_1

    .line 110
    new-instance v0, Lcom/reandroid/utils/io/FileIterator;

    aget-object v5, v2, v1

    iget-object v6, p0, Lcom/reandroid/utils/io/FileIterator;->filter:Ljava/util/function/Predicate;

    iget-object v7, p0, Lcom/reandroid/utils/io/FileIterator;->comparator:Ljava/util/Comparator;

    invoke-direct {v0, v5, v6, v7}, Lcom/reandroid/utils/io/FileIterator;-><init>(Ljava/io/File;Ljava/util/function/Predicate;Ljava/util/Comparator;)V

    .line 111
    aput-object v3, v2, v1

    .line 112
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FileIterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    add-int/lit8 v1, v1, 0x1

    move-object v0, v3

    goto :goto_0

    .line 118
    :cond_1
    iput v1, p0, Lcom/reandroid/utils/io/FileIterator;->index:I

    .line 119
    iput-object v0, p0, Lcom/reandroid/utils/io/FileIterator;->currentIterator:Lcom/reandroid/utils/io/FileIterator;

    return-object v0

    .line 104
    :cond_2
    iput-object v3, p0, Lcom/reandroid/utils/io/FileIterator;->currentIterator:Lcom/reandroid/utils/io/FileIterator;

    return-object v3
.end method

.method public static getExtensionFilter(Ljava/lang/String;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/function/Predicate<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 143
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object p0

    return-object p0

    .line 145
    :cond_0
    new-instance v0, Lcom/reandroid/utils/io/FileIterator$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/io/FileIterator$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$getExtensionFilter$1(Ljava/lang/String;Ljava/io/File;)Z
    .locals 0

    .line 145
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$static$0(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 130
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    .line 131
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v0, :cond_0

    if-nez v1, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_0
    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    .line 138
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 139
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private matchesFile(Ljava/io/File;)Z
    .locals 2

    .line 123
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 126
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/io/FileIterator;->filter:Ljava/util/function/Predicate;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/reandroid/utils/io/FileIterator;->getCurrent()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/io/File;
    .locals 2

    .line 70
    invoke-direct {p0}, Lcom/reandroid/utils/io/FileIterator;->getCurrent()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 71
    iput-object v1, p0, Lcom/reandroid/utils/io/FileIterator;->currentFile:Ljava/io/File;

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FileIterator;->next()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method
