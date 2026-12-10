.class public Lorg/antlr/stringtemplate/language/ArrayWrappedInList;
.super Ljava/util/ArrayList;
.source "ArrayWrappedInList.java"


# instance fields
.field protected array:Ljava/lang/Object;

.field protected n:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 17
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;->array:Ljava/lang/Object;

    .line 18
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;->n:I

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 0

    .line 22
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;->array:Ljava/lang/Object;

    invoke-static {p0, p1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 30
    iget p0, p0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;->n:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1

    .line 38
    new-instance v0, Lorg/antlr/stringtemplate/language/ArrayIterator;

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;->array:Ljava/lang/Object;

    invoke-direct {v0, p0}, Lorg/antlr/stringtemplate/language/ArrayIterator;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public size()I
    .locals 0

    .line 26
    iget p0, p0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;->n:I

    return p0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    .line 34
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ArrayWrappedInList;->array:Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    return-object p0
.end method
