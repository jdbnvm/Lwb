.class public Lcom/reandroid/utils/HashSetStore;
.super Ljava/lang/Object;
.source "HashSetStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/utils/HashSetStore$ObjectsSet;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-eqz p1, :cond_2

    if-eq p1, p0, :cond_2

    if-nez p0, :cond_0

    return-object p1

    .line 142
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_1

    .line 143
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    goto :goto_0

    .line 145
    :cond_1
    new-instance v0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {v0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>()V

    .line 146
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    move-object p0, v0

    .line 148
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    :cond_2
    return-object p0
.end method

.method public static addAll(Ljava/lang/Object;Ljava/util/Collection;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Collection<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 181
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p0, :cond_1

    .line 185
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_0

    .line 186
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    .line 187
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 192
    :cond_0
    new-instance v0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {v0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>()V

    .line 193
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    .line 194
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->addAll(Ljava/util/Collection;)Z

    move-object p0, v0

    goto :goto_0

    .line 190
    :cond_1
    new-instance p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>(Ljava/util/Collection;)V

    .line 197
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->getFirst()Ljava/lang/Object;

    move-result-object p0

    :cond_3
    return-object p0
.end method

.method public static addAll(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Iterator<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 152
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 155
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 156
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 157
    invoke-static {p0, v0}, Lcom/reandroid/utils/HashSetStore;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p0, :cond_1

    .line 160
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v1, v2, :cond_1

    .line 161
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    goto :goto_0

    .line 163
    :cond_1
    new-instance v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {v1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>()V

    if-eqz p0, :cond_2

    .line 165
    invoke-virtual {v1, p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    :cond_2
    move-object p0, v1

    .line 168
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    .line 169
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    .line 170
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->addAll(Ljava/util/Iterator;)V

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->size()I

    move-result p1

    if-nez p1, :cond_3

    const/4 p0, 0x0

    return-object p0

    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method public static addAll(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-eqz p1, :cond_3

    .line 207
    array-length v0, p1

    if-eqz v0, :cond_3

    if-eqz p0, :cond_1

    .line 211
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_0

    .line 212
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    .line 213
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->addAll([Ljava/lang/Object;)V

    goto :goto_0

    .line 218
    :cond_0
    new-instance v0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {v0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>()V

    .line 219
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    .line 220
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->addAll([Ljava/lang/Object;)V

    move-object p0, v0

    goto :goto_0

    .line 216
    :cond_1
    new-instance p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>([Ljava/lang/Object;)V

    .line 223
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->getFirst()Ljava/lang/Object;

    move-result-object p0

    :cond_3
    return-object p0
.end method

.method public static clear(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-eqz p0, :cond_0

    .line 70
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_0

    .line 71
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->clear()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static clonedIterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassCastException;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 102
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    goto :goto_0

    .line 103
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_1

    .line 104
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 106
    :cond_1
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 108
    :goto_0
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public static collect(Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 2

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 233
    array-length v0, p1

    if-eqz v0, :cond_1

    .line 236
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_0

    .line 237
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    .line 238
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->toArrayFill([Ljava/lang/Object;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 240
    aput-object p0, p1, v0

    :cond_1
    return-void
.end method

.method public static contains(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 61
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_1

    .line 62
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 64
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static containsIf(Ljava/lang/Object;Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/util/function/Predicate<",
            "TT;>;)Z"
        }
    .end annotation

    .line 67
    invoke-static {p0, p1}, Lcom/reandroid/utils/HashSetStore;->iteratorIf(Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public static create(Ljava/util/Iterator;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 257
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 260
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 261
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 264
    :cond_0
    new-instance v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {v1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>()V

    .line 265
    invoke-virtual {v1, v0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->add(Ljava/lang/Object;)Z

    .line 266
    invoke-virtual {v1, p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->addAll(Ljava/util/Iterator;)V

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 247
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    const/4 v0, 0x1

    if-ne v1, v0, :cond_2

    const/4 v0, 0x0

    .line 252
    aget-object p0, p0, v0

    return-object p0

    .line 254
    :cond_2
    new-instance v0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public static isEmpty(Ljava/lang/Object;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 43
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_1

    .line 44
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->isEmpty()Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassCastException;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 78
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_1

    .line 80
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 82
    :cond_1
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 84
    :goto_0
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public static iterator(Ljava/lang/Object;Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassCastException;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 89
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    goto :goto_0

    .line 90
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_1

    .line 91
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 92
    :cond_1
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 93
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 95
    :cond_2
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    .line 97
    :goto_0
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public static iteratorIf(Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/util/function/Predicate<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassCastException;
        }
    .end annotation

    .line 111
    invoke-static {p0}, Lcom/reandroid/utils/HashSetStore;->iterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static remove(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-eqz p0, :cond_4

    if-eq p1, p0, :cond_4

    .line 117
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-eq v1, v2, :cond_1

    .line 118
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object v0

    :cond_0
    return-object p0

    .line 123
    :cond_1
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    .line 124
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->remove(Ljava/lang/Object;)Z

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->size()I

    move-result p1

    if-nez p1, :cond_2

    return-object v0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    :cond_3
    return-object p0

    :cond_4
    return-object v0
.end method

.method public static size(Ljava/lang/Object;)I
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 52
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    if-ne v0, v1, :cond_1

    .line 53
    check-cast p0, Lcom/reandroid/utils/HashSetStore$ObjectsSet;

    invoke-virtual {p0}, Lcom/reandroid/utils/HashSetStore$ObjectsSet;->size()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
