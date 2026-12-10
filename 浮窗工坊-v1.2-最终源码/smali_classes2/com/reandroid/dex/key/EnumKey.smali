.class public Lcom/reandroid/dex/key/EnumKey;
.super Lcom/reandroid/dex/key/FieldKey;
.source "EnumKey.java"


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/key/FieldKey;)V
    .locals 2

    .line 28
    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/dex/key/FieldKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static create(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/key/EnumKey;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 80
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/key/EnumKey;

    if-eqz v0, :cond_1

    .line 81
    check-cast p0, Lcom/reandroid/dex/key/EnumKey;

    return-object p0

    .line 83
    :cond_1
    new-instance v0, Lcom/reandroid/dex/key/EnumKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/EnumKey;-><init>(Lcom/reandroid/dex/key/FieldKey;)V

    return-object v0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/NamedTypeKey;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 86
    invoke-static {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/NamedTypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 89
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 95
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 92
    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/EnumKey;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 103
    :cond_0
    const-string v1, ".enum "

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v0

    .line 106
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 107
    invoke-static {p0}, Lcom/reandroid/dex/key/FieldKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/EnumKey;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 113
    invoke-static {p0}, Lcom/reandroid/dex/key/FieldKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/key/EnumKey;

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

    .line 67
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 68
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/EnumKey;

    return-object p0
.end method

.method public bridge synthetic changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 41
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/EnumKey;

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 37
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/EnumKey;

    return-object p0
.end method

.method public bridge synthetic changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 45
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/EnumKey;

    return-object p0
.end method

.method public bridge synthetic changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method protected newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    if-eqz p1, :cond_0

    .line 50
    instance-of v0, p3, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_0

    .line 53
    check-cast p3, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {p1, p2, p3}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0

    .line 51
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/reandroid/dex/key/FieldKey;->newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 58
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/FieldKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    if-ne p1, p0, :cond_0

    return-object p0

    .line 62
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/EnumKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/EnumKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/EnumKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-super {p0}, Lcom/reandroid/dex/key/FieldKey;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
