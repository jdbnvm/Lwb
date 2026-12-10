.class public Lcom/reandroid/arsc/item/SpecString;
.super Lcom/reandroid/arsc/item/StringItem;
.source "SpecString.java"


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/StringItem;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public compareStringValue(Lcom/reandroid/arsc/item/StringItem;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 80
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecString;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public getEntries(I)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 42
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    new-instance v1, Lcom/reandroid/arsc/item/SpecString$1;

    invoke-direct {v1, p0, p1}, Lcom/reandroid/arsc/item/SpecString$1;-><init>(Lcom/reandroid/arsc/item/SpecString;I)V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/SpecString;->getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(Lcom/reandroid/arsc/base/Block;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Block;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 59
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    new-instance v1, Lcom/reandroid/arsc/item/SpecString$3;

    invoke-direct {v1, p0, p1}, Lcom/reandroid/arsc/item/SpecString$3;-><init>(Lcom/reandroid/arsc/item/SpecString;Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/SpecString;->getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 50
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    new-instance v1, Lcom/reandroid/arsc/item/SpecString$2;

    invoke-direct {v1, p0, p1}, Lcom/reandroid/arsc/item/SpecString$2;-><init>(Lcom/reandroid/arsc/item/SpecString;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/SpecString;->getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 39
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/item/SpecString;->getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateStyle()Lcom/reandroid/arsc/item/StyleItem;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public resolveResourceId(Ljava/lang/String;)I
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecString;->getEntries(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 32
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 33
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
