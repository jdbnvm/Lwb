.class public Lcom/reandroid/dex/base/ParallelIntegerPair;
.super Ljava/lang/Object;
.source "ParallelIntegerPair.java"

# interfaces
.implements Lcom/reandroid/dex/base/IntegerPair;
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# instance fields
.field private final first:Lcom/reandroid/dex/base/ParallelReference;

.field private final second:Lcom/reandroid/dex/base/ParallelReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lcom/reandroid/dex/base/ParallelReference;

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->first:Lcom/reandroid/dex/base/ParallelReference;

    .line 29
    new-instance v0, Lcom/reandroid/dex/base/ParallelReference;

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->second:Lcom/reandroid/dex/base/ParallelReference;

    return-void
.end method

.method public static combine(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/base/IntegerPair;
    .locals 1

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    return-object p0

    .line 88
    :cond_1
    instance-of v0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;

    if-eqz v0, :cond_2

    .line 89
    check-cast p0, Lcom/reandroid/dex/base/ParallelIntegerPair;

    .line 90
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelIntegerPair;->add(Lcom/reandroid/dex/base/IntegerPair;)V

    return-object p0

    .line 93
    :cond_2
    new-instance v0, Lcom/reandroid/dex/base/ParallelIntegerPair;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;-><init>(Lcom/reandroid/dex/base/IntegerPair;)V

    .line 94
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/ParallelIntegerPair;->add(Lcom/reandroid/dex/base/IntegerPair;)V

    return-object v0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/base/IntegerPair;)V
    .locals 2

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getFirst()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/ParallelReference;->add(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getSecond()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->add(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method public contains(Lcom/reandroid/dex/base/IntegerPair;)Z
    .locals 2

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getFirst()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/ParallelReference;->contains(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getSecond()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->contains(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 66
    check-cast p1, Lcom/reandroid/dex/base/ParallelIntegerPair;

    .line 67
    iget-object v2, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->first:Lcom/reandroid/dex/base/ParallelReference;

    iget-object v3, p1, Lcom/reandroid/dex/base/ParallelIntegerPair;->first:Lcom/reandroid/dex/base/ParallelReference;

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->second:Lcom/reandroid/dex/base/ParallelReference;

    iget-object p1, p1, Lcom/reandroid/dex/base/ParallelIntegerPair;->second:Lcom/reandroid/dex/base/ParallelReference;

    .line 68
    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public bridge synthetic getFirst()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getFirst()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    return-object p0
.end method

.method public getFirst()Lcom/reandroid/dex/base/ParallelReference;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->first:Lcom/reandroid/dex/base/ParallelReference;

    return-object p0
.end method

.method public bridge synthetic getSecond()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getSecond()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    return-object p0
.end method

.method public getSecond()Lcom/reandroid/dex/base/ParallelReference;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->second:Lcom/reandroid/dex/base/ParallelReference;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->first:Lcom/reandroid/dex/base/ParallelReference;

    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->second:Lcom/reandroid/dex/base/ParallelReference;

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public refresh()V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getFirst()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelReference;->refresh()V

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getSecond()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->refresh()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/base/IntegerPair;)V
    .locals 2

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getFirst()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/ParallelReference;->remove(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getSecond()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/dex/base/IntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->remove(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->first:Lcom/reandroid/dex/base/ParallelReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelIntegerPair;->second:Lcom/reandroid/dex/base/ParallelReference;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
