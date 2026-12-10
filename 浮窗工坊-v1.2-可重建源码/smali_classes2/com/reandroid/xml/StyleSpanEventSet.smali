.class public Lcom/reandroid/xml/StyleSpanEventSet;
.super Ljava/lang/Object;
.source "StyleSpanEventSet.java"


# instance fields
.field private final eventList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/xml/StyleSpanEvent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/xml/StyleSpanEventSet;->eventList:Ljava/util/List;

    return-void
.end method

.method private static create(Ljava/lang/String;)[Lcom/reandroid/xml/StyleSpanEventSet;
    .locals 5

    .line 82
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 83
    new-array v1, v1, [Lcom/reandroid/xml/StyleSpanEventSet;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 85
    new-instance v3, Lcom/reandroid/xml/StyleSpanEventSet;

    invoke-direct {v3}, Lcom/reandroid/xml/StyleSpanEventSet;-><init>()V

    .line 86
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lcom/reandroid/xml/StyleSpanEventSet;->addChar(C)V

    .line 87
    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 89
    :cond_0
    new-instance p0, Lcom/reandroid/xml/StyleSpanEventSet;

    invoke-direct {p0}, Lcom/reandroid/xml/StyleSpanEventSet;-><init>()V

    aput-object p0, v1, v0

    return-object v1
.end method

.method private static create(Ljava/lang/String;Lcom/reandroid/xml/SpanSet;)[Lcom/reandroid/xml/StyleSpanEventSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/reandroid/xml/SpanSet<",
            "*>;)[",
            "Lcom/reandroid/xml/StyleSpanEventSet;"
        }
    .end annotation

    .line 77
    invoke-static {p0}, Lcom/reandroid/xml/StyleSpanEventSet;->create(Ljava/lang/String;)[Lcom/reandroid/xml/StyleSpanEventSet;

    move-result-object p0

    .line 78
    invoke-static {p0, p1}, Lcom/reandroid/xml/StyleSpanEventSet;->fill([Lcom/reandroid/xml/StyleSpanEventSet;Lcom/reandroid/xml/SpanSet;)V

    return-object p0
.end method

.method private static fill([Lcom/reandroid/xml/StyleSpanEventSet;Lcom/reandroid/xml/SpanSet;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/xml/StyleSpanEventSet;",
            "Lcom/reandroid/xml/SpanSet<",
            "*>;)V"
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Lcom/reandroid/xml/SpanSet;->getSpans()Ljava/util/Iterator;

    move-result-object p1

    .line 94
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 95
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/Span;

    .line 96
    invoke-interface {v0}, Lcom/reandroid/xml/Span;->getFirstChar()I

    move-result v1

    .line 97
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 100
    invoke-interface {v0}, Lcom/reandroid/xml/Span;->getLastChar()I

    move-result v2

    .line 101
    array-length v3, p0

    if-ge v2, v3, :cond_0

    .line 104
    aget-object v3, p0, v1

    if-lt v1, v2, :cond_1

    .line 106
    invoke-virtual {v3, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->addStartEnd(Lcom/reandroid/xml/Span;)V

    goto :goto_0

    .line 109
    :cond_1
    invoke-virtual {v3, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->addStart(Lcom/reandroid/xml/Span;)V

    .line 110
    aget-object v1, p0, v2

    .line 111
    invoke-virtual {v1, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->addEnd(Lcom/reandroid/xml/Span;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private getEventList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/xml/StyleSpanEvent;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object p0, p0, Lcom/reandroid/xml/StyleSpanEventSet;->eventList:Ljava/util/List;

    .line 51
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method

.method public static serialize(Ljava/lang/String;Lcom/reandroid/xml/SpanSet;)Lcom/reandroid/xml/StyleDocument;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/reandroid/xml/SpanSet<",
            "*>;)",
            "Lcom/reandroid/xml/StyleDocument;"
        }
    .end annotation

    .line 65
    :try_start_0
    invoke-static {p0, p1}, Lcom/reandroid/xml/StyleSpanEventSet;->create(Ljava/lang/String;Lcom/reandroid/xml/SpanSet;)[Lcom/reandroid/xml/StyleSpanEventSet;

    move-result-object p0

    .line 66
    new-instance p1, Lcom/reandroid/xml/StyleDocument;

    invoke-direct {p1}, Lcom/reandroid/xml/StyleDocument;-><init>()V

    .line 67
    new-instance v0, Lcom/reandroid/xml/DocumentSerializer;

    invoke-direct {v0, p1}, Lcom/reandroid/xml/DocumentSerializer;-><init>(Lcom/reandroid/xml/XMLDocument;)V

    .line 68
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 69
    invoke-virtual {v3, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object p1

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public add(Lcom/reandroid/xml/StyleSpanEvent;)V
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/xml/StyleSpanEventSet;->eventList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addChar(C)V
    .locals 1

    .line 35
    new-instance v0, Lcom/reandroid/xml/StyleSpanEvent;

    invoke-direct {v0, p1}, Lcom/reandroid/xml/StyleSpanEvent;-><init>(C)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->add(Lcom/reandroid/xml/StyleSpanEvent;)V

    return-void
.end method

.method public addEnd(Lcom/reandroid/xml/Span;)V
    .locals 2

    .line 41
    new-instance v0, Lcom/reandroid/xml/StyleSpanEvent;

    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_END_TAG:I

    invoke-direct {v0, v1, p1}, Lcom/reandroid/xml/StyleSpanEvent;-><init>(ILcom/reandroid/xml/Span;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->add(Lcom/reandroid/xml/StyleSpanEvent;)V

    return-void
.end method

.method public addStart(Lcom/reandroid/xml/Span;)V
    .locals 2

    .line 38
    new-instance v0, Lcom/reandroid/xml/StyleSpanEvent;

    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_TAG:I

    invoke-direct {v0, v1, p1}, Lcom/reandroid/xml/StyleSpanEvent;-><init>(ILcom/reandroid/xml/Span;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->add(Lcom/reandroid/xml/StyleSpanEvent;)V

    return-void
.end method

.method public addStartEnd(Lcom/reandroid/xml/Span;)V
    .locals 2

    .line 44
    new-instance v0, Lcom/reandroid/xml/StyleSpanEvent;

    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_END:I

    invoke-direct {v0, v1, p1}, Lcom/reandroid/xml/StyleSpanEvent;-><init>(ILcom/reandroid/xml/Span;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleSpanEventSet;->add(Lcom/reandroid/xml/StyleSpanEvent;)V

    return-void
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lcom/reandroid/xml/StyleSpanEventSet;->getEventList()Ljava/util/List;

    move-result-object p0

    .line 57
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 59
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/xml/StyleSpanEvent;

    .line 60
    invoke-virtual {v2, p1}, Lcom/reandroid/xml/StyleSpanEvent;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
