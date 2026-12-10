.class public Lcom/reandroid/dex/data/HiddenApiFlagValue;
.super Lcom/reandroid/dex/base/Ule128Item;
.source "HiddenApiFlagValue.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/HiddenApiFlagValue$Compact;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/base/Ule128Item;",
        "Lcom/reandroid/arsc/base/BlockRefresh;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/common/HiddenApiFlag;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/HiddenApiFlagValue;",
        ">;"
    }
.end annotation


# instance fields
.field private def:Lcom/reandroid/dex/data/Def;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/data/Def<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    .line 38
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->set(I)V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/common/HiddenApiFlag;)V
    .locals 3

    .line 78
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->isDomainFlag()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getRestriction()Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 83
    invoke-virtual {v1}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result v0

    .line 85
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result p1

    goto :goto_1

    .line 87
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getDomain()Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 89
    invoke-virtual {v0}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 91
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result p1

    move v2, v0

    move v0, p1

    move p1, v2

    :goto_1
    or-int/2addr p1, v0

    .line 93
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->set(I)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    return-void
.end method

.method public clear()V
    .locals 1

    .line 112
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->set(I)V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/data/HiddenApiFlagValue;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 140
    :cond_1
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValue;->def:Lcom/reandroid/dex/data/Def;

    iget-object p1, p1, Lcom/reandroid/dex/data/HiddenApiFlagValue;->def:Lcom/reandroid/dex/data/Def;

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIndex(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 31
    check-cast p1, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->compareTo(Lcom/reandroid/dex/data/HiddenApiFlagValue;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 153
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 156
    :cond_1
    check-cast p1, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method getDef()Lcom/reandroid/dex/data/Def;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/data/Def<",
            "*>;"
        }
    .end annotation

    .line 42
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValue;->def:Lcom/reandroid/dex/data/Def;

    return-object p0
.end method

.method public getDomain()Lcom/reandroid/dex/common/HiddenApiFlag;
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->domainOf(I)Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object p0

    return-object p0
.end method

.method public getRestriction()Lcom/reandroid/dex/common/HiddenApiFlag;
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->restrictionOf(I)Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getDef()Lcom/reandroid/dex/data/Def;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/data/Def;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isNoRestriction()Z
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isRemoved()Z
    .locals 1

    .line 65
    const-class v0, Lcom/reandroid/dex/data/HiddenApiRestrictions;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;"
        }
    .end annotation

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/common/HiddenApiFlag;->valuesOf(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method linkDef(Lcom/reandroid/dex/data/Def;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)V"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiFlagValue;->def:Lcom/reandroid/dex/data/Def;

    .line 50
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/Def;->linkHiddenApiFlagValueInternal(Lcom/reandroid/dex/data/HiddenApiFlagValue;)V

    return-void
.end method

.method newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 1

    .line 46
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValue$Compact;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue$Compact;-><init>(Lcom/reandroid/dex/data/HiddenApiFlagValue;)V

    return-object v0
.end method

.method public refresh()V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValue;->def:Lcom/reandroid/dex/data/Def;

    if-nez v0, :cond_0

    .line 124
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->set(I)V

    :cond_0
    return-void
.end method

.method public remove(Lcom/reandroid/dex/common/HiddenApiFlag;)V
    .locals 2

    .line 96
    sget v0, Lcom/reandroid/dex/common/HiddenApiFlag;->NO_RESTRICTION:I

    .line 98
    invoke-virtual {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->isDomainFlag()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getRestriction()Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result p1

    move v0, p1

    goto :goto_0

    .line 104
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getDomain()Lcom/reandroid/dex/common/HiddenApiFlag;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 106
    invoke-virtual {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->getValue()I

    move-result v1

    :cond_1
    :goto_0
    or-int/2addr v1, v0

    .line 109
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->set(I)V

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 54
    const-class v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
