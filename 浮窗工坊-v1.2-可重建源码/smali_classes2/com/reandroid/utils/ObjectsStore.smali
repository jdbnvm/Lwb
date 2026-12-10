.class public Lcom/reandroid/utils/ObjectsStore;
.super Ljava/lang/Object;
.source "ObjectsStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/utils/ObjectsStore$ObjectsList;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-eqz p1, :cond_2

    if-eq p1, p0, :cond_2

    if-nez p0, :cond_0

    return-object p1

    .line 144
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_1

    .line 145
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    goto :goto_0

    .line 147
    :cond_1
    new-instance v0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-direct {v0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>()V

    .line 148
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    move-object p0, v0

    .line 150
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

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

    .line 183
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p0, :cond_1

    .line 187
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_0

    .line 188
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    .line 189
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 194
    :cond_0
    new-instance v0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-direct {v0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>()V

    .line 195
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    .line 196
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->addAll(Ljava/util/Collection;)Z

    move-object p0, v0

    goto :goto_0

    .line 192
    :cond_1
    new-instance p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>([Ljava/lang/Object;)V

    .line 199
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    const/4 p1, 0x0

    .line 204
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->get(I)Ljava/lang/Object;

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

    .line 154
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 157
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 158
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 159
    invoke-static {p0, v0}, Lcom/reandroid/utils/ObjectsStore;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p0, :cond_1

    .line 162
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v1, v2, :cond_1

    .line 163
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    goto :goto_0

    .line 165
    :cond_1
    new-instance v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-direct {v1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>()V

    if-eqz p0, :cond_2

    .line 167
    invoke-virtual {v1, p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    :cond_2
    move-object p0, v1

    .line 170
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    .line 171
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    .line 172
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->addAll(Ljava/util/Iterator;)V

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result p1

    if-nez p1, :cond_3

    const/4 p0, 0x0

    return-object p0

    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    const/4 p1, 0x0

    .line 178
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->get(I)Ljava/lang/Object;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method public static addAll(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-eqz p1, :cond_3

    .line 209
    array-length v0, p1

    if-eqz v0, :cond_3

    if-eqz p0, :cond_1

    .line 213
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_0

    .line 214
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    .line 215
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->addAll([Ljava/lang/Object;)V

    goto :goto_0

    .line 220
    :cond_0
    new-instance v0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-direct {v0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>()V

    .line 221
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    .line 222
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->addAll([Ljava/lang/Object;)V

    move-object p0, v0

    goto :goto_0

    .line 218
    :cond_1
    new-instance p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-direct {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>([Ljava/lang/Object;)V

    .line 225
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    const/4 p1, 0x0

    .line 230
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->get(I)Ljava/lang/Object;

    move-result-object p0

    :cond_3
    return-object p0
.end method

.method public static clear(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-eqz p0, :cond_0

    .line 67
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_0

    .line 68
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->clear()V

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

    .line 104
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    goto :goto_0

    .line 105
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_1

    .line 106
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 108
    :cond_1
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 110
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

    .line 246
    array-length v0, p1

    if-eqz v0, :cond_1

    .line 249
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_0

    .line 250
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    .line 251
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 253
    aput-object p0, p1, v0

    :cond_1
    return-void
.end method

.method public static contains(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 58
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_1

    .line 59
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 61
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

    .line 64
    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsStore;->iteratorIf(Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/util/Iterator;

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

    .line 270
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 273
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 274
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 277
    :cond_0
    new-instance v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-direct {v1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>()V

    .line 278
    invoke-virtual {v1, v0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->add(Ljava/lang/Object;)Z

    .line 279
    invoke-virtual {v1, p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->addAll(Ljava/util/Iterator;)V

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

    .line 260
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    const/4 v0, 0x1

    if-ne v1, v0, :cond_2

    const/4 v0, 0x0

    .line 265
    aget-object p0, p0, v0

    return-object p0

    .line 267
    :cond_2
    new-instance v0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public static get(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassCastException;
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 237
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_0

    .line 238
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->get(I)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    :cond_1
    const/4 p0, 0x0

    .line 243
    :cond_2
    :goto_0
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static isEmpty(Ljava/lang/Object;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 40
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_1

    .line 41
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->isEmpty()Z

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

    .line 80
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_1

    .line 82
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 84
    :cond_1
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 86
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

    .line 91
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_1

    .line 93
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 94
    :cond_1
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 95
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 97
    :cond_2
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    .line 99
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

    .line 113
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsStore;->iterator(Ljava/lang/Object;)Ljava/util/Iterator;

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

    .line 119
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-eq v1, v2, :cond_1

    .line 120
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object v0

    :cond_0
    return-object p0

    .line 125
    :cond_1
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    .line 126
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->remove(Ljava/lang/Object;)Z

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result p1

    if-nez p1, :cond_2

    return-object v0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    const/4 p1, 0x0

    .line 132
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->get(I)Ljava/lang/Object;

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

    .line 49
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_1

    .line 50
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-virtual {p0}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->size()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static sort(Ljava/lang/Object;Ljava/util/Comparator;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/Comparator<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassCastException;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    if-ne v0, v1, :cond_0

    .line 74
    check-cast p0, Lcom/reandroid/utils/ObjectsStore$ObjectsList;

    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Comparator;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/ObjectsStore$ObjectsList;->sort(Ljava/util/Comparator;)V

    :cond_0
    return-void
.end method
