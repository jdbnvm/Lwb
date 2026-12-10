.class public Lcom/reandroid/apkeditor/refactor/EntryRefactor;
.super Ljava/lang/Object;
.source "EntryRefactor.java"


# instance fields
.field private final mTypeIdentifier:Lcom/reandroid/identifiers/TypeIdentifier;


# direct methods
.method public constructor <init>(Lcom/reandroid/identifiers/TypeIdentifier;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/EntryRefactor;->mTypeIdentifier:Lcom/reandroid/identifiers/TypeIdentifier;

    return-void
.end method

.method private refactor(Lcom/reandroid/identifiers/ResourceIdentifier;)Z
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/EntryRefactor;->refactorByValue(Lcom/reandroid/identifiers/ResourceIdentifier;)Z

    move-result p0

    return p0
.end method

.method private refactorByValue(Lcom/reandroid/identifiers/ResourceIdentifier;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public refactorAll()I
    .locals 4

    .line 28
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/EntryRefactor;->mTypeIdentifier:Lcom/reandroid/identifiers/TypeIdentifier;

    invoke-virtual {v0}, Lcom/reandroid/identifiers/TypeIdentifier;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/identifiers/ResourceIdentifier;

    .line 29
    invoke-virtual {v2}, Lcom/reandroid/identifiers/ResourceIdentifier;->isGeneratedName()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 32
    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/refactor/EntryRefactor;->refactor(Lcom/reandroid/identifiers/ResourceIdentifier;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method
