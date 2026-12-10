.class public Lcom/reandroid/dex/sections/StringIdSection;
.super Lcom/reandroid/dex/sections/IdSection;
.source "StringIdSection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/IdSection<",
        "Lcom/reandroid/dex/id/StringId;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;)V"
        }
    .end annotation

    .line 30
    new-instance v0, Lcom/reandroid/dex/sections/StringIdArray;

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/dex/sections/StringIdArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    invoke-direct {p0, p2, v0}, Lcom/reandroid/dex/sections/IdSection;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/IdSectionArray;)V

    return-void
.end method

.method private updateTypeId(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringIdSection;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 62
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    if-eqz p0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic getItemArray()Lcom/reandroid/dex/sections/SectionArray;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringIdSection;->getItemArray()Lcom/reandroid/dex/sections/StringIdArray;

    move-result-object p0

    return-object p0
.end method

.method public getItemArray()Lcom/reandroid/dex/sections/StringIdArray;
    .locals 0

    .line 35
    invoke-super {p0}, Lcom/reandroid/dex/sections/IdSection;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/StringIdArray;

    return-object p0
.end method

.method keyChanged(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/key/Key;)Z
    .locals 2

    .line 45
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/sections/IdSection;->keyChanged(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/key/Key;)Z

    move-result p1

    .line 46
    instance-of v0, p2, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_1

    .line 47
    check-cast p2, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p2}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p2

    .line 48
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-eq v0, v1, :cond_0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_1

    .line 51
    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {v0, p2}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/StringIdSection;->updateTypeId(Lcom/reandroid/dex/key/TypeKey;)V

    :cond_1
    return p1
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 40
    invoke-static {p0}, Lcom/reandroid/dex/sections/Marker;->parse(Lcom/reandroid/dex/sections/Section;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->walk(Ljava/util/Iterator;)V

    .line 41
    invoke-super {p0}, Lcom/reandroid/dex/sections/IdSection;->onPreRefresh()V

    return-void
.end method
