.class final Lcom/reandroid/dex/sections/SectionType$2;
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
        "Lcom/reandroid/dex/sections/MapList;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 128
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/sections/SectionType;-><init>(Ljava/lang/String;ILcom/reandroid/dex/sections/SectionType$1;)V

    return-void
.end method


# virtual methods
.method public createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            ")",
            "Lcom/reandroid/dex/sections/Section<",
            "Lcom/reandroid/dex/sections/MapList;",
            ">;"
        }
    .end annotation

    .line 140
    new-instance v0, Lcom/reandroid/dex/sections/SpecialSection;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/sections/SpecialSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public bridge synthetic createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 128
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionType$2;->createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/SpecialSection;

    move-result-object p0

    return-object p0
.end method

.method public createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/SpecialSection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ")",
            "Lcom/reandroid/dex/sections/SpecialSection<",
            "Lcom/reandroid/dex/sections/MapList;",
            ">;"
        }
    .end annotation

    .line 144
    new-instance v0, Lcom/reandroid/dex/sections/SpecialSection;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/sections/SpecialSection;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public isSpecialSection()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$2;->newInstance()Lcom/reandroid/dex/sections/MapList;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$2;->newInstance()Lcom/reandroid/dex/sections/MapList;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/sections/MapList;
    .locals 1

    .line 131
    new-instance p0, Lcom/reandroid/dex/sections/MapList;

    new-instance v0, Lcom/reandroid/arsc/item/NumberIntegerReference;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/MapList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-object p0
.end method

.method public sectionAlignment()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method
