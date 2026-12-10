.class public Lorg/jf/dexlib2/dexbacked/model/DexStringSection;
.super Ljava/lang/Object;
.source "DexStringSection.java"

# interfaces
.implements Ljava/util/List;
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/List<",
        "Lorg/jf/dexlib2/dexbacked/model/DexString;",
        ">;",
        "Ljava/util/function/Function<",
        "Lorg/jf/dexlib2/dexbacked/model/DexString;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

.field private final stringList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-array p1, p1, [Lorg/jf/dexlib2/dexbacked/model/DexString;

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    .line 36
    new-instance p1, Lorg/jf/util/collection/ComputingList;

    invoke-direct {p1, p0, p0}, Lorg/jf/util/collection/ComputingList;-><init>(Ljava/util/List;Ljava/util/function/Function;)V

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->stringList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public bridge synthetic add(ILjava/lang/Object;)V
    .locals 0

    .line 31
    check-cast p2, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->add(ILorg/jf/dexlib2/dexbacked/model/DexString;)V

    return-void
.end method

.method public add(ILorg/jf/dexlib2/dexbacked/model/DexString;)V
    .locals 0

    .line 151
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    aput-object p2, p0, p1

    return-void
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0

    .line 31
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->add(Lorg/jf/dexlib2/dexbacked/model/DexString;)Z

    move-result p0

    return p0
.end method

.method public add(Lorg/jf/dexlib2/dexbacked/model/DexString;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/model/DexString;",
            ">;)Z"
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/model/DexString;",
            ">;)Z"
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 31
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->apply(Lorg/jf/dexlib2/dexbacked/model/DexString;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public apply(Lorg/jf/dexlib2/dexbacked/model/DexString;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 189
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public clear()V
    .locals 0

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 64
    instance-of v0, p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    if-eqz v0, :cond_0

    .line 65
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->contains(Lorg/jf/dexlib2/dexbacked/model/DexString;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public contains(Lorg/jf/dexlib2/dexbacked/model/DexString;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 73
    :cond_0
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getStringSection()Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    move-result-object v1

    if-eq v1, p0, :cond_1

    return v0

    .line 76
    :cond_1
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getIndex()I

    move-result v1

    if-ltz v1, :cond_2

    .line 77
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 80
    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lorg/jf/dexlib2/dexbacked/model/DexString;
    .locals 0

    if-gez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 141
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getStringList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 52
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->stringList:Ljava/util/List;

    return-object p0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 0

    .line 159
    instance-of p0, p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    if-eqz p0, :cond_0

    .line 160
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getIndex()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 60
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    array-length p0, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/jf/dexlib2/dexbacked/model/DexString;",
            ">;"
        }
    .end annotation

    .line 85
    new-instance v0, Lorg/jf/util/collection/ArrayIterator;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-direct {v0, p0}, Lorg/jf/util/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 0

    .line 166
    instance-of p0, p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    if-eqz p0, :cond_0

    .line 167
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getIndex()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "Lorg/jf/dexlib2/dexbacked/model/DexString;",
            ">;"
        }
    .end annotation

    .line 174
    new-instance v0, Lorg/jf/util/collection/ArrayListIterator;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-direct {v0, p0}, Lorg/jf/util/collection/ArrayListIterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Lorg/jf/dexlib2/dexbacked/model/DexString;",
            ">;"
        }
    .end annotation

    .line 179
    new-instance v0, Lorg/jf/util/collection/ArrayListIterator;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-direct {v0, p0, p1}, Lorg/jf/util/collection/ArrayListIterator;-><init>([Ljava/lang/Object;I)V

    return-object v0
.end method

.method public load(Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V
    .locals 6

    .line 39
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    .line 40
    array-length v1, v0

    .line 41
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    mul-int v4, v3, p3

    add-int/2addr v4, p2

    .line 44
    invoke-virtual {p1, v4}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v4

    .line 45
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 46
    invoke-virtual {v2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v4

    .line 47
    invoke-virtual {v2, v4}, Lorg/jf/dexlib2/dexbacked/DexReader;->readString(I)Ljava/lang/String;

    move-result-object v4

    .line 48
    new-instance v5, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-direct {v5, p0, v3, v4}, Lorg/jf/dexlib2/dexbacked/model/DexString;-><init>(Lorg/jf/dexlib2/dexbacked/model/DexStringSection;ILjava/lang/String;)V

    aput-object v5, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic remove(I)Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->remove(I)Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lorg/jf/dexlib2/dexbacked/model/DexString;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p0, 0x0

    return p0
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

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 31
    check-cast p2, Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->set(ILorg/jf/dexlib2/dexbacked/model/DexString;)Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    return-object p0
.end method

.method public set(ILorg/jf/dexlib2/dexbacked/model/DexString;)Lorg/jf/dexlib2/dexbacked/model/DexString;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 56
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    array-length p0, p0

    return p0
.end method

.method public subList(II)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/dexbacked/model/DexString;",
            ">;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 0

    .line 90
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->array:[Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0}, [Lorg/jf/dexlib2/dexbacked/model/DexString;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    return-object p0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    return-object p1
.end method
