.class public Lcom/reandroid/dex/reference/IdItemIndirectReference;
.super Lcom/reandroid/arsc/item/IndirectItem;
.source "IdItemIndirectReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/IdReference;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/arsc/item/IndirectItem<",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">;",
        "Lcom/reandroid/dex/reference/IdReference<",
        "TT;>;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/reference/IdReference<",
        "TT;>;>;"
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
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/common/SectionItem;",
            "I)V"
        }
    .end annotation

    .line 43
    sget v0, Lcom/reandroid/dex/id/IdItem;->USAGE_NONE:I

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/common/SectionItem;",
            "II)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p2, p3}, Lcom/reandroid/arsc/item/IndirectItem;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 39
    iput p4, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->usageType:I

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getBytesInternal()[B

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getOffset()I

    move-result p0

    const/4 p2, -0x1

    invoke-static {p1, p0, p2}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method private buildMessage()Ljava/lang/String;
    .locals 7

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Parent = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 120
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 121
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 122
    invoke-virtual {v2}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    .line 123
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    const/4 v6, 0x1

    .line 125
    :try_start_0
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 126
    invoke-virtual {v5, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, p0, :cond_0

    .line 128
    const-string v6, ", Field = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 133
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v5}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 136
    :cond_1
    :goto_1
    const-string v0, ", section = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private updateItemUsage()V
    .locals 2

    .line 148
    iget v0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->usageType:I

    .line 149
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-eq v0, v1, :cond_0

    .line 152
    iget-object p0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    if-eqz p0, :cond_0

    .line 154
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

    .line 113
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->buildMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public compareTo(Lcom/reandroid/dex/reference/IdReference;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/reference/IdReference<",
            "TT;>;)I"
        }
    .end annotation

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/dex/reference/IdReference;->getItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/reference/IdReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->compareTo(Lcom/reandroid/dex/reference/IdReference;)I

    move-result p0

    return p0
.end method

.method public get()I
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/base/Block;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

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

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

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

    .line 145
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result p0

    return p0

    .line 143
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can\'t set null for reference of: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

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

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 50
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

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method protected pullItem(I)Lcom/reandroid/dex/id/IdItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/common/SectionItem;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method

.method public pullItem()V
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 71
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->updateItemUsage()V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/IdItem;

    .line 100
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->checkNonNullItem(Lcom/reandroid/dex/id/IdItem;)V

    if-eqz v0, :cond_1

    .line 102
    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->getIdx()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->set(I)V

    .line 104
    :cond_1
    iput-object v0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 105
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->updateItemUsage()V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 167
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 169
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public set(I)V
    .locals 1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getOffset()I

    move-result p0

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/base/Block;->putInteger([BII)V

    return-void
.end method

.method public bridge synthetic setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    if-ne p1, v0, :cond_0

    return-void

    .line 63
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItemIndex(Lcom/reandroid/dex/id/IdItem;)I

    move-result v0

    .line 64
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->set(I)V

    .line 65
    iput-object p1, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    .line 66
    invoke-direct {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->updateItemUsage()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/dex/common/SectionItem;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 179
    iget-object v0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    const-string v1, ": "

    if-eqz v0, :cond_0

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->get()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 182
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->get()I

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

    .line 158
    iput-object v0, p0, Lcom/reandroid/dex/reference/IdItemIndirectReference;->item:Lcom/reandroid/dex/id/IdItem;

    const/4 v0, 0x0

    .line 159
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->set(I)V

    return-void
.end method
