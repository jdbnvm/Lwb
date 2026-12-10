.class public Lcom/reandroid/dex/key/FieldKey;
.super Lcom/reandroid/dex/key/NamedTypeKey;
.source "FieldKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/MemberKey;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/dex/key/NamedTypeKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)V

    return-void
.end method

.method public static convert(Ljava/lang/reflect/Field;)Lcom/reandroid/dex/key/FieldKey;
    .locals 2

    .line 283
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->convert(Ljava/lang/Class;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 284
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->convert(Ljava/lang/Class;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 285
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v1}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/NamedTypeKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 2

    .line 242
    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object v0

    .line 243
    instance-of v1, v0, Lcom/reandroid/dex/key/TypeKey;

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 246
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 224
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 233
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 230
    new-instance v0, Lcom/reandroid/dex/key/FieldKey;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 236
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 239
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    const/4 v0, 0x0

    .line 250
    invoke-static {p0, v0}, Lcom/reandroid/dex/key/FieldKey;->parse(Ljava/lang/String;I)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;I)Lcom/reandroid/dex/key/FieldKey;
    .locals 3

    add-int/lit8 v0, p1, 0x6

    .line 254
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_2

    .line 258
    const-string v0, "->"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_0

    return-object v2

    .line 263
    :cond_0
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/key/TypeKey;->parseBinaryType(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v2

    .line 267
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x2

    const/16 v1, 0x3a

    .line 268
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-ltz v1, :cond_2

    if-eq v1, p1, :cond_2

    .line 274
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 275
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr p1, v2

    add-int/lit8 p1, p1, 0x1

    .line 276
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 278
    invoke-static {p0, p1, v2}, Lcom/reandroid/dex/key/TypeKey;->parseBinaryType(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    .line 280
    invoke-static {v0, v1, p0}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v2
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/FieldKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x2d

    .line 291
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/16 v1, 0x3e

    .line 292
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/16 v1, 0x3a

    .line 293
    invoke-static {p0, v1}, Lcom/reandroid/dex/key/StringKey;->readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;C)Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    const/4 v2, 0x1

    .line 294
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 295
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    .line 296
    invoke-static {v0, v1, p0}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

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

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x2d

    .line 102
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x3e

    .line 103
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 104
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->appendDefinition(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public appendDefinition(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->appendSimpleName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x3a

    .line 108
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 52
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    return-object p0
.end method

.method public bridge synthetic changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 60
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 56
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 64
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    return-object p0
.end method

.method public bridge synthetic changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 117
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/FieldKey;

    if-nez v0, :cond_1

    .line 118
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 120
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 125
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_3

    return v0

    .line 129
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v2

    .line 77
    invoke-static {p0, v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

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

    if-ne p1, p0, :cond_0

    return v0

    .line 204
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/FieldKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 207
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public equalsDeclaring(Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 145
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsDeclaring(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 136
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsIgnoreDeclaring(Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 154
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public equalsIgnoreName(Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 164
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public equalsName(Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 174
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 0

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsType(Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 192
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsType(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 183
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    .line 40
    sget-object p0, Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 48
    invoke-super {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method protected newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    if-eqz p1, :cond_0

    .line 69
    instance-of v0, p3, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_0

    .line 72
    invoke-static {p1, p2, p3}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    .line 70
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/reandroid/dex/key/NamedTypeKey;->newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    .line 87
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    check-cast p2, Lcom/reandroid/dex/key/FieldKey;

    return-object p2

    .line 90
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/TypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/FieldKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/FieldKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    .line 93
    instance-of v0, p2, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 94
    check-cast p2, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/FieldKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 32
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 32
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/StringKey;->getAsSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
