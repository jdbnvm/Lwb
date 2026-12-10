.class public Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;
.super Lcom/reandroid/dex/data/AnnotationSet;
.source "AnnotationSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/AnnotationSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmptyAnnotationSet"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 286
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationSet;-><init>()V

    .line 287
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;->addUsageType(I)V

    return-void
.end method


# virtual methods
.method public clearUsageType()V
    .locals 2

    .line 306
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 307
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 308
    invoke-super {p0}, Lcom/reandroid/dex/data/AnnotationSet;->clearUsageType()V

    :cond_0
    return-void
.end method

.method public bridge synthetic getItemKey(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 283
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/AnnotationSet;->getItemKey(I)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0

    .line 283
    invoke-super {p0}, Lcom/reandroid/dex/data/AnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 283
    invoke-super {p0}, Lcom/reandroid/dex/data/AnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public isBlank()Z
    .locals 0

    .line 292
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;->isRemoved()Z

    move-result p0

    return p0
.end method

.method protected onRefreshed()V
    .locals 2

    .line 297
    invoke-super {p0}, Lcom/reandroid/dex/data/AnnotationSet;->onRefreshed()V

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 299
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 300
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationSet$EmptyAnnotationSet;->addUsageType(I)V

    :cond_0
    return-void
.end method
