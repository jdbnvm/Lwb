.class public abstract Lcom/reandroid/dex/value/SectionIdValue;
.super Lcom/reandroid/dex/value/SectionValue;
.source "SectionIdValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/dex/value/SectionValue<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/value/DexValueType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/value/SectionValue;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method


# virtual methods
.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    if-eqz p0, :cond_0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method bridge synthetic getReplacement(Lcom/reandroid/dex/common/SectionItem;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionIdValue;->getReplacement(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method getReplacement(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 53
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    :cond_0
    if-eqz p1, :cond_1

    return-object p1

    .line 56
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Section data can not be null: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method bridge synthetic getSectionValue(Lcom/reandroid/dex/common/SectionItem;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionIdValue;->getSectionValue(Lcom/reandroid/dex/id/IdItem;)I

    move-result p0

    return p0
.end method

.method getSectionValue(Lcom/reandroid/dex/id/IdItem;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getIndex()I

    move-result p0

    return p0

    .line 45
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Section data can not be null: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 77
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eq v0, p1, :cond_0

    .line 79
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionIdValue;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method bridge synthetic updateUsageType(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/SectionIdValue;->updateUsageType(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method updateUsageType(Lcom/reandroid/dex/id/IdItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 66
    const-class v0, Lcom/reandroid/dex/data/AnnotationElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/SectionIdValue;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 67
    sget p0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    goto :goto_0

    .line 69
    :cond_0
    sget p0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ENCODED_VALUE:I

    .line 71
    :goto_0
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/IdItem;->addUsageType(I)V

    :cond_1
    return-void
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
