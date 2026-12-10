.class public Lcom/reandroid/dex/reference/IntegerDataReference;
.super Lcom/reandroid/arsc/item/IntegerItem;
.source "IntegerDataReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/DataReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Lcom/reandroid/arsc/item/IntegerItem;",
        "Lcom/reandroid/dex/reference/DataReference<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private item:Lcom/reandroid/dex/data/DataItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final usageType:I


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 39
    iput p2, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->usageType:I

    return-void
.end method

.method private copyToIfPresent(Lcom/reandroid/dex/data/DataItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 155
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DataItem;->copyFrom(Lcom/reandroid/dex/data/DataItem;)V

    :cond_0
    return-void
.end method

.method private createNewCopy()Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/common/SectionTool;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 148
    invoke-direct {p0, v0}, Lcom/reandroid/dex/reference/IntegerDataReference;->copyToIfPresent(Lcom/reandroid/dex/data/DataItem;)V

    .line 149
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IntegerDataReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-object v0
.end method

.method private updateItemUsage()V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz v0, :cond_0

    .line 112
    iget v1, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->usageType:I

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/DataItem;->addUsageType(I)V

    .line 113
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/DataItem;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getUniqueItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 132
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/DataItem;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz v0, :cond_0

    .line 46
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/DataItem;

    if-eq v1, v0, :cond_0

    .line 48
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/IntegerDataReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    .line 49
    iget-object p0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreate()Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 165
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/common/SectionTool;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    .line 166
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IntegerDataReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-object v0
.end method

.method getSectionTool()Lcom/reandroid/dex/common/SectionTool;
    .locals 1

    .line 92
    const-class v0, Lcom/reandroid/dex/common/SectionTool;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/SectionTool;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getUniqueItem()Lcom/reandroid/dex/data/DataItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/DataItem;->isSharedItem(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 140
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->createNewCopy()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->pullItem()V

    return-void
.end method

.method public pullItem()V
    .locals 3

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->get()I

    move-result v2

    .line 87
    invoke-interface {v0, v1, v2}, Lcom/reandroid/dex/common/SectionTool;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/DataItem;

    iput-object v0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 89
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->updateItemUsage()V

    return-void
.end method

.method public refresh()V
    .locals 3

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DataItem;->getIdx()I

    move-result v1

    if-nez v1, :cond_1

    .line 102
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid reference: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    const/4 v1, 0x0

    .line 105
    :cond_1
    iput-object v0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 106
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/IntegerDataReference;->set(I)V

    .line 107
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->updateItemUsage()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 122
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 124
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IntegerDataReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IntegerDataReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/data/DataItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 59
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DataItem;->getOffset()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 61
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    .line 62
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IntegerDataReference;->set(I)V

    .line 63
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->updateItemUsage()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/reandroid/dex/common/SectionTool;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IntegerDataReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    if-eqz v0, :cond_0

    .line 186
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->get()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unlink()V
    .locals 1

    const/4 v0, 0x0

    .line 172
    iput-object v0, p0, Lcom/reandroid/dex/reference/IntegerDataReference;->item:Lcom/reandroid/dex/data/DataItem;

    const/4 v0, 0x0

    .line 173
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IntegerDataReference;->set(I)V

    return-void
.end method
