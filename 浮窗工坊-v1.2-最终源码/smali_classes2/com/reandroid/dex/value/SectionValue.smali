.class public abstract Lcom/reandroid/dex/value/SectionValue;
.super Lcom/reandroid/dex/value/DexValueBlock;
.source "SectionValue.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/dex/key/KeyItem;
.implements Lcom/reandroid/dex/reference/DexReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">",
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "Lcom/reandroid/dex/value/NumberValue;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Lcom/reandroid/dex/key/KeyItem;",
        "Lcom/reandroid/dex/reference/DexReference<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private mData:Lcom/reandroid/dex/common/SectionItem;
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


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/value/DexValueType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;)V"
        }
    .end annotation

    .line 42
    new-instance v0, Lcom/reandroid/dex/value/NumberValue;

    invoke-direct {v0}, Lcom/reandroid/dex/value/NumberValue;-><init>()V

    invoke-direct {p0, v0, p2}, Lcom/reandroid/dex/value/DexValueBlock;-><init>(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/dex/value/DexValueType;)V

    .line 43
    iput-object p1, p0, Lcom/reandroid/dex/value/SectionValue;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-void
.end method

.method private getOrCreateSection()Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation

    .line 95
    const-class v0, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionValue;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/SectionList;

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    .line 99
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "Null parent SectionList"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private refreshItem()V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/reandroid/dex/value/SectionValue;->mData:Lcom/reandroid/dex/common/SectionItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionValue;->getReplacement(Lcom/reandroid/dex/common/SectionItem;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    .line 128
    iput-object v0, p0, Lcom/reandroid/dex/value/SectionValue;->mData:Lcom/reandroid/dex/common/SectionItem;

    .line 129
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionValue;->getSectionValue(Lcom/reandroid/dex/common/SectionItem;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/value/SectionValue;->set(I)V

    .line 130
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionValue;->updateUsageType(Lcom/reandroid/dex/common/SectionItem;)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 144
    const-string v0, "value error: "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x20

    .line 146
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->get()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getValueSize()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void

    .line 149
    :cond_0
    check-cast v0, Lcom/reandroid/dex/smali/SmaliFormat;

    invoke-interface {v0, p1}, Lcom/reandroid/dex/smali/SmaliFormat;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 166
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 169
    check-cast p1, Lcom/reandroid/dex/value/SectionValue;

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/value/SectionValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 110
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;

    .line 111
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionValue;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public get()I
    .locals 2

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/NumberValue;

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getUnsignedNumber()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getItem()Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/value/SectionValue;->mData:Lcom/reandroid/dex/common/SectionItem;

    return-object p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/Key;
.end method

.method abstract getReplacement(Lcom/reandroid/dex/common/SectionItem;)Lcom/reandroid/dex/common/SectionItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation
.end method

.method getSection()Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation

    .line 88
    const-class v0, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionValue;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/SectionList;

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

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
    iget-object p0, p0, Lcom/reandroid/dex/value/SectionValue;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method abstract getSectionValue(Lcom/reandroid/dex/common/SectionItem;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation
.end method

.method public abstract getValueType()Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation
.end method

.method public hashCode()I
    .locals 0

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 157
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/value/DexValueBlock;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    .line 104
    invoke-super {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->merge(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 105
    check-cast p1, Lcom/reandroid/dex/value/SectionValue;

    .line 106
    invoke-virtual {p1}, Lcom/reandroid/dex/value/SectionValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionValue;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 124
    invoke-direct {p0}, Lcom/reandroid/dex/value/SectionValue;->refreshItem()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getValueTypeItem()Lcom/reandroid/arsc/item/ByteItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/ByteItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getValueSize()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/value/NumberValue;->setSize(I)V

    .line 119
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/NumberValue;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->pullItem()V

    return-void
.end method

.method public pullItem()V
    .locals 2

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/Section;->getSectionItem(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/value/SectionValue;->mData:Lcom/reandroid/dex/common/SectionItem;

    .line 136
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionValue;->updateUsageType(Lcom/reandroid/dex/common/SectionItem;)V

    :cond_0
    return-void
.end method

.method public set(I)V
    .locals 5

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/value/NumberValue;

    int-to-long v1, p1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    .line 78
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/value/NumberValue;->setUnsignedNumber(J)V

    .line 79
    invoke-virtual {v0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 80
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionValue;->setValueSize(I)V

    return-void
.end method

.method public setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lcom/reandroid/dex/value/SectionValue;->mData:Lcom/reandroid/dex/common/SectionItem;

    if-ne p1, v0, :cond_0

    return-void

    .line 57
    :cond_0
    iput-object p1, p0, Lcom/reandroid/dex/value/SectionValue;->mData:Lcom/reandroid/dex/common/SectionItem;

    .line 58
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionValue;->getSectionValue(Lcom/reandroid/dex/common/SectionItem;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionValue;->set(I)V

    .line 59
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionValue;->updateUsageType(Lcom/reandroid/dex/common/SectionItem;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Lcom/reandroid/dex/value/SectionValue;->getOrCreateSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 64
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/Section;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    .line 65
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionValue;->setItem(Lcom/reandroid/dex/common/SectionItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 174
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method abstract updateUsageType(Lcom/reandroid/dex/common/SectionItem;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method
