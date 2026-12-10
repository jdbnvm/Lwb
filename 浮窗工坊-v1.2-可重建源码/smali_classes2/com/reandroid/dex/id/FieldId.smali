.class public Lcom/reandroid/dex/id/FieldId;
.super Lcom/reandroid/dex/id/IdItem;
.source "FieldId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/FieldId;",
        ">;"
    }
.end annotation


# instance fields
.field private final defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field

.field private final fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field

.field private final nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/16 v0, 0x8

    .line 41
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    .line 42
    new-instance v0, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    const/4 v2, 0x0

    sget v3, Lcom/reandroid/dex/id/FieldId;->USAGE_FIELD_CLASS:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 43
    new-instance v0, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    const/4 v2, 0x2

    sget v3, Lcom/reandroid/dex/id/FieldId;->USAGE_FIELD_TYPE:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/IdItemIndirectShortReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 44
    new-instance v0, Lcom/reandroid/dex/reference/IndirectStringReference;

    const/4 v1, 0x4

    sget v2, Lcom/reandroid/dex/id/FieldId;->USAGE_FIELD_NAME:I

    invoke-direct {v0, p0, v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    return-void
.end method

.method public static equals(Lcom/reandroid/dex/id/FieldId;Lcom/reandroid/dex/id/FieldId;)Z
    .locals 1

    const/4 v0, 0x0

    .line 188
    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/id/FieldId;->equals(ZLcom/reandroid/dex/id/FieldId;Lcom/reandroid/dex/id/FieldId;)Z

    move-result p0

    return p0
.end method

.method public static equals(ZLcom/reandroid/dex/id/FieldId;Lcom/reandroid/dex/id/FieldId;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 197
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/id/FieldId;->getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;

    move-result-object v2

    invoke-virtual {p2}, Lcom/reandroid/dex/id/FieldId;->getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reandroid/dex/reference/IndirectStringReference;->equals(Lcom/reandroid/dex/reference/IndirectStringReference;Lcom/reandroid/dex/reference/IndirectStringReference;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    :cond_2
    if-nez p0, :cond_3

    .line 200
    invoke-virtual {p1}, Lcom/reandroid/dex/id/FieldId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/dex/id/FieldId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/id/TypeId;->equals(Lcom/reandroid/dex/id/TypeId;Lcom/reandroid/dex/id/TypeId;)Z

    move-result p0

    if-nez p0, :cond_3

    return v1

    :cond_3
    return v0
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

    .line 152
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/id/FieldId;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendRequired(Lcom/reandroid/dex/smali/SmaliFormat;)V

    .line 157
    const-string p2, "->"

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 159
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p2, 0x3a

    .line 160
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getFieldTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendRequired(Lcom/reandroid/dex/smali/SmaliFormat;)V

    return-void
.end method

.method cacheItems()V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem()V

    .line 116
    iget-object v0, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->pullItem()V

    .line 117
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->pullItem()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/id/FieldId;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 169
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/FieldId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 173
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/FieldId;->getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 177
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getFieldTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/FieldId;->getFieldTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/dex/id/FieldId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/FieldId;->compareTo(Lcom/reandroid/dex/id/FieldId;)I

    move-result p0

    return p0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefining()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getDefiningId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getFieldType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getFieldTypeId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/FieldKey;
    .locals 5

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getFieldType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v3, :cond_0

    .line 130
    invoke-virtual {v3, v0, v1, v2}, Lcom/reandroid/dex/key/FieldKey;->equals(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    .line 133
    :cond_0
    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/FieldId;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameId()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method getNameReference()Lcom/reandroid/dex/reference/IndirectStringReference;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/FieldId;",
            ">;"
        }
    .end annotation

    .line 122
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public refresh()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->refresh()V

    .line 110
    iget-object v0, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->refresh()V

    .line 111
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->refresh()V

    return-void
.end method

.method public setDefining(Lcom/reandroid/dex/id/TypeId;)V
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setDefining(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setFieldType(Lcom/reandroid/dex/id/TypeId;)V
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setFieldType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/FieldKey;)V
    .locals 3

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    .line 142
    invoke-static {p1, v0}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 145
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 146
    iget-object v1, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/reference/IndirectStringReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 147
    iget-object v1, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 148
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/FieldId;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 138
    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/FieldId;->setKey(Lcom/reandroid/dex/key/FieldKey;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {v0}, Lcom/reandroid/dex/key/FieldKey;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 185
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getDefiningId()Lcom/reandroid/dex/id/TypeId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getFieldTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/reandroid/dex/id/FieldId;->defining:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 51
    invoke-virtual {v0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/id/FieldId;->nameReference:Lcom/reandroid/dex/reference/IndirectStringReference;

    .line 52
    invoke-virtual {v1}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/dex/id/FieldId;->fieldType:Lcom/reandroid/dex/reference/IdItemIndirectReference;

    .line 53
    invoke-virtual {v2}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v2

    .line 49
    invoke-static {p0, v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
