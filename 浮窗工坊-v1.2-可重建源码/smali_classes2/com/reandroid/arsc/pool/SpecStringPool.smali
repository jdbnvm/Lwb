.class public Lcom/reandroid/arsc/pool/SpecStringPool;
.super Lcom/reandroid/arsc/pool/StringPool;
.source "SpecStringPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/pool/StringPool<",
        "Lcom/reandroid/arsc/item/SpecString;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    .line 28
    new-instance v0, Lcom/reandroid/arsc/pool/SpecStringPool$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/pool/SpecStringPool$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/pool/StringPool;-><init>(ZLcom/reandroid/arsc/item/StringCreator;)V

    return-void
.end method


# virtual methods
.method public getEntries(ILjava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/reandroid/arsc/pool/SpecStringPool$1;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p2

    invoke-direct {v0, p0, p2, p1}, Lcom/reandroid/arsc/pool/SpecStringPool$1;-><init>(Lcom/reandroid/arsc/pool/SpecStringPool;Ljava/util/Iterator;I)V

    return-object v0
.end method

.method public getEntries(Lcom/reandroid/arsc/base/Block;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Block;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 69
    new-instance v0, Lcom/reandroid/arsc/pool/SpecStringPool$3;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p2

    invoke-direct {v0, p0, p2, p1}, Lcom/reandroid/arsc/pool/SpecStringPool$3;-><init>(Lcom/reandroid/arsc/pool/SpecStringPool;Ljava/util/Iterator;Lcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method public getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 61
    new-instance v0, Lcom/reandroid/arsc/pool/SpecStringPool$2;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p2

    invoke-direct {v0, p0, p2, p1}, Lcom/reandroid/arsc/pool/SpecStringPool$2;-><init>(Lcom/reandroid/arsc/pool/SpecStringPool;Ljava/util/Iterator;Ljava/lang/String;)V

    return-object v0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 78
    const-class v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/SpecStringPool;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method linkStrings()V
    .locals 1

    .line 83
    invoke-super {p0}, Lcom/reandroid/arsc/pool/StringPool;->linkStrings()V

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/SpecStringPool;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->linkSpecStringsInternal(Lcom/reandroid/arsc/pool/SpecStringPool;)V

    :cond_0
    return-void
.end method

.method public resolveResourceId(ILjava/lang/String;)I
    .locals 0

    .line 32
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getEntries(ILjava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 33
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 34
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

.method public resolveResourceId(Lcom/reandroid/arsc/base/Block;Ljava/lang/String;)I
    .locals 0

    .line 46
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getEntries(Lcom/reandroid/arsc/base/Block;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 47
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 48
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

.method public resolveResourceId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 39
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/pool/SpecStringPool;->getEntries(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    .line 40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 41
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
