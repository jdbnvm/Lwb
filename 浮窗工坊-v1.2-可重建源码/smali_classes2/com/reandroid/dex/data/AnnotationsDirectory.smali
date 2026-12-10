.class public Lcom/reandroid/dex/data/AnnotationsDirectory;
.super Lcom/reandroid/dex/data/DataItem;
.source "AnnotationsDirectory.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/AnnotationsDirectory$Header;
    }
.end annotation


# static fields
.field private static final CREATOR_FIELDS:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "Lcom/reandroid/dex/data/FieldDef;",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final CREATOR_METHODS:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "Lcom/reandroid/dex/data/MethodDef;",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final CREATOR_PARAMS:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/DirectoryEntry<",
            "Lcom/reandroid/dex/data/MethodDef;",
            "Lcom/reandroid/dex/data/AnnotationGroup;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/data/DirectoryMap<",
            "Lcom/reandroid/dex/data/FieldDef;",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;"
        }
    .end annotation
.end field

.field private final header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

.field private final mKey:Lcom/reandroid/dex/key/DataKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/key/DataKey<",
            "Lcom/reandroid/dex/data/AnnotationsDirectory;",
            ">;"
        }
    .end annotation
.end field

.field private final methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/data/DirectoryMap<",
            "Lcom/reandroid/dex/data/MethodDef;",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;"
        }
    .end annotation
.end field

.field private final parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/data/DirectoryMap<",
            "Lcom/reandroid/dex/data/MethodDef;",
            "Lcom/reandroid/dex/data/AnnotationGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 451
    new-instance v0, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/AnnotationsDirectory;->CREATOR_FIELDS:Lcom/reandroid/arsc/base/Creator;

    .line 453
    new-instance v0, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda3;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/AnnotationsDirectory;->CREATOR_METHODS:Lcom/reandroid/arsc/base/Creator;

    .line 455
    new-instance v0, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda4;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/AnnotationsDirectory;->CREATOR_PARAMS:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v0, 0x4

    .line 57
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 58
    new-instance v0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    .line 60
    new-instance v1, Lcom/reandroid/dex/data/DirectoryMap;

    iget-object v2, v0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->fieldCount:Lcom/reandroid/arsc/item/IndirectInteger;

    sget-object v3, Lcom/reandroid/dex/data/AnnotationsDirectory;->CREATOR_FIELDS:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v1, v2, v3}, Lcom/reandroid/dex/data/DirectoryMap;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    iput-object v1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 61
    new-instance v2, Lcom/reandroid/dex/data/DirectoryMap;

    iget-object v3, v0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->methodCount:Lcom/reandroid/arsc/item/IndirectInteger;

    sget-object v4, Lcom/reandroid/dex/data/AnnotationsDirectory;->CREATOR_METHODS:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/data/DirectoryMap;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    iput-object v2, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 62
    new-instance v3, Lcom/reandroid/dex/data/DirectoryMap;

    iget-object v4, v0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->parameterCount:Lcom/reandroid/arsc/item/IndirectInteger;

    sget-object v5, Lcom/reandroid/dex/data/AnnotationsDirectory;->CREATOR_PARAMS:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v3, v4, v5}, Lcom/reandroid/dex/data/DirectoryMap;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    iput-object v3, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 64
    new-instance v4, Lcom/reandroid/dex/key/DataKey;

    invoke-direct {v4, p0}, Lcom/reandroid/dex/key/DataKey;-><init>(Lcom/reandroid/dex/data/DataItem;)V

    iput-object v4, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->mKey:Lcom/reandroid/dex/key/DataKey;

    const/4 v4, 0x0

    .line 66
    invoke-virtual {p0, v4, v0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 68
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 69
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 70
    invoke-virtual {p0, v0, v3}, Lcom/reandroid/dex/data/AnnotationsDirectory;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getAnnotationItem(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;
    .locals 2

    .line 185
    instance-of v0, p1, Lcom/reandroid/dex/id/ClassId;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 186
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationSet;

    if-eqz p0, :cond_0

    .line 188
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/AnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v1

    .line 193
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/data/FieldDef;

    if-eqz v0, :cond_2

    .line 194
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getValues(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 195
    :cond_2
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodDef;

    if-eqz v0, :cond_3

    .line 196
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getValues(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 197
    :cond_3
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodParameterDef;

    if-eqz v0, :cond_4

    .line 198
    check-cast p1, Lcom/reandroid/dex/data/MethodParameterDef;

    .line 199
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result v0

    .line 200
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 201
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getValues(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda1;-><init>(I)V

    .line 200
    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 204
    :cond_4
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    .line 206
    :cond_5
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 207
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/AnnotationSet;

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p1

    if-eqz p1, :cond_5

    return-object p1

    :cond_6
    return-object v1
.end method

.method static synthetic lambda$getAnnotationItem$0(ILcom/reandroid/dex/data/AnnotationGroup;)Lcom/reandroid/dex/data/AnnotationSet;
    .locals 0

    .line 202
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/AnnotationGroup;->getItem(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationSet;

    return-object p0
.end method

.method static synthetic lambda$getParameter$1(ILcom/reandroid/dex/data/AnnotationGroup;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 218
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/AnnotationGroup;->getItemKey(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$static$2()Lcom/reandroid/dex/data/DirectoryEntry;
    .locals 2

    .line 452
    new-instance v0, Lcom/reandroid/dex/data/DirectoryEntry;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/DirectoryEntry;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method static synthetic lambda$static$3()Lcom/reandroid/dex/data/DirectoryEntry;
    .locals 2

    .line 454
    new-instance v0, Lcom/reandroid/dex/data/DirectoryEntry;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/DirectoryEntry;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method static synthetic lambda$static$4()Lcom/reandroid/dex/data/DirectoryEntry;
    .locals 2

    .line 456
    new-instance v0, Lcom/reandroid/dex/data/DirectoryEntry;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/DirectoryEntry;-><init>(Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method


# virtual methods
.method public clear(Lcom/reandroid/dex/common/DefIndex;)V
    .locals 1

    .line 120
    instance-of v0, p1, Lcom/reandroid/dex/id/ClassId;

    if-eqz v0, :cond_0

    .line 121
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 122
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/data/FieldDef;

    if-eqz v0, :cond_1

    .line 123
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->remove(Lcom/reandroid/dex/common/DefIndex;)V

    return-void

    .line 124
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodDef;

    if-eqz v0, :cond_2

    .line 125
    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    .line 126
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->remove(Lcom/reandroid/dex/common/DefIndex;)V

    .line 127
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->remove(Lcom/reandroid/dex/common/DefIndex;)V

    :cond_2
    return-void
.end method

.method public contains(Lcom/reandroid/dex/common/DefIndex;)Z
    .locals 3

    .line 241
    instance-of v0, p1, Lcom/reandroid/dex/id/ClassId;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 242
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationSet;

    if-eqz p0, :cond_0

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    return v1

    :cond_0
    return v2

    .line 245
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/data/FieldDef;

    if-eqz v0, :cond_2

    .line 246
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    return p0

    .line 247
    :cond_2
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodDef;

    if-eqz v0, :cond_3

    .line 248
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    return p0

    .line 249
    :cond_3
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodParameterDef;

    if-eqz v0, :cond_5

    .line 250
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/data/MethodParameterDef;

    .line 251
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 250
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/DirectoryMap;->getValues(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    .line 252
    invoke-interface {p1}, Lcom/reandroid/dex/common/DefIndex;->getDefinitionIndex()I

    move-result p1

    .line 253
    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 254
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationGroup;

    .line 255
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/AnnotationGroup;->isEmptyAt(I)Z

    move-result v0

    if-nez v0, :cond_4

    return v1

    :cond_5
    return v2
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    .line 286
    iget-object p1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DirectoryMap;->editInternal()V

    .line 287
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->editInternal()V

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

    .line 348
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 351
    check-cast p1, Lcom/reandroid/dex/data/AnnotationsDirectory;

    .line 352
    iget-object v2, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object v3, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    iget-object v3, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 353
    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    iget-object v3, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 354
    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    iget-object p1, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 355
    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public get(Lcom/reandroid/dex/common/DefIndex;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 131
    instance-of v0, p1, Lcom/reandroid/dex/id/ClassId;

    if-eqz v0, :cond_1

    .line 132
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    if-nez p0, :cond_0

    .line 134
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    :cond_0
    return-object p0

    .line 139
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/data/FieldDef;

    if-eqz v0, :cond_2

    .line 140
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getValueKeys(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 141
    :cond_2
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodDef;

    if-eqz v0, :cond_3

    .line 142
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getValueKeys(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    .line 143
    :cond_3
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodParameterDef;

    if-eqz v0, :cond_4

    .line 144
    check-cast p1, Lcom/reandroid/dex/data/MethodParameterDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getParameter(Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 146
    :cond_4
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    .line 148
    :goto_0
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->combine(Ljava/util/Iterator;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotation(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 168
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotationItem(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 175
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotationItem(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 177
    invoke-virtual {p0, p3}, Lcom/reandroid/dex/data/AnnotationItem;->get(Ljava/lang/String;)Lcom/reandroid/dex/data/AnnotationElement;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/DataKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/DataKey<",
            "Lcom/reandroid/dex/data/AnnotationsDirectory;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->mKey:Lcom/reandroid/dex/key/DataKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getKey()Lcom/reandroid/dex/key/DataKey;

    move-result-object p0

    return-object p0
.end method

.method public getParameter(Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 215
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result v0

    .line 216
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 217
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getValues(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda0;-><init>(I)V

    .line 216
    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->combine(Ljava/util/Iterator;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getParameters(Lcom/reandroid/dex/data/MethodDef;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    .line 228
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 229
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->getValues(Lcom/reandroid/dex/common/DefIndex;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lcom/reandroid/dex/data/AnnotationsDirectory$$ExternalSyntheticLambda5;-><init>()V

    .line 228
    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->combine(Ljava/util/Iterator;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationsDirectory;",
            ">;"
        }
    .end annotation

    .line 86
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_DIRECTORY:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 361
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 362
    iget-object v2, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v2}, Lcom/reandroid/dex/data/DirectoryMap;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 363
    iget-object v2, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v2}, Lcom/reandroid/dex/data/DirectoryMap;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 364
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isBlank()Z
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object v0, v0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationSet;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DirectoryMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DirectoryMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public link(Lcom/reandroid/dex/data/Def;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)V"
        }
    .end annotation

    .line 111
    instance-of v0, p1, Lcom/reandroid/dex/data/FieldDef;

    if-eqz v0, :cond_0

    .line 112
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->link(Lcom/reandroid/dex/common/DefIndex;)V

    return-void

    .line 113
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodDef;

    if-eqz v0, :cond_1

    .line 114
    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    .line 115
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->link(Lcom/reandroid/dex/common/DefIndex;)V

    .line 116
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->link(Lcom/reandroid/dex/common/DefIndex;)V

    :cond_1
    return-void
.end method

.method public merge(Lcom/reandroid/dex/data/AnnotationsDirectory;)V
    .locals 2

    if-ne p1, p0, :cond_0

    return-void

    .line 337
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object v1, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->merge(Lcom/reandroid/dex/data/AnnotationsDirectory$Header;)V

    .line 338
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    iget-object v1, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/DirectoryMap;->merge(Lcom/reandroid/dex/data/DirectoryMap;)V

    .line 339
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    iget-object v1, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/DirectoryMap;->merge(Lcom/reandroid/dex/data/DirectoryMap;)V

    .line 340
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    iget-object p1, p1, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->merge(Lcom/reandroid/dex/data/DirectoryMap;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->refresh()V

    .line 330
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onPreRefresh()V

    return-void
.end method

.method public put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 151
    invoke-virtual {p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p2, 0x0

    .line 154
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/id/ClassId;

    if-eqz v0, :cond_1

    .line 155
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 156
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/data/FieldDef;

    if-eqz v0, :cond_2

    .line 157
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/DirectoryMap;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 158
    :cond_2
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodDef;

    if-eqz v0, :cond_3

    .line 159
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/DirectoryMap;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 160
    :cond_3
    instance-of v0, p1, Lcom/reandroid/dex/data/MethodParameterDef;

    if-eqz v0, :cond_4

    .line 161
    check-cast p1, Lcom/reandroid/dex/data/MethodParameterDef;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->setParameter(Lcom/reandroid/dex/data/MethodParameterDef;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    :cond_4
    return-void
.end method

.method public remove(Lcom/reandroid/dex/common/DefIndex;)V
    .locals 1

    const/4 v0, 0x0

    .line 165
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 265
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object v0, v0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationSet;

    if-eqz v0, :cond_0

    .line 267
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DirectoryMap;->getValues()Ljava/util/Iterator;

    move-result-object v0

    .line 270
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 271
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/AnnotationSet;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    .line 273
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DirectoryMap;->getValues()Ljava/util/Iterator;

    move-result-object v0

    .line 274
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 275
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/AnnotationSet;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/data/AnnotationSet;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_1

    .line 277
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->getValues()Ljava/util/Iterator;

    move-result-object p0

    .line 278
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 279
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationGroup;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/data/AnnotationGroup;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 80
    check-cast p1, Lcom/reandroid/dex/key/DataKey;

    .line 81
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/AnnotationsDirectory;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->merge(Lcom/reandroid/dex/data/AnnotationsDirectory;)V

    return-void
.end method

.method public setParameter(Lcom/reandroid/dex/data/MethodParameterDef;Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 2

    .line 222
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 223
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getParameters(Lcom/reandroid/dex/data/MethodDef;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object v1

    .line 224
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p1

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->set(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p1

    .line 221
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->setParameters(Lcom/reandroid/dex/data/MethodDef;Lcom/reandroid/dex/key/AnnotationGroupKey;)V

    return-void
.end method

.method public setParameters(Lcom/reandroid/dex/data/MethodDef;Lcom/reandroid/dex/key/AnnotationGroupKey;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 233
    invoke-virtual {p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->isBlank()Z

    move-result v0

    if-nez v0, :cond_0

    .line 236
    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodDef;->getParametersCount()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->setParametersCount(I)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 238
    :goto_0
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/DirectoryMap;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public sortFields()V
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->sort()Z

    return-void
.end method

.method public sortMethods()V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/DirectoryMap;->sort()Z

    .line 108
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DirectoryMap;->sort()Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 370
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fields="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", methods="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", parameters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 291
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->header:Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    iget-object v0, v0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/AnnotationSet;

    if-nez v0, :cond_0

    .line 294
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object v0

    goto :goto_0

    .line 296
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/AnnotationSet;->usedIds()Ljava/util/Iterator;

    move-result-object v0

    .line 298
    :goto_0
    new-instance v1, Lcom/reandroid/dex/data/AnnotationsDirectory$1;

    iget-object v2, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->fieldsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 299
    invoke-virtual {v2}, Lcom/reandroid/dex/data/DirectoryMap;->getValues()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/reandroid/dex/data/AnnotationsDirectory$1;-><init>(Lcom/reandroid/dex/data/AnnotationsDirectory;Ljava/util/Iterator;)V

    .line 305
    new-instance v2, Lcom/reandroid/dex/data/AnnotationsDirectory$2;

    iget-object v3, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->methodsAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 306
    invoke-virtual {v3}, Lcom/reandroid/dex/data/DirectoryMap;->getValues()Ljava/util/Iterator;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/reandroid/dex/data/AnnotationsDirectory$2;-><init>(Lcom/reandroid/dex/data/AnnotationsDirectory;Ljava/util/Iterator;)V

    .line 312
    new-instance v3, Lcom/reandroid/dex/data/AnnotationsDirectory$3;

    iget-object v4, p0, Lcom/reandroid/dex/data/AnnotationsDirectory;->parametersAnnotationMap:Lcom/reandroid/dex/data/DirectoryMap;

    .line 313
    invoke-virtual {v4}, Lcom/reandroid/dex/data/DirectoryMap;->getValues()Ljava/util/Iterator;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Lcom/reandroid/dex/data/AnnotationsDirectory$3;-><init>(Lcom/reandroid/dex/data/AnnotationsDirectory;Ljava/util/Iterator;)V

    .line 319
    invoke-static {v0, v1, v2, v3}, Lcom/reandroid/utils/collection/CombiningIterator;->four(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
