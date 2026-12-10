.class public Lcom/reandroid/dex/sections/StringDataArray;
.super Lcom/reandroid/dex/sections/DataSectionArray;
.source "StringDataArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/DataSectionArray<",
        "Lcom/reandroid/dex/data/StringData;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/StringData;",
            ">;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/DataSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private getStringIdArray()Lcom/reandroid/dex/sections/StringIdArray;
    .locals 1

    .line 70
    const-class v0, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/StringDataArray;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/SectionList;

    if-eqz p0, :cond_0

    .line 72
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/StringIdSection;

    if-eqz p0, :cond_0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringIdSection;->getItemArray()Lcom/reandroid/dex/sections/StringIdArray;

    move-result-object p0

    return-object p0

    .line 77
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/StringIdArray;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic moveTo(Lcom/reandroid/arsc/base/Block;I)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/data/StringData;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/StringDataArray;->moveTo(Lcom/reandroid/dex/data/StringData;I)V

    return-void
.end method

.method public moveTo(Lcom/reandroid/dex/data/StringData;I)V
    .locals 0

    .line 50
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/sections/DataSectionArray;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    .line 51
    invoke-direct {p0}, Lcom/reandroid/dex/sections/StringDataArray;->getStringIdArray()Lcom/reandroid/dex/sections/StringIdArray;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/StringIdArray;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public readChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/data/StringData;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 36
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/sections/StringDataArray;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/data/StringData;",
            ">;",
            "Lcom/reandroid/utils/collection/Swappable;",
            ")Z"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Lcom/reandroid/dex/sections/StringDataArray;->getStringIdArray()Lcom/reandroid/dex/sections/StringIdArray;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 43
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/sections/DataSectionArray;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic swap(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)Z
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/data/StringData;

    check-cast p2, Lcom/reandroid/dex/data/StringData;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/StringDataArray;->swap(Lcom/reandroid/dex/data/StringData;Lcom/reandroid/dex/data/StringData;)Z

    move-result p0

    return p0
.end method

.method public swap(Lcom/reandroid/dex/data/StringData;Lcom/reandroid/dex/data/StringData;)Z
    .locals 1

    .line 56
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/sections/DataSectionArray;->swap(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)Z

    move-result v0

    .line 57
    invoke-direct {p0}, Lcom/reandroid/dex/sections/StringDataArray;->getStringIdArray()Lcom/reandroid/dex/sections/StringIdArray;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/dex/data/StringData;->getOffsetReference()Lcom/reandroid/dex/id/StringId;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/StringIdArray;->swap(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)Z

    return v0
.end method
