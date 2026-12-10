.class public Lcom/reandroid/dex/id/MethodHandleId;
.super Lcom/reandroid/dex/id/IdItem;
.source "MethodHandleId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/MethodHandleId;",
        ">;"
    }
.end annotation


# instance fields
.field private final handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

.field private final member:Lcom/reandroid/dex/reference/IdItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation
.end field

.field private final unused1:Lcom/reandroid/dex/base/IndirectShort;

.field private final unused2:Lcom/reandroid/dex/base/IndirectShort;


# direct methods
.method public constructor <init>()V
    .locals 8

    const/16 v0, 0x8

    .line 41
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    .line 42
    new-instance v7, Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    const/4 v0, 0x0

    invoke-direct {v7, p0, v0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    .line 43
    iput-object v7, p0, Lcom/reandroid/dex/id/MethodHandleId;->handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    .line 44
    new-instance v0, Lcom/reandroid/dex/base/IndirectShort;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/base/IndirectShort;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/id/MethodHandleId;->unused1:Lcom/reandroid/dex/base/IndirectShort;

    .line 45
    new-instance v1, Lcom/reandroid/dex/id/MethodHandleId$1;

    const/4 v5, 0x4

    sget v6, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD_HANDLE:I

    const/4 v3, 0x0

    move-object v4, p0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/reandroid/dex/id/MethodHandleId$1;-><init>(Lcom/reandroid/dex/id/MethodHandleId;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;IILcom/reandroid/dex/reference/MethodHandleTypeReference;)V

    iput-object v1, v2, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 52
    new-instance p0, Lcom/reandroid/dex/base/IndirectShort;

    const/4 v0, 0x6

    invoke-direct {p0, v2, v0}, Lcom/reandroid/dex/base/IndirectShort;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object p0, v2, Lcom/reandroid/dex/id/MethodHandleId;->unused2:Lcom/reandroid/dex/base/IndirectShort;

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

    const/4 v0, 0x1

    .line 115
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/id/MethodHandleId;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object p2

    if-nez p2, :cond_0

    .line 121
    const-string p2, "unknown handle = "

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 122
    iget-object p2, p0, Lcom/reandroid/dex/id/MethodHandleId;->handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    invoke-virtual {p2}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->get()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(F)V

    goto :goto_0

    .line 124
    :cond_0
    invoke-virtual {p2, p1}, Lcom/reandroid/dex/common/MethodHandleType;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_1
    :goto_0
    const/16 p2, 0x40

    .line 127
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getMemberId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p2

    if-nez p2, :cond_2

    .line 130
    const-string p2, "error id = "

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 131
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->get()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    return-void

    .line 133
    :cond_2
    invoke-virtual {p2, p1}, Lcom/reandroid/dex/id/IdItem;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method cacheItems()V
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/id/MethodHandleId;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 142
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodHandleId;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 146
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getMemberId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    .line 147
    instance-of v0, p0, Lcom/reandroid/dex/id/FieldId;

    if-eqz v0, :cond_2

    .line 148
    check-cast p0, Lcom/reandroid/dex/id/FieldId;

    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodHandleId;->getMemberId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/FieldId;

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    .line 150
    :cond_2
    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {p1}, Lcom/reandroid/dex/id/MethodHandleId;->getMemberId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/MethodId;

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 33
    check-cast p1, Lcom/reandroid/dex/id/MethodHandleId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodHandleId;->compareTo(Lcom/reandroid/dex/id/MethodHandleId;)I

    move-result p0

    return p0
.end method

.method public getHandleType()Lcom/reandroid/dex/common/MethodHandleType;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getKey()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 2

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/dex/key/MethodHandleKey;->create(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/MethodHandleId;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/MethodHandleKey;

    return-object p0
.end method

.method public getMember()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public getMemberId()Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public getMemberSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/MethodHandleId;",
            ">;"
        }
    .end annotation

    .line 98
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public refresh()V
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->refresh()V

    return-void
.end method

.method public set(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 85
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodHandleId;->setMethodHandleType(Lcom/reandroid/dex/common/MethodHandleType;)V

    .line 86
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/id/MethodHandleId;->setMember(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 61
    check-cast p1, Lcom/reandroid/dex/key/MethodHandleKey;

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/MethodHandleId;->setMethodHandleType(Lcom/reandroid/dex/common/MethodHandleType;)V

    .line 63
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodHandleId;->setMember(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setMember(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setMember(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->member:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setMethodHandleType(Lcom/reandroid/dex/common/MethodHandleType;)V
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->setMethodHandleType(Lcom/reandroid/dex/common/MethodHandleType;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 155
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcom/reandroid/dex/id/MethodHandleId;->unused1:Lcom/reandroid/dex/base/IndirectShort;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/IndirectShort;->get()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/reandroid/dex/id/MethodHandleId;->unused2:Lcom/reandroid/dex/base/IndirectShort;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/IndirectShort;->get()I

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 157
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unused1 = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/reandroid/dex/id/MethodHandleId;->unused1:Lcom/reandroid/dex/base/IndirectShort;

    invoke-virtual {v2}, Lcom/reandroid/dex/base/IndirectShort;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", unused2 = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId;->unused2:Lcom/reandroid/dex/base/IndirectShort;

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/dex/base/IndirectShort;->get()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ": "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getMemberId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/IdItem;->usedIds()Ljava/util/Iterator;

    move-result-object v0

    .line 91
    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
