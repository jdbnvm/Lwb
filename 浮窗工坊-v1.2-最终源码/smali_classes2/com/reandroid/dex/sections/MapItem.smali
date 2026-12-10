.class public Lcom/reandroid/dex/sections/MapItem;
.super Lcom/reandroid/dex/base/DexBlockItem;
.source "MapItem.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/base/DexBlockItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/sections/MapItem;",
        ">;"
    }
.end annotation


# static fields
.field public static final SIZE:I = 0xc


# instance fields
.field private final countAndOffset:Lcom/reandroid/dex/base/ParallelIntegerPair;

.field private final type:Lcom/reandroid/arsc/item/IndirectInteger;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/16 v0, 0xc

    .line 34
    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/DexBlockItem;-><init>(I)V

    .line 35
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/sections/MapItem;->type:Lcom/reandroid/arsc/item/IndirectInteger;

    .line 36
    new-instance v0, Lcom/reandroid/dex/base/ParallelIntegerPair;

    new-instance v1, Lcom/reandroid/dex/base/IndirectIntegerPair;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lcom/reandroid/dex/base/IndirectIntegerPair;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    invoke-direct {v0, v1}, Lcom/reandroid/dex/base/ParallelIntegerPair;-><init>(Lcom/reandroid/dex/base/IntegerPair;)V

    iput-object v0, p0, Lcom/reandroid/dex/sections/MapItem;->countAndOffset:Lcom/reandroid/dex/base/ParallelIntegerPair;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/sections/MapItem;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getOffsetValue()I

    move-result p0

    .line 114
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/MapItem;->getOffsetValue()I

    move-result p1

    .line 113
    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/sections/MapItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapItem;->compareTo(Lcom/reandroid/dex/sections/MapItem;)I

    move-result p0

    return p0
.end method

.method public createNewSection()Lcom/reandroid/dex/sections/Section;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">()",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-nez v0, :cond_0

    .line 62
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown section: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 65
    :cond_0
    const-class v1, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/MapItem;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/base/Block;

    if-eqz v1, :cond_1

    .line 67
    invoke-virtual {v1}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    :cond_1
    if-nez v1, :cond_2

    .line 70
    const-class v1, Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/MapItem;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/base/Block;

    :cond_2
    if-nez v1, :cond_3

    .line 73
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/MapItem;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/base/Block;

    :cond_3
    if-nez v1, :cond_4

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    .line 78
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionType;->createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    .line 79
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/Section;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-object p0
.end method

.method public getCount()Lcom/reandroid/dex/base/ParallelReference;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapItem;->countAndOffset:Lcom/reandroid/dex/base/ParallelIntegerPair;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getFirst()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    return-object p0
.end method

.method public getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapItem;->countAndOffset:Lcom/reandroid/dex/base/ParallelIntegerPair;

    return-object p0
.end method

.method public getCountValue()I
    .locals 0

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCount()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->get()I

    move-result p0

    return p0
.end method

.method public getOffset()Lcom/reandroid/dex/base/ParallelReference;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapItem;->countAndOffset:Lcom/reandroid/dex/base/ParallelIntegerPair;

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getSecond()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    return-object p0
.end method

.method public getOffsetValue()I
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getOffset()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->get()I

    move-result p0

    return p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;"
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getType()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/sections/SectionType;->get(I)Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getType()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapItem;->type:Lcom/reandroid/arsc/item/IndirectInteger;

    return-object p0
.end method

.method public hasNoSection()Z
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/MapItem;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNormalItem()Z
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->isSpecialSection()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public link(Lcom/reandroid/dex/header/DexHeader;)V
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/header/DexHeader;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/header/CountAndOffset;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelIntegerPair;->add(Lcom/reandroid/dex/base/IntegerPair;)V

    :cond_0
    return-void
.end method

.method public setCount(I)V
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCount()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->set(I)V

    return-void
.end method

.method public setOffset(I)V
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getOffset()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->set(I)V

    return-void
.end method

.method public setType(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getType()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/sections/SectionType;->getType()I

    move-result p1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    if-nez v1, :cond_0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getType()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    const-string v2, "UNKNOWN_"

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v1

    .line 127
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    .line 128
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x18

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_1

    const/16 v5, 0x2d

    .line 131
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 133
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    .line 134
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-interface {p0}, Lcom/reandroid/dex/base/IntegerPair;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 136
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x6

    move v4, v3

    :goto_2
    if-ge v4, v1, :cond_2

    .line 139
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    const/16 v1, 0x2c

    .line 141
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 142
    invoke-interface {p0}, Lcom/reandroid/dex/base/IntegerPair;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    .line 143
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x8

    :goto_3
    if-ge v3, v1, :cond_3

    .line 145
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 147
    :cond_3
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    .line 148
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 149
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
