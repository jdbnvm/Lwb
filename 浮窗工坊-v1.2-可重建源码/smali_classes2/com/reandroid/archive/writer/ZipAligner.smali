.class public Lcom/reandroid/archive/writer/ZipAligner;
.super Ljava/lang/Object;
.source "ZipAligner.java"


# static fields
.field private static final ALIGNMENT_4:I = 0x4

.field private static final ALIGNMENT_PAGE_4KB:I = 0x1000

.field private static final NO_ALIGNMENT:I = 0x1

.field public static final PREDICATE_NATIVE_LIBS:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final alignmentMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final alignmentPatternMapDepreciated:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/util/regex/Pattern;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private defaultAlignment:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 137
    new-instance v0, Lcom/reandroid/archive/writer/ZipAligner$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/ZipAligner$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/archive/writer/ZipAligner;->PREDICATE_NATIVE_LIBS:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentPatternMapDepreciated:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentMap:Ljava/util/Map;

    return-void
.end method

.method public static apkAligner()Lcom/reandroid/archive/writer/ZipAligner;
    .locals 3

    .line 122
    new-instance v0, Lcom/reandroid/archive/writer/ZipAligner;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/ZipAligner;-><init>()V

    const/4 v1, 0x4

    .line 123
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/writer/ZipAligner;->setDefaultAlignment(I)V

    .line 124
    sget-object v1, Lcom/reandroid/archive/writer/ZipAligner;->PREDICATE_NATIVE_LIBS:Ljava/util/function/Predicate;

    const/16 v2, 0x1000

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/archive/writer/ZipAligner;->setFileAlignment(Ljava/util/function/Predicate;I)V

    return-object v0
.end method

.method private getAlignment(Ljava/lang/String;)I
    .locals 3

    .line 94
    iget-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 95
    iget-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 96
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/function/Predicate;

    .line 97
    invoke-interface {v2, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 98
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 102
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/ZipAligner;->getAlignmentDepreciated(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_2

    return p1

    .line 106
    :cond_2
    iget p0, p0, Lcom/reandroid/archive/writer/ZipAligner;->defaultAlignment:I

    return p0
.end method

.method private getAlignmentDepreciated(Ljava/lang/String;)I
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentPatternMapDepreciated:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 111
    iget-object p0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentPatternMapDepreciated:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 112
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 113
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 114
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$static$0(Ljava/lang/String;)Z
    .locals 1

    .line 138
    const-string v0, "lib/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ".so"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static noAlignment()Lcom/reandroid/archive/writer/ZipAligner;
    .locals 2

    .line 128
    new-instance v0, Lcom/reandroid/archive/writer/ZipAligner;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/ZipAligner;-><init>()V

    const/4 v1, 0x1

    .line 129
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/writer/ZipAligner;->setDefaultAlignment(I)V

    return-object v0
.end method


# virtual methods
.method public align(JLcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 3

    .line 74
    invoke-virtual {p3}, Lcom/reandroid/archive/block/LocalFileHeader;->getSize()J

    move-result-wide v0

    add-long/2addr v0, p1

    invoke-static {v0, v1}, Lcom/reandroid/archive/block/ZipHeader;->isZip64Length(J)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 77
    invoke-virtual {p3, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setZipAlign(I)V

    .line 78
    invoke-virtual {p3}, Lcom/reandroid/archive/block/LocalFileHeader;->updateDataDescriptor()V

    .line 80
    invoke-virtual {p3}, Lcom/reandroid/archive/block/LocalFileHeader;->getMethod()I

    move-result v1

    sget v2, Lcom/reandroid/archive/Archive;->DEFLATED:I

    if-eq v1, v2, :cond_1

    .line 83
    invoke-virtual {p3}, Lcom/reandroid/archive/block/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/archive/writer/ZipAligner;->getAlignment(Ljava/lang/String;)I

    move-result p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1

    .line 87
    invoke-virtual {p3}, Lcom/reandroid/archive/block/LocalFileHeader;->countBytes()I

    move-result v0

    int-to-long v0, v0

    add-long/2addr p1, v0

    int-to-long v0, p0

    .line 88
    rem-long/2addr p1, v0

    sub-long p0, v0, p1

    rem-long/2addr p0, v0

    long-to-int v0, p0

    .line 91
    :cond_1
    invoke-virtual {p3, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setZipAlign(I)V

    return-void
.end method

.method public clearFileAlignment()V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 64
    iget-object p0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentPatternMapDepreciated:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public setDefaultAlignment(I)V
    .locals 0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    .line 70
    :cond_0
    iput p1, p0, Lcom/reandroid/archive/writer/ZipAligner;->defaultAlignment:I

    return-void
.end method

.method public setFileAlignment(Ljava/util/function/Predicate;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 43
    iget-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    if-le p2, v0, :cond_0

    .line 45
    iget-object p0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public setFileAlignment(Ljava/util/regex/Pattern;I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_0

    .line 57
    iget-object v0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentPatternMapDepreciated:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    if-le p2, v0, :cond_0

    .line 59
    iget-object p0, p0, Lcom/reandroid/archive/writer/ZipAligner;->alignmentPatternMapDepreciated:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
