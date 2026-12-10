.class public Lcom/reandroid/dex/key/AnnotationElementKey;
.super Ljava/lang/Object;
.source "AnnotationElementKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# instance fields
.field private final name:Lcom/reandroid/dex/key/StringKey;

.field private final value:Lcom/reandroid/dex/key/Key;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/key/AnnotationElementKey;->name:Lcom/reandroid/dex/key/StringKey;

    .line 37
    iput-object p2, p0, Lcom/reandroid/dex/key/AnnotationElementKey;->value:Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public static create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p1, :cond_1

    .line 161
    sget-object p1, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    .line 163
    :cond_1
    new-instance v0, Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/AnnotationElementKey;-><init>(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public static create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 154
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readSimpleNameIgnoreWhitespaces()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3d

    .line 168
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 170
    invoke-static {p0}, Lcom/reandroid/dex/key/KeyUtil;->readKey(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 171
    invoke-static {v0, p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 141
    const-string v0, " = "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public asObject()Ljava/lang/Object;
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->asObject()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 56
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public changeValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 62
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 106
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    if-nez v0, :cond_1

    .line 107
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 109
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-interface {v1}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object v1

    .line 95
    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->singleTwo(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 125
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 128
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/dex/key/AnnotationElementKey;->name:Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/key/AnnotationElementKey;->name:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getValue()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/key/AnnotationElementKey;->value:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 2

    .line 77
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    check-cast p2, Lcom/reandroid/dex/key/AnnotationElementKey;

    return-object p2

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    move-object v0, p2

    check-cast v0, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationElementKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p0

    .line 84
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 86
    invoke-interface {v1, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eq p1, p0, :cond_2

    .line 88
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->changeValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationElementKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public toMethod(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/KeyUtil;->getReturnTypeForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p0, v1}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    .line 66
    invoke-static {p1, v0, p0}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
