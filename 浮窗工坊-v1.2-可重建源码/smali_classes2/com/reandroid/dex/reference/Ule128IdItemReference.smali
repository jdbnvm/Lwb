.class public Lcom/reandroid/dex/reference/Ule128IdItemReference;
.super Lcom/reandroid/dex/base/Ule128Item;
.source "Ule128IdItemReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/IdReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/dex/base/Ule128Item;",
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

    .line 35
    invoke-direct {p0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 37
    iput p2, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->usageType:I

    return-void
.end method

.method private updateItemUsage()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    if-eqz v0, :cond_0

    .line 92
    iget p0, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->usageType:I

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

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

    .line 42
    iget-object p0, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 58
    invoke-interface {p0}, Lcom/reandroid/dex/key/KeyItem;->getKey()Lcom/reandroid/dex/key/Key;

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

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->pullItem()V

    return-void
.end method

.method public pullItem()V
    .locals 2

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->get()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    iput-object v0, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 74
    invoke-direct {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->updateItemUsage()V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    .line 82
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->checkNonNullItem(Lcom/reandroid/dex/id/IdItem;)V

    if-eqz v0, :cond_1

    .line 84
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->set(I)V

    .line 86
    :cond_1
    iput-object v0, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 87
    invoke-direct {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->updateItemUsage()V

    return-void
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result v0

    .line 49
    iget v1, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->usageType:I

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 51
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 52
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->set(I)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getPool(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/pool/DexSectionPool;

    move-result-object v0

    .line 65
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/reandroid/dex/reference/Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 107
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
