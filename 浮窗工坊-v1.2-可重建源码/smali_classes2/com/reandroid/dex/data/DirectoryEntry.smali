.class public Lcom/reandroid/dex/data/DirectoryEntry;
.super Lcom/reandroid/dex/base/DexBlockItem;
.source "DirectoryEntry.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<DEFINITION::",
        "Lcom/reandroid/dex/common/DefIndex;",
        "VA",
        "LUE:Lcom/reandroid/dex/data/AnnotationsList<",
        "*>;>",
        "Lcom/reandroid/dex/base/DexBlockItem;",
        "Lcom/reandroid/arsc/base/BlockRefresh;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/DirectoryEntry<",
        "**>;>;"
    }
.end annotation


# static fields
.field public static final SIZE:I = 0x8


# instance fields
.field private mDefinition:Lcom/reandroid/dex/common/DefIndex;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TDEFINITION;"
        }
    .end annotation
.end field

.field private mDefinitionKey:Lcom/reandroid/dex/key/Key;

.field private mValue:Lcom/reandroid/dex/data/AnnotationsList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TVA",
            "LUE;"
        }
    .end annotation
.end field

.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "TVA",
            "LUE;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TVA",
            "LUE;",
            ">;)V"
        }
    .end annotation

    const/16 v0, 0x8

    .line 42
    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/DexBlockItem;-><init>(I)V

    .line 43
    iput-object p1, p0, Lcom/reandroid/dex/data/DirectoryEntry;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-void
.end method

.method public static compareDefIndex(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/common/DefIndex;)I
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    if-nez p1, :cond_2

    const/4 p0, -0x1

    return p0

    .line 276
    :cond_2
    invoke-interface {p0}, Lcom/reandroid/dex/common/DefIndex;->getDefinitionIndex()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/common/DefIndex;->getDefinitionIndex()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method private copyToIfPresent(Lcom/reandroid/dex/data/AnnotationsList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVA",
            "LUE;",
            ")V"
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 136
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/AnnotationsList;->copyFrom(Lcom/reandroid/dex/data/DataItem;)V

    :cond_0
    return-void
.end method

.method private createNewCopy()Lcom/reandroid/dex/data/AnnotationsList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TVA",
            "LUE;"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->createSectionItem(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationsList;

    .line 129
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->copyToIfPresent(Lcom/reandroid/dex/data/AnnotationsList;)V

    .line 130
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/data/AnnotationsList;)V

    return-object v0
.end method

.method private pullItem()V
    .locals 2

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValueOffset()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/DirectoryEntry;->getSectionItem(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationsList;

    iput-object v0, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mValue:Lcom/reandroid/dex/data/AnnotationsList;

    .line 161
    invoke-direct {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->updateUsage()V

    return-void
.end method

.method private refreshValue()V
    .locals 1

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 182
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationsList;->getReplace()Lcom/reandroid/dex/common/SectionItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationsList;

    .line 184
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/data/AnnotationsList;)V

    return-void
.end method

.method private updateUsage()V
    .locals 2

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 166
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/AnnotationsList;->addUsageType(I)V

    .line 167
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsList;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/dex/data/DirectoryEntry;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "**>;)I"
        }
    .end annotation

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinition()Lcom/reandroid/dex/common/DefIndex;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinition()Lcom/reandroid/dex/common/DefIndex;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->compareDefIndex(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/common/DefIndex;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 31
    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->compareTo(Lcom/reandroid/dex/data/DirectoryEntry;)I

    move-result p0

    return p0
.end method

.method public editInternal()V
    .locals 1

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getUniqueValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 211
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsList;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 232
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 235
    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionKey()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionKey()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public equalsDefIndex(I)Z
    .locals 0

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionIndexValue()I

    move-result p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equalsDefIndex(Lcom/reandroid/dex/common/DefIndex;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 193
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinition()Lcom/reandroid/dex/common/DefIndex;

    move-result-object p0

    if-eqz p0, :cond_1

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public equalsValue(Lcom/reandroid/dex/data/AnnotationsList;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVA",
            "LUE;",
            ")Z"
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getDefinition()Lcom/reandroid/dex/common/DefIndex;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TDEFINITION;"
        }
    .end annotation

    .line 67
    iget-object p0, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinition:Lcom/reandroid/dex/common/DefIndex;

    return-object p0
.end method

.method public getDefinitionIndexValue()I
    .locals 1

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public getDefinitionKey()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinition()Lcom/reandroid/dex/common/DefIndex;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 94
    invoke-interface {v0}, Lcom/reandroid/dex/common/DefIndex;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinitionKey:Lcom/reandroid/dex/key/Key;

    .line 96
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinitionKey:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TVA",
            "LUE;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/data/DirectoryEntry;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getUniqueValue()Lcom/reandroid/dex/data/AnnotationsList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TVA",
            "LUE;"
        }
    .end annotation

    .line 118
    invoke-direct {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->refreshValue()V

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 121
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsList;->isSharedItem(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 122
    invoke-direct {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->createNewCopy()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getValue()Lcom/reandroid/dex/data/AnnotationsList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TVA",
            "LUE;"
        }
    .end annotation

    .line 103
    iget-object p0, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mValue:Lcom/reandroid/dex/data/AnnotationsList;

    return-object p0
.end method

.method public getValueKey()Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "*>;"
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->getKey()Lcom/reandroid/dex/key/AnnotationsKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueOffset()I
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->getInteger([BI)I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public link(Lcom/reandroid/dex/common/DefIndex;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 70
    iget-object v0, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinition:Lcom/reandroid/dex/common/DefIndex;

    if-nez v0, :cond_1

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 75
    invoke-interface {p1}, Lcom/reandroid/dex/common/DefIndex;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 76
    iput-object p1, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinition:Lcom/reandroid/dex/common/DefIndex;

    .line 77
    invoke-interface {p1}, Lcom/reandroid/dex/common/DefIndex;->getDefinitionIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinitionIndexValue(I)V

    return-void

    .line 79
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionIndexValue()I

    move-result v0

    invoke-interface {p1}, Lcom/reandroid/dex/common/DefIndex;->getDefinitionIndex()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 80
    iput-object p1, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinition:Lcom/reandroid/dex/common/DefIndex;

    :cond_1
    return-void
.end method

.method public matchesDefinition(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 203
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public matchesValue(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 206
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValueKey()Lcom/reandroid/dex/key/AnnotationsKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/DirectoryEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "TDEFINITION;TVA",
            "LUE;",
            ">;)V"
        }
    .end annotation

    if-ne p1, p0, :cond_0

    return-void

    .line 223
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinitionKey(Lcom/reandroid/dex/key/Key;)V

    .line 224
    invoke-virtual {p1}, Lcom/reandroid/dex/data/DirectoryEntry;->getValueKey()Lcom/reandroid/dex/key/AnnotationsKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/DexBlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 157
    invoke-direct {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->pullItem()V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinition()Lcom/reandroid/dex/common/DefIndex;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 175
    invoke-interface {v0}, Lcom/reandroid/dex/common/DefIndex;->getDefinitionIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinitionIndexValue(I)V

    .line 177
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->refreshValue()V

    return-void
.end method

.method public set(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/AnnotationsList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;TVA",
            "LUE;",
            ")V"
        }
    .end annotation

    .line 140
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinition(Lcom/reandroid/dex/common/DefIndex;)V

    .line 141
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/data/AnnotationsList;)V

    return-void
.end method

.method public set(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;",
            "Lcom/reandroid/dex/key/Key;",
            ")V"
        }
    .end annotation

    .line 144
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinition(Lcom/reandroid/dex/common/DefIndex;)V

    .line 145
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setDefinition(Lcom/reandroid/dex/common/DefIndex;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDEFINITION;)V"
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinition:Lcom/reandroid/dex/common/DefIndex;

    if-eqz p1, :cond_0

    .line 87
    invoke-interface {p1}, Lcom/reandroid/dex/common/DefIndex;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 89
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setDefinitionKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setDefinitionIndexValue(I)V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionIndexValue()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->putInteger([BII)V

    return-void
.end method

.method public setDefinitionKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mDefinitionKey:Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/data/AnnotationsList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVA",
            "LUE;",
            ")V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/reandroid/dex/data/DirectoryEntry;->mValue:Lcom/reandroid/dex/data/AnnotationsList;

    if-eqz p1, :cond_0

    .line 112
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationsList;->getOffset()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 114
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setValueOffset(I)V

    .line 115
    invoke-direct {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->updateUsage()V

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/AnnotationsList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->setValue(Lcom/reandroid/dex/data/AnnotationsList;)V

    return-void
.end method

.method public setValueOffset(I)V
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x4

    invoke-static {p0, v0, p1}, Lcom/reandroid/dex/data/DirectoryEntry;->putInteger([BII)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinition()Lcom/reandroid/dex/common/DefIndex;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 251
    invoke-interface {v1}, Lcom/reandroid/dex/common/DefIndex;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 253
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getDefinitionIndexValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 255
    :goto_0
    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValue()Lcom/reandroid/dex/data/AnnotationsList;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 258
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 260
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryEntry;->getValueOffset()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_1
    const/16 p0, 0x29

    .line 262
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 263
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
