.class public Lcom/reandroid/dex/sections/StringDataSection;
.super Lcom/reandroid/dex/sections/DataSection;
.source "StringDataSection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/DataSection<",
        "Lcom/reandroid/dex/data/StringData;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/StringData;",
            ">;)V"
        }
    .end annotation

    .line 27
    new-instance v0, Lcom/reandroid/dex/sections/StringDataArray;

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/SectionType;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/dex/sections/StringDataArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    invoke-direct {p0, p2, v0}, Lcom/reandroid/dex/sections/DataSection;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/DataSectionArray;)V

    return-void
.end method


# virtual methods
.method clearUnused()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method bridge synthetic createPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringDataSection;->createPool()Lcom/reandroid/dex/pool/StringDataPool;

    move-result-object p0

    return-object p0
.end method

.method createPool()Lcom/reandroid/dex/pool/StringDataPool;
    .locals 1

    .line 51
    new-instance v0, Lcom/reandroid/dex/pool/StringDataPool;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/pool/StringDataPool;-><init>(Lcom/reandroid/dex/sections/StringDataSection;)V

    return-object v0
.end method

.method public bridge synthetic getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringDataSection;->getItemArray()Lcom/reandroid/dex/sections/StringDataArray;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getItemArray()Lcom/reandroid/dex/sections/SectionArray;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringDataSection;->getItemArray()Lcom/reandroid/dex/sections/StringDataArray;

    move-result-object p0

    return-object p0
.end method

.method public getItemArray()Lcom/reandroid/dex/sections/StringDataArray;
    .locals 0

    .line 42
    invoke-super {p0}, Lcom/reandroid/dex/sections/DataSection;->getItemArray()Lcom/reandroid/dex/sections/DataSectionArray;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/StringDataArray;

    return-object p0
.end method

.method public bridge synthetic getPool()Lcom/reandroid/dex/pool/DexSectionPool;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/StringDataSection;->getPool()Lcom/reandroid/dex/pool/StringDataPool;

    move-result-object p0

    return-object p0
.end method

.method public getPool()Lcom/reandroid/dex/pool/StringDataPool;
    .locals 0

    .line 47
    invoke-super {p0}, Lcom/reandroid/dex/sections/DataSection;->getPool()Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/pool/StringDataPool;

    return-object p0
.end method

.method keyChanged(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 37
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/sections/DataSection;->keyChanged(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method
