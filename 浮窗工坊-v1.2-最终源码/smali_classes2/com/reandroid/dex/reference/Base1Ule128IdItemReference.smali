.class public Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;
.super Lcom/reandroid/dex/base/Ule128Item;
.source "Base1Ule128IdItemReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/IdReference;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/dex/base/Ule128Item;",
        "Lcom/reandroid/dex/reference/IdReference<",
        "TT;>;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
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
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;)V"
        }
    .end annotation

    .line 42
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEBUG:I

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    return-void
.end method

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
    invoke-direct {p0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 39
    iput p2, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->usageType:I

    return-void
.end method

.method private updateItemUsage()V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    if-eqz v0, :cond_0

    .line 125
    iget p0, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->usageType:I

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 133
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/IdItem;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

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

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 70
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

    .line 86
    iget-object p0, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->pullItem()V

    return-void
.end method

.method public pullItem()V
    .locals 2

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->get()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/id/IdItem;

    .line 97
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->checkNonNullItem(Lcom/reandroid/dex/id/IdItem;I)V

    move-object v0, v1

    .line 99
    :goto_0
    iput-object v0, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 100
    invoke-direct {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->updateItemUsage()V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    :cond_0
    if-eqz v0, :cond_1

    .line 110
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 112
    :goto_0
    iput-object v0, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 113
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->set(I)V

    .line 114
    invoke-direct {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->updateItemUsage()V

    return-void
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 52
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    :cond_0
    if-eqz p1, :cond_1

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 60
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 61
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->set(I)V

    if-eqz p1, :cond_2

    .line 63
    sget p0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEBUG:I

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    :cond_2
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/Section;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 82
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 142
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->get()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
