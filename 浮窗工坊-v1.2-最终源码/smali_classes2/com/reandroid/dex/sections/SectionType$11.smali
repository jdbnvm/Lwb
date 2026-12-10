.class final Lcom/reandroid/dex/sections/SectionType$11;
.super Lcom/reandroid/dex/sections/SectionType;
.source "SectionType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/SectionType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/SectionType<",
        "Lcom/reandroid/dex/data/AnnotationSet;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 320
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/sections/SectionType;-><init>(Ljava/lang/String;ILcom/reandroid/dex/sections/SectionType$1;)V

    return-void
.end method


# virtual methods
.method public createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/AnnotationSetSection;
    .locals 1

    .line 332
    new-instance v0, Lcom/reandroid/dex/sections/AnnotationSetSection;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/sections/AnnotationSetSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public bridge synthetic createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 320
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionType$11;->createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/AnnotationSetSection;

    move-result-object p0

    return-object p0
.end method

.method public isDataSection()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 320
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$11;->newInstance()Lcom/reandroid/dex/data/AnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 320
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$11;->newInstance()Lcom/reandroid/dex/data/AnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/data/AnnotationSet;
    .locals 0

    .line 323
    new-instance p0, Lcom/reandroid/dex/data/AnnotationSet;

    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationSet;-><init>()V

    return-object p0
.end method

.method public sectionAlignment()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method
