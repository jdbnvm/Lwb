.class public Lcom/reandroid/dex/sections/AnnotationSetSection;
.super Lcom/reandroid/dex/sections/DataSection;
.source "AnnotationSetSection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/DataSection<",
        "Lcom/reandroid/dex/data/AnnotationSet;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/DataSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method

.method private ensureNotEmpty()V
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/AnnotationSetSection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 67
    :cond_0
    new-instance v0, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/AnnotationSetSection;->add(Lcom/reandroid/dex/common/SectionItem;)V

    return-void
.end method

.method private getEmptySet()Lcom/reandroid/dex/data/AnnotationSet;
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/AnnotationSetSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DataSectionArray;->getFirst()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/AnnotationSet;

    if-eqz v1, :cond_0

    .line 42
    invoke-virtual {v1}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 45
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/AnnotationSetSection;->getLoadedPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 47
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/pool/DexSectionPool;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationSet;

    return-object p0

    .line 49
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DataSectionArray;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_3

    .line 51
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/DataSectionArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/data/AnnotationSet;

    .line 52
    invoke-virtual {v2}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method protected onRefreshed()V
    .locals 0

    .line 60
    invoke-super {p0}, Lcom/reandroid/dex/sections/DataSection;->onRefreshed()V

    .line 61
    invoke-direct {p0}, Lcom/reandroid/dex/sections/AnnotationSetSection;->ensureNotEmpty()V

    return-void
.end method

.method public sort()Z
    .locals 3

    .line 31
    invoke-direct {p0}, Lcom/reandroid/dex/sections/AnnotationSetSection;->getEmptySet()Lcom/reandroid/dex/data/AnnotationSet;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 32
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationSet;->getIndex()I

    move-result v2

    if-eqz v2, :cond_0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/AnnotationSetSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/sections/DataSectionArray;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method
