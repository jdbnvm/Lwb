.class public Lcom/reandroid/dex/base/ParallelReference;
.super Ljava/lang/Object;
.source "ParallelReference.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# instance fields
.field private final reference1:Lcom/reandroid/arsc/item/IntegerReference;

.field private reference2:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    .line 35
    iput-object p2, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method

.method private addRoot(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 94
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->contains(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 97
    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->putOnNull(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 100
    new-instance v0, Lcom/reandroid/dex/base/ParallelReference;

    iget-object v1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {v0, v1, p1}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    :cond_0
    return-void
.end method

.method public static combine(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/item/IntegerReference;
    .locals 2

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    if-eqz p1, :cond_3

    .line 195
    instance-of v0, p0, Lcom/reandroid/dex/base/ParallelReference;

    if-eqz v0, :cond_1

    .line 196
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/base/ParallelReference;

    .line 197
    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelReference;->getReference2()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    if-nez v1, :cond_1

    .line 198
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/ParallelReference;->setReference2(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-object v0

    .line 202
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/base/ParallelReference;

    if-eqz v0, :cond_2

    .line 203
    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/base/ParallelReference;

    .line 204
    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelReference;->getReference2()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    if-nez v1, :cond_2

    .line 205
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/base/ParallelReference;->setReference2(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-object v0

    .line 209
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    return-object p0

    .line 212
    :cond_4
    new-instance v0, Lcom/reandroid/dex/base/ParallelReference;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-object v0
.end method

.method private static getRootReferences(Lcom/reandroid/arsc/item/IntegerReference;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 217
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 219
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/base/ParallelReference;

    if-eqz v0, :cond_1

    .line 220
    check-cast p0, Lcom/reandroid/dex/base/ParallelReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->getRootReferences()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 222
    :cond_1
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private putOnNull(Lcom/reandroid/arsc/item/IntegerReference;)Z
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    .line 104
    instance-of v1, v0, Lcom/reandroid/dex/base/ParallelReference;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 105
    check-cast v0, Lcom/reandroid/dex/base/ParallelReference;

    .line 106
    invoke-direct {v0, p1}, Lcom/reandroid/dex/base/ParallelReference;->putOnNull(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    if-nez v0, :cond_1

    .line 112
    iput-object p1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    return v2

    .line 115
    :cond_1
    instance-of p0, v0, Lcom/reandroid/dex/base/ParallelReference;

    if-eqz p0, :cond_2

    .line 116
    check-cast v0, Lcom/reandroid/dex/base/ParallelReference;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/base/ParallelReference;->putOnNull(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private removeRoot(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 3

    .line 72
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 73
    iput-object v1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    return-void

    .line 74
    :cond_0
    instance-of v2, v0, Lcom/reandroid/dex/base/ParallelReference;

    if-eqz v2, :cond_3

    .line 75
    check-cast v0, Lcom/reandroid/dex/base/ParallelReference;

    .line 76
    iget-object v2, v0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    if-ne v2, p1, :cond_2

    .line 77
    iget-object v2, v0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    if-nez v2, :cond_1

    .line 78
    iput-object v1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    goto :goto_0

    .line 80
    :cond_1
    new-instance v0, Lcom/reandroid/dex/base/ParallelReference;

    invoke-direct {v0, v2}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 81
    iput-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    .line 84
    :cond_2
    :goto_0
    invoke-direct {v0, p1}, Lcom/reandroid/dex/base/ParallelReference;->removeRoot(Lcom/reandroid/arsc/item/IntegerReference;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 88
    invoke-static {p1}, Lcom/reandroid/dex/base/ParallelReference;->getRootReferences(Lcom/reandroid/arsc/item/IntegerReference;)Ljava/util/Iterator;

    move-result-object p1

    .line 89
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/ParallelReference;->addRoot(Lcom/reandroid/arsc/item/IntegerReference;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public contains(Lcom/reandroid/arsc/item/IntegerReference;)Z
    .locals 2

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 49
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/base/ParallelReference;

    if-nez v1, :cond_1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->getRootReferences()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil;->contains(Ljava/util/Iterator;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 52
    :cond_1
    check-cast p1, Lcom/reandroid/dex/base/ParallelReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/base/ParallelReference;->getRootReferences()Ljava/util/Iterator;

    move-result-object p1

    .line 53
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 54
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/base/ParallelReference;->contains(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_3
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 163
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 166
    check-cast p1, Lcom/reandroid/dex/base/ParallelReference;

    .line 167
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->contains(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/base/ParallelReference;->contains(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public get()I
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public get2()I
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    if-eqz v0, :cond_0

    .line 153
    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    .line 155
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getReference2()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getRootReferences()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    .line 62
    invoke-static {v0}, Lcom/reandroid/dex/base/ParallelReference;->getRootReferences(Lcom/reandroid/arsc/item/IntegerReference;)Ljava/util/Iterator;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    .line 63
    invoke-static {p0}, Lcom/reandroid/dex/base/ParallelReference;->getRootReferences(Lcom/reandroid/arsc/item/IntegerReference;)Ljava/util/Iterator;

    move-result-object p0

    .line 61
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 172
    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public refresh()V
    .locals 1

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/base/ParallelReference;->set(I)V

    return-void
.end method

.method public remove(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 66
    invoke-static {p1}, Lcom/reandroid/dex/base/ParallelReference;->getRootReferences(Lcom/reandroid/arsc/item/IntegerReference;)Ljava/util/Iterator;

    move-result-object p1

    .line 67
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/ParallelReference;->removeRoot(Lcom/reandroid/arsc/item/IntegerReference;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public set(I)V
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 138
    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    if-eqz p0, :cond_0

    .line 139
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method

.method public setReference2(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 124
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->contains(Lcom/reandroid/arsc/item/IntegerReference;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 127
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    .line 128
    instance-of v1, v0, Lcom/reandroid/dex/base/ParallelReference;

    if-eqz v1, :cond_0

    .line 129
    check-cast v0, Lcom/reandroid/dex/base/ParallelReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/ParallelReference;->setReference2(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void

    :cond_0
    if-eq p1, p0, :cond_1

    .line 131
    iput-object p1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 177
    iget-object v0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 178
    iget-object v1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    if-nez v1, :cond_0

    .line 179
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 181
    :cond_0
    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 183
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 185
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "r1="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/base/ParallelReference;->reference1:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", r2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/base/ParallelReference;->reference2:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
