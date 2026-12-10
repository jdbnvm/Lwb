.class public Lcom/reandroid/dex/ins/InsConstString;
.super Lcom/reandroid/dex/ins/Ins21c;
.source "InsConstString.java"

# interfaces
.implements Lcom/reandroid/dex/ins/ConstString;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins21c;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private needsConvertToConstStringJumbo(Lcom/reandroid/dex/id/StringId;)Z
    .locals 0

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getIndex()I

    move-result p0

    const p1, 0xffff

    and-int/2addr p1, p0

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 21
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstString;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 57
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins21c;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConstString;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getSectionId()Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 21
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstString;->getSectionId()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    return-object p0
.end method

.method public getSectionId()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 53
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins21c;->getSectionId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstString;->getStringId()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStringId()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstString;->getSectionId()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    return-object p0
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConstString;->setRegister(II)V

    return-void
.end method

.method public setString(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 37
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Ins21c;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toConstStringJumbo()Lcom/reandroid/dex/ins/InsConstStringJumbo;
    .locals 3

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstString;->getSectionId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 62
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InsConstString;->needsConvertToConstStringJumbo(Lcom/reandroid/dex/id/StringId;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 65
    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING_JUMBO:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/Opcode;->newInstance()Lcom/reandroid/dex/ins/Ins;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/InsConstStringJumbo;

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstString;->getRegister()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->setRegister(I)V

    .line 67
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsConstString;->replace(Lcom/reandroid/dex/ins/Ins;)V

    .line 68
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->setSectionId(Lcom/reandroid/dex/id/IdItem;)V

    return-object v1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
