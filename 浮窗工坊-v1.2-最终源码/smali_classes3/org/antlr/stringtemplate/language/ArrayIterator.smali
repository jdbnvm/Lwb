.class public Lorg/antlr/stringtemplate/language/ArrayIterator;
.super Ljava/lang/Object;
.source "ArrayIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field protected array:Ljava/lang/Object;

.field protected i:I

.field protected n:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 12
    iput v0, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->i:I

    .line 18
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->array:Ljava/lang/Object;

    .line 19
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->n:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 23
    iget v0, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->i:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget p0, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->n:I

    if-ge v0, p0, :cond_0

    if-lez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2

    .line 27
    iget v0, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->i:I

    .line 28
    iget v1, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->n:I

    if-ge v0, v1, :cond_0

    .line 31
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ArrayIterator;->array:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 29
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public remove()V
    .locals 0

    .line 35
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
