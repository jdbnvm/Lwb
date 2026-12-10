.class public Lorg/jf/dexlib2/util/AnnotatedBytes;
.super Ljava/lang/Object;
.source "AnnotatedBytes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;,
        Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;
    }
.end annotation


# instance fields
.field private annotatations:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;",
            ">;"
        }
    .end annotation
.end field

.field private cursor:I

.field private endLimit:I

.field private hexCols:I

.field private indentLevel:I

.field private outputWidth:I

.field private startLimit:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    const/16 v0, 0x8

    .line 80
    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->hexCols:I

    const/4 v0, -0x1

    .line 82
    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->startLimit:I

    .line 83
    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->endLimit:I

    .line 86
    iput p1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->outputWidth:I

    return-void
.end method

.method private formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p2, :cond_0

    .line 229
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "[0x%x, 0x%x) \"%s\""

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 231
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p3}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "[0x%x, ) \"%s\""

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private formatAnnotation(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 223
    iget-object v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->higherKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 224
    invoke-direct {p0, p1, v0, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public varargs annotate(ILjava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 122
    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->startLimit:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    iget v3, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->endLimit:I

    if-eq v3, v2, :cond_1

    iget v2, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    if-lt v2, v0, :cond_0

    if-lt v2, v3, :cond_1

    .line 123
    :cond_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const-string p1, "Annotating outside the parent bounds"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_1
    if-eqz p3, :cond_2

    .line 127
    array-length v0, p3

    if-lez v0, :cond_2

    .line 128
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 132
    :cond_2
    iget p3, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int v0, p3, p1

    .line 137
    iget-object v2, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 138
    const-string v2, "Cannot add annotation %s, due to existing annotation %s"

    if-nez p3, :cond_3

    .line 140
    iget-object v3, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    iget v4, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/TreeMap;->lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 142
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 143
    iget-object v4, v4, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-eqz v4, :cond_4

    .line 145
    new-instance p3, Lorg/jf/util/ExceptionWithContext;

    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, v0

    .line 147
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 148
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object v0, v4, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    invoke-direct {p0, p2, v0}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p3, v2, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p3

    :cond_3
    if-lez p1, :cond_4

    .line 153
    iget-object v3, p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-eqz v3, :cond_4

    .line 155
    new-instance p3, Lorg/jf/util/ExceptionWithContext;

    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, v0

    .line 157
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    iget-object v0, v3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    .line 158
    invoke-direct {p0, p2, v0}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p3, v2, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p3

    :cond_4
    const/4 v3, 0x0

    if-lez p1, :cond_8

    .line 164
    iget-object v4, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    iget v5, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/TreeMap;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    if-eqz v4, :cond_8

    .line 166
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ge v5, v0, :cond_7

    .line 170
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 171
    iget-object v0, p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-nez v0, :cond_6

    .line 178
    iget-object v0, p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 179
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    iget v3, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, v3

    .line 181
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v3, p1, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 182
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object p3, p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    .line 183
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    iget-object p3, p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    .line 182
    invoke-direct {p0, v5, p2, p3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v2, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 186
    :cond_5
    new-instance p3, Lorg/jf/util/ExceptionWithContext;

    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, v0

    .line 188
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 189
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Cannot add annotation %s, due to existing annotation endpoint at %d"

    invoke-direct {p3, p1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p3

    .line 173
    :cond_6
    new-instance p3, Lorg/jf/util/ExceptionWithContext;

    iget v1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, v1

    .line 175
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v1, p1, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, v0, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    .line 176
    invoke-direct {p0, v5, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p3, v2, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p3

    :cond_7
    if-ne v5, v0, :cond_8

    .line 194
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    goto :goto_0

    :cond_8
    move-object v1, v3

    :goto_0
    if-nez p3, :cond_9

    .line 204
    new-instance p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    invoke-direct {p3, v3}, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;-><init>(Lorg/jf/dexlib2/util/AnnotatedBytes$1;)V

    .line 205
    iget-object v2, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    iget v4, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4, p3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    if-nez p1, :cond_a

    .line 208
    iget-object p3, p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    new-instance v0, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    iget v1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->indentLevel:I

    invoke-direct {v0, v1, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;-><init>(ILjava/lang/String;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 210
    :cond_a
    new-instance v2, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    iget v4, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->indentLevel:I

    invoke-direct {v2, v4, p2}, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;-><init>(ILjava/lang/String;)V

    iput-object v2, p3, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-nez v1, :cond_b

    .line 214
    new-instance p2, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    invoke-direct {p2, v3}, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;-><init>(Lorg/jf/dexlib2/util/AnnotatedBytes$1;)V

    .line 215
    iget-object p3, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0, p2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    :cond_b
    :goto_1
    iget p2, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    return-void
.end method

.method public varargs annotateTo(ILjava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 108
    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1, p2, p3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public clearLimit()V
    .locals 1

    const/4 v0, -0x1

    .line 335
    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->startLimit:I

    .line 336
    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->endLimit:I

    return-void
.end method

.method public deindent()V
    .locals 1

    .line 240
    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->indentLevel:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->indentLevel:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 242
    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->indentLevel:I

    :cond_0
    return-void
.end method

.method public getAnnotationWidth()I
    .locals 2

    .line 273
    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->hexCols:I

    shl-int/lit8 v1, v0, 0x1

    add-int/lit8 v1, v1, 0x8

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    .line 275
    iget p0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->outputWidth:I

    sub-int/2addr p0, v1

    return p0
.end method

.method public getCursor()I
    .locals 0

    .line 247
    iget p0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    return p0
.end method

.method public indent()V
    .locals 1

    .line 236
    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->indentLevel:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->indentLevel:I

    return-void
.end method

.method public moveBy(I)V
    .locals 1

    .line 104
    iget v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    return-void
.end method

.method public moveTo(I)V
    .locals 0

    .line 95
    iput p1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->cursor:I

    return-void
.end method

.method public setLimit(II)V
    .locals 0

    .line 330
    iput p1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->startLimit:I

    .line 331
    iput p2, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->endLimit:I

    return-void
.end method

.method public writeAnnotations(Ljava/io/Writer;[BI)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    invoke-virtual {p0}, Lorg/jf/dexlib2/util/AnnotatedBytes;->getAnnotationWidth()I

    move-result v0

    .line 285
    iget v1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->outputWidth:I

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x1

    .line 287
    const-string v2, " "

    const/16 v3, 0x3e8

    invoke-static {v2, v3}, Lorg/jf/util/StringUtils;->repeat(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 289
    new-instance v7, Lorg/jf/util/TwoColumnOutput;

    const-string v2, "|"

    invoke-direct {v7, p1, v1, v0, v2}, Lorg/jf/util/TwoColumnOutput;-><init>(Ljava/io/Writer;IILjava/lang/String;)V

    .line 291
    iget-object v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Integer;

    .line 292
    iget-object v1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, [Ljava/lang/Integer;

    .line 294
    iget-object v0, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v0

    new-array v0, v0, [Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 295
    iget-object v1, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, [Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    const/4 v10, 0x0

    move v0, v10

    .line 297
    :goto_0
    array-length v1, v8

    add-int/lit8 v1, v1, -0x1

    const-string v11, ""

    if-ge v0, v1, :cond_2

    .line 298
    aget-object v1, v8, v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v12, v0, 0x1

    .line 299
    aget-object v2, v8, v12

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 301
    aget-object v0, v9, v0

    .line 303
    iget-object v3, v0, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    .line 304
    iget v5, v4, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->indentLevel:I

    shl-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v10, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 305
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v4, v4, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v11, v4}, Lorg/jf/util/TwoColumnOutput;->write(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 309
    :cond_0
    iget-object v0, v0, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-eqz v0, :cond_1

    .line 311
    iget v3, v0, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->indentLevel:I

    shl-int/lit8 v3, v3, 0x1

    invoke-virtual {v6, v10, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 312
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lorg/jf/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :cond_1
    move v0, v1

    add-int v1, v0, p3

    sub-int/2addr v2, v0

    .line 317
    iget v4, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->hexCols:I

    const/4 v5, 0x6

    move v3, v1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/jf/util/Hex;->dump([BIIIII)Ljava/lang/String;

    move-result-object v1

    .line 319
    invoke-virtual {v7, v1, v11}, Lorg/jf/util/TwoColumnOutput;->write(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v12

    goto :goto_0

    :cond_2
    move-object/from16 v0, p2

    .line 322
    array-length v1, v8

    add-int/lit8 v1, v1, -0x1

    aget-object v1, v8, v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 323
    array-length v2, v0

    if-ge v1, v2, :cond_3

    move v2, v1

    add-int v1, v2, p3

    .line 324
    array-length v3, v0

    sub-int v3, v3, p3

    sub-int v2, v3, v2

    iget v4, p0, Lorg/jf/dexlib2/util/AnnotatedBytes;->hexCols:I

    const/4 v5, 0x6

    move v3, v1

    invoke-static/range {v0 .. v5}, Lorg/jf/util/Hex;->dump([BIIIII)Ljava/lang/String;

    move-result-object p0

    .line 325
    invoke-virtual {v7, p0, v11}, Lorg/jf/util/TwoColumnOutput;->write(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method
