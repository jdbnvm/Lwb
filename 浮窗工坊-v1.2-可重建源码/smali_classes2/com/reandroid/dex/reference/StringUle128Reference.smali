.class public Lcom/reandroid/dex/reference/StringUle128Reference;
.super Lcom/reandroid/dex/reference/Ule128IdItemReference;
.source "StringUle128Reference.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/Ule128IdItemReference<",
        "Lcom/reandroid/dex/id/StringId;",
        ">;",
        "Lcom/reandroid/arsc/base/BlockRefresh;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/reference/StringUle128Reference;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 28
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/reference/StringUle128Reference;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 56
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/StringUle128Reference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Ljava/lang/Comparable;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/StringUle128Reference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 24
    check-cast p1, Lcom/reandroid/dex/reference/StringUle128Reference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/StringUle128Reference;->compareTo(Lcom/reandroid/dex/reference/StringUle128Reference;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/StringUle128Reference;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/StringUle128Reference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    if-eqz p0, :cond_0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/StringUle128Reference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    if-eqz p0, :cond_0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 48
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/StringUle128Reference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method
