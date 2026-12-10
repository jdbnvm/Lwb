.class public Lcom/reandroid/dex/model/RField;
.super Lcom/reandroid/dex/model/DexField;
.source "RField.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/model/RField$DexResourceEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/model/DexField;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/model/RField;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/RClass;Lcom/reandroid/dex/data/FieldDef;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/model/DexField;-><init>(Lcom/reandroid/dex/model/DexClass;Lcom/reandroid/dex/data/FieldDef;)V

    return-void
.end method

.method static isResourceIdValue(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 119
    instance-of v0, p0, Lcom/reandroid/dex/key/PrimitiveKey;

    if-eqz v0, :cond_0

    .line 120
    check-cast p0, Lcom/reandroid/dex/key/PrimitiveKey;

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->isInteger()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    check-cast p0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static mapRFields(Ljava/util/Iterator;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/RField;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/reandroid/dex/model/RField;",
            ">;"
        }
    .end annotation

    .line 156
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 157
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 158
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/RField;

    .line 159
    invoke-virtual {v1}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static sanitizeResourceName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 149
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x24

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 150
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/16 v0, 0x2e

    const/16 v1, 0x5f

    .line 152
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toStyleResourceName(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 129
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_2

    const/16 v1, 0x5f

    .line 130
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_2

    .line 133
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    add-int/lit8 v0, v0, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 136
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v1, :cond_0

    add-int/lit8 v5, v3, 0x1

    .line 138
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x5a

    if-gt v5, v6, :cond_0

    const/16 v6, 0x41

    if-lt v5, v6, :cond_0

    const/16 v4, 0x2e

    .line 143
    :cond_0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 145
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/model/RField;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 36
    check-cast p1, Lcom/reandroid/dex/model/RField;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RField;->compareTo(Lcom/reandroid/dex/model/RField;)I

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

    .line 107
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 110
    check-cast p1, Lcom/reandroid/dex/model/RField;

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public bridge synthetic getDexClass()Lcom/reandroid/dex/model/DexClass;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getDexClass()Lcom/reandroid/dex/model/RClass;

    move-result-object p0

    return-object p0
.end method

.method public getDexClass()Lcom/reandroid/dex/model/RClass;
    .locals 0

    .line 87
    invoke-super {p0}, Lcom/reandroid/dex/model/DexField;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/RClass;

    return-object p0
.end method

.method public getResourceId()I
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getStaticIntegerValue()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 68
    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getResourceName()Ljava/lang/String;
    .locals 1

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getName()Ljava/lang/String;

    move-result-object v0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceType()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/TypeString;->isTypeStyle(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 78
    invoke-static {v0}, Lcom/reandroid/dex/model/RField;->toStyleResourceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getResourceType()Ljava/lang/String;
    .locals 0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getDexClass()Lcom/reandroid/dex/model/RClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getResourceType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result p0

    return p0
.end method

.method public serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->toResourceEntry()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    .line 44
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)Z

    return-void
.end method

.method public setResourceId(I)V
    .locals 0

    .line 73
    invoke-static {p1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RField;->setStaticValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toJavaDeclare()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/RField;->toJavaDeclare(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toJavaDeclare(Z)Ljava/lang/String;
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getName()Ljava/lang/String;

    move-result-object v0

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x26

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 52
    const-string v0, "public static "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    .line 54
    const-string p1, "int "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    const-string p1, " = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3b

    .line 59
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 60
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toResourceEntry()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 1

    .line 63
    new-instance v0, Lcom/reandroid/dex/model/RField$DexResourceEntry;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/RField$DexResourceEntry;-><init>(Lcom/reandroid/dex/model/RField;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->toJavaDeclare()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
