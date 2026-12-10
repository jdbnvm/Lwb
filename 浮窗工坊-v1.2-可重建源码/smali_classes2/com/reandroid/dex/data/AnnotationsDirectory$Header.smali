.class Lcom/reandroid/dex/data/AnnotationsDirectory$Header;
.super Lcom/reandroid/dex/common/SectionItem;
.source "AnnotationsDirectory.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/AnnotationsDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Header"
.end annotation


# instance fields
.field final classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/DataItemIndirectReference<",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;"
        }
    .end annotation
.end field

.field final fieldCount:Lcom/reandroid/arsc/item/IndirectInteger;

.field final methodCount:Lcom/reandroid/arsc/item/IndirectInteger;

.field final parameterCount:Lcom/reandroid/arsc/item/IndirectInteger;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/16 v0, 0x10

    .line 384
    invoke-direct {p0, v0}, Lcom/reandroid/dex/common/SectionItem;-><init>(I)V

    .line 386
    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    const/4 v2, 0x0

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    .line 388
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->fieldCount:Lcom/reandroid/arsc/item/IndirectInteger;

    .line 389
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->methodCount:Lcom/reandroid/arsc/item/IndirectInteger;

    .line 390
    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/16 v1, 0xc

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->parameterCount:Lcom/reandroid/arsc/item/IndirectInteger;

    return-void
.end method

.method private cacheItems()V
    .locals 1

    .line 405
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    .line 406
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 421
    iget-object p1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 429
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 432
    check-cast p1, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;

    .line 433
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    iget-object p1, p1, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 438
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->get()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->fieldCount:Lcom/reandroid/arsc/item/IndirectInteger;

    .line 395
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->methodCount:Lcom/reandroid/arsc/item/IndirectInteger;

    .line 396
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->parameterCount:Lcom/reandroid/arsc/item/IndirectInteger;

    .line 397
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/AnnotationsDirectory$Header;)V
    .locals 0

    .line 416
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    iget-object p1, p1, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    invoke-super {p0, p1}, Lcom/reandroid/dex/common/SectionItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 402
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->cacheItems()V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    .line 412
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "class="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->classAnnotation:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fields="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->fieldCount:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", methods="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->methodCount:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", parameters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$Header;->parameterCount:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
