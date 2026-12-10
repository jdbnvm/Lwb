.class public Lcom/reandroid/dex/id/TypeId;
.super Lcom/reandroid/dex/id/IdItem;
.source "TypeId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/TypeId;",
        ">;"
    }
.end annotation


# instance fields
.field private final nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x4

    .line 34
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    .line 35
    new-instance v0, Lcom/reandroid/dex/reference/IndirectStringReference;

    const/4 v1, 0x0

    sget v2, Lcom/reandroid/dex/id/StringId;->USAGE_TYPE_NAME:I

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    return-void
.end method

.method public static equals(Lcom/reandroid/dex/id/TypeId;Lcom/reandroid/dex/id/TypeId;)Z
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 127
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method cacheItems()V
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->pullItem()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/id/TypeId;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 108
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    iget-object p1, p1, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->compareTo(Lcom/reandroid/dex/reference/IdReference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/id/TypeId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/TypeId;->compareTo(Lcom/reandroid/dex/id/TypeId;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 49
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->equalsName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    .line 52
    :cond_0
    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/TypeId;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNameId()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation

    .line 43
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public isWide()Z
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public refresh()V
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->refresh()V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 56
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/TypeId;->setKey(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 2

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 61
    invoke-static {p1, v0}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 64
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setString(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/TypeId;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 117
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":string-index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/id/TypeId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 40
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method
