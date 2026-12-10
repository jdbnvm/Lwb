.class public Lcom/reandroid/dex/reference/IndirectStringReference;
.super Lcom/reandroid/dex/reference/IdItemIndirectReference;
.source "IndirectStringReference.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
        "Lcom/reandroid/dex/id/StringId;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/common/SectionItem;II)V
    .locals 1

    .line 27
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/reandroid/dex/reference/IdItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    return-void
.end method

.method public static equals(Lcom/reandroid/dex/reference/IndirectStringReference;Lcom/reandroid/dex/reference/IndirectStringReference;)Z
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 52
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-static {p0, p1}, Lcom/reandroid/dex/id/StringId;->equals(Lcom/reandroid/dex/id/StringId;Lcom/reandroid/dex/id/StringId;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 32
    invoke-super {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    if-eqz p0, :cond_0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method
