.class public Lcom/reandroid/dex/reference/ShortIdReference;
.super Lcom/reandroid/arsc/item/ShortItem;
.source "ShortIdReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/IdReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/arsc/item/ShortItem;",
        "Lcom/reandroid/dex/reference/IdReference<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private item:Lcom/reandroid/dex/id/IdItem;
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

    .line 39
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/reandroid/dex/reference/ShortIdReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 41
    iput p2, p0, Lcom/reandroid/dex/reference/ShortIdReference;->usageType:I

    const/4 p1, -0x1

    .line 42
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/ShortItem;->set(I)V

    return-void
.end method

.method private buildMessage()Ljava/lang/String;
    .locals 2

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Parent = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", section = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSectionTool()Lcom/reandroid/dex/common/SectionTool;
    .locals 1

    .line 163
    const-class v0, Lcom/reandroid/dex/common/SectionTool;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/ShortIdReference;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/SectionTool;

    return-object p0
.end method

.method private updateItemUsage()V
    .locals 2

    .line 129
    iget v0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->usageType:I

    .line 130
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-eq v0, v1, :cond_0

    .line 133
    iget-object p0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    if-eqz p0, :cond_0

    .line 135
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public checkNonNullItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    return-void

    .line 115
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->buildMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Lcom/reandroid/dex/id/IdItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 64
    iget-object p0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method

.method protected getItemIndex(Lcom/reandroid/dex/id/IdItem;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 126
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result p0

    return p0

    .line 124
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can\'t set null for reference of: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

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

    .line 87
    iget-object p0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/ShortItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->pullItem()V

    return-void
.end method

.method public pullItem()V
    .locals 3

    .line 78
    invoke-direct {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->get()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/reandroid/dex/common/SectionTool;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    iput-object v0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 79
    invoke-direct {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->updateItemUsage()V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    .line 102
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/ShortIdReference;->checkNonNullItem(Lcom/reandroid/dex/id/IdItem;)V

    if-eqz v0, :cond_1

    .line 104
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/ShortIdReference;->set(I)V

    .line 106
    :cond_1
    iput-object v0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 107
    invoke-direct {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->updateItemUsage()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 148
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 150
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/ShortIdReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public set(I)V
    .locals 2

    const/high16 v0, -0x10000

    and-int/2addr v0, p1

    if-nez v0, :cond_0

    .line 51
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/ShortItem;->set(I)V

    return-void

    .line 48
    :cond_0
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Short value out of range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x4

    .line 49
    invoke-static {p1, v1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " > 0xffff"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 31
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/ShortIdReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    if-ne p1, v0, :cond_0

    return-void

    .line 71
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/ShortIdReference;->getItemIndex(Lcom/reandroid/dex/id/IdItem;)I

    move-result v0

    .line 72
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/ShortIdReference;->set(I)V

    .line 73
    iput-object p1, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 74
    invoke-direct {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->updateItemUsage()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 83
    invoke-direct {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/reandroid/dex/common/SectionTool;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/ShortIdReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    const-string v1, ": "

    if-eqz v0, :cond_0

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->get()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 159
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->get()I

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

    .line 139
    iput-object v0, p0, Lcom/reandroid/dex/reference/ShortIdReference;->item:Lcom/reandroid/dex/id/IdItem;

    const/4 v0, 0x0

    .line 140
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/ShortIdReference;->set(I)V

    return-void
.end method
