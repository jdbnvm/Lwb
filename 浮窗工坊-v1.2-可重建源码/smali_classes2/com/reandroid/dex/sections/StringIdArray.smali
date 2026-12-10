.class public Lcom/reandroid/dex/sections/StringIdArray;
.super Lcom/reandroid/dex/sections/IdSectionArray;
.source "StringIdArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/IdSectionArray<",
        "Lcom/reandroid/dex/id/StringId;",
        ">;"
    }
.end annotation


# instance fields
.field private mStringDataArray:Lcom/reandroid/dex/sections/StringDataArray;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/IdSectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private getStringDataArray()Lcom/reandroid/dex/sections/StringDataArray;
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/reandroid/dex/sections/StringIdArray;->mStringDataArray:Lcom/reandroid/dex/sections/StringDataArray;

    if-nez v0, :cond_0

    .line 59
    const-class v1, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/StringIdArray;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/SectionList;

    if-eqz v1, :cond_0

    .line 61
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_DATA:Lcom/reandroid/dex/sections/SectionType;

    .line 62
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/StringDataSection;

    .line 63
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/StringDataSection;->getItemArray()Lcom/reandroid/dex/sections/StringDataArray;

    move-result-object v0

    .line 64
    iput-object v0, p0, Lcom/reandroid/dex/sections/StringIdArray;->mStringDataArray:Lcom/reandroid/dex/sections/StringDataArray;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 53
    invoke-direct {p0}, Lcom/reandroid/dex/sections/StringIdArray;->getStringDataArray()Lcom/reandroid/dex/sections/StringDataArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/StringDataArray;->clear()V

    .line 54
    invoke-super {p0}, Lcom/reandroid/dex/sections/IdSectionArray;->clear()V

    return-void
.end method

.method public bridge synthetic createNext()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringIdArray;->createNext()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    return-object p0
.end method

.method public createNext()Lcom/reandroid/dex/id/StringId;
    .locals 1

    .line 44
    invoke-direct {p0}, Lcom/reandroid/dex/sections/StringIdArray;->getStringDataArray()Lcom/reandroid/dex/sections/StringDataArray;

    move-result-object v0

    .line 45
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/StringDataArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/StringData;

    .line 46
    invoke-super {p0}, Lcom/reandroid/dex/sections/IdSectionArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/StringId;->linkStringData(Lcom/reandroid/dex/data/StringData;)V

    return-object p0
.end method

.method public setSize(I)V
    .locals 4

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/sections/StringIdArray;->getStringDataArray()Lcom/reandroid/dex/sections/StringDataArray;

    move-result-object v0

    .line 34
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/StringDataArray;->setSize(I)V

    .line 35
    invoke-super {p0, p1}, Lcom/reandroid/dex/sections/IdSectionArray;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 37
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/StringIdArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/id/StringId;

    .line 38
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/StringDataArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/data/StringData;

    .line 39
    invoke-virtual {v2, v3}, Lcom/reandroid/dex/id/StringId;->linkStringData(Lcom/reandroid/dex/data/StringData;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
