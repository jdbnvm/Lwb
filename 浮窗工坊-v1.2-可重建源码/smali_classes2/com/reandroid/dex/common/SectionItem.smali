.class public Lcom/reandroid/dex/common/SectionItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "SectionItem.java"

# interfaces
.implements Lcom/reandroid/dex/common/EditableItem;
.implements Lcom/reandroid/dex/common/SectionTool;
.implements Lcom/reandroid/dex/base/UsageMarker;


# instance fields
.field private mLastKey:Lcom/reandroid/dex/key/Key;

.field private mReplace:Lcom/reandroid/dex/common/SectionItem;

.field private mUsageType:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public addUsageType(I)V
    .locals 1

    .line 103
    iget v0, p0, Lcom/reandroid/dex/common/SectionItem;->mUsageType:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/reandroid/dex/common/SectionItem;->mUsageType:I

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eq v0, p0, :cond_0

    .line 106
    iget p0, v0, Lcom/reandroid/dex/common/SectionItem;->mUsageType:I

    or-int/2addr p0, p1

    iput p0, v0, Lcom/reandroid/dex/common/SectionItem;->mUsageType:I

    :cond_0
    return-void
.end method

.method protected checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/dex/key/Key;",
            ">(TT1;)TT1;"
        }
    .end annotation

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 73
    :cond_0
    iput-object p1, p0, Lcom/reandroid/dex/common/SectionItem;->mLastKey:Lcom/reandroid/dex/key/Key;

    .line 74
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/common/SectionItem;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-object p1
.end method

.method public clearUsageType()V
    .locals 1

    .line 119
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    iput v0, p0, Lcom/reandroid/dex/common/SectionItem;->mUsageType:I

    return-void
.end method

.method public containsUsage(I)Z
    .locals 2

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getUsageType()I

    move-result p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    if-nez p0, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    and-int/2addr p0, p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    return-void
.end method

.method public getIdx()I
    .locals 3

    .line 25
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not applicable for: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method protected getLastKey()Lcom/reandroid/dex/key/Key;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1::",
            "Lcom/reandroid/dex/key/Key;",
            ">()TT1;"
        }
    .end annotation

    .line 80
    iget-object p0, p0, Lcom/reandroid/dex/common/SectionItem;->mLastKey:Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public getReplace()Lcom/reandroid/dex/common/SectionItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">()TT1;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/reandroid/dex/common/SectionItem;->mReplace:Lcom/reandroid/dex/common/SectionItem;

    if-nez v0, :cond_1

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->isRemovedInternal()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0

    .line 39
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/common/SectionItem;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">;"
        }
    .end annotation

    .line 29
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not implemented for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUsageType()I
    .locals 0

    .line 99
    iget p0, p0, Lcom/reandroid/dex/common/SectionItem;->mUsageType:I

    return p0
.end method

.method public isBlank()Z
    .locals 0

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->isRemoved()Z

    move-result p0

    return p0
.end method

.method public isRemoved()Z
    .locals 0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method isRemovedInternal()Z
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSameContext(Lcom/reandroid/dex/common/SectionItem;)Z
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSameContext(Lcom/reandroid/dex/sections/SectionList;)Z
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isUnused()Z
    .locals 1

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getUsageType()I

    move-result p0

    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected keyChanged(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {v0, p0, v1, p1}, Lcom/reandroid/dex/sections/SectionList;->keyChangedInternal(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public onRemovedInternal()V
    .locals 0

    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 130
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setReplace(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 3

    if-ne p1, p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 49
    iput-object v0, p0, Lcom/reandroid/dex/common/SectionItem;->mReplace:Lcom/reandroid/dex/common/SectionItem;

    return-void

    .line 52
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_4

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/dex/common/SectionItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-nez v1, :cond_2

    move-object p1, v0

    goto :goto_0

    .line 57
    :cond_2
    iget-object v0, p1, Lcom/reandroid/dex/common/SectionItem;->mReplace:Lcom/reandroid/dex/common/SectionItem;

    if-eq v0, p0, :cond_3

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getUsageType()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/common/SectionItem;->addUsageType(I)V

    .line 62
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/common/SectionItem;->mReplace:Lcom/reandroid/dex/common/SectionItem;

    return-void

    .line 58
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cyclic replace set: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/common/SectionItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 53
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Incompatible replace: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
