.class public Lcom/reandroid/dex/debug/DebugStartLocalBlock;
.super Lcom/reandroid/dex/debug/DebugRegisterNumber;
.source "DebugStartLocalBlock.java"


# instance fields
.field private final mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/Base1Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation
.end field

.field private final mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/Base1Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 54
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->START_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-virtual {v0}, Lcom/reandroid/dex/debug/DebugElementType;->getFlag()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;-><init>(II)V

    return-void
.end method

.method constructor <init>(II)V
    .locals 2

    const/4 v0, 0x2

    add-int/2addr p1, v0

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/debug/DebugRegisterNumber;-><init>(II)V

    .line 44
    new-instance p1, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    sget-object p2, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p1, p2}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    .line 45
    new-instance p2, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p2, v1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    iput-object p2, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    .line 47
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x3

    .line 48
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method constructor <init>(ILcom/reandroid/dex/debug/DebugElementType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;)V"
        }
    .end annotation

    .line 51
    invoke-virtual {p2}, Lcom/reandroid/dex/debug/DebugElementType;->getFlag()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;-><init>(II)V

    return-void
.end method


# virtual methods
.method public appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getRegisterNumber()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendRegister(I)V

    .line 102
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 103
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x3a

    .line 104
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 105
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method compareDetailElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I
    .locals 2

    .line 138
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->compareDetailElement(Lcom/reandroid/dex/debug/DebugElementBlock;)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 142
    :cond_0
    check-cast p1, Lcom/reandroid/dex/debug/DebugStartLocalBlock;

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 147
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getTypeKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getTypeKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 156
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 159
    check-cast p1, Lcom/reandroid/dex/debug/DebugStartLocalBlock;

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getFlag()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getFlag()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getRegisterNumber()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getRegisterNumber()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 1

    .line 130
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 131
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->getName()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->setName(Lcom/reandroid/dex/key/StringKey;)V

    .line 133
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "+",
            "Lcom/reandroid/dex/debug/DebugStartLocalBlock;",
            ">;"
        }
    .end annotation

    .line 111
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->START_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    if-eqz p0, :cond_0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public bridge synthetic getRegisterNumber()I
    .locals 0

    .line 36
    invoke-super {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->getRegisterNumber()I

    move-result p0

    return p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    if-eqz p0, :cond_0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getFlag()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getRegisterNumber()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isValid()Z
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V
    .locals 2

    .line 122
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->merge(Lcom/reandroid/dex/debug/DebugElementBlock;)V

    .line 123
    check-cast p1, Lcom/reandroid/dex/debug/DebugStartLocalBlock;

    .line 124
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    iget-object v1, p1, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 125
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    iget-object p1, p1, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 72
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->setName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public bridge synthetic setRegister(I)V
    .locals 0

    .line 36
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->setRegister(I)V

    return-void
.end method

.method public setType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/reandroid/dex/debug/DebugRegisterNumber;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    .line 117
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mName:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugStartLocalBlock;->mType:Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Base1Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 117
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
