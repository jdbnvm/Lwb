.class public Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;
.super Ljava/lang/Object;
.source "TypeNameRefactor.java"


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final apkModule:Lcom/reandroid/apk/ApkModule;

.field private mTypeStrings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/reandroid/arsc/item/TypeString;",
            ">;"
        }
    .end annotation
.end field

.field private final refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;


# direct methods
.method public constructor <init>(Lcom/reandroid/apk/ApkModule;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    .line 50
    new-instance p1, Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-direct {p1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    return-void
.end method

.method private addRefactored(ILjava/lang/String;)V
    .locals 0

    .line 586
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->add(ILjava/lang/String;)V

    return-void
.end method

.method private checkAnim(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z
    .locals 4

    .line 276
    const-string v0, "anim"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 279
    :cond_0
    const-string v1, "animator"

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 282
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-nez p1, :cond_2

    return v2

    .line 286
    :cond_2
    const-string v1, "alpha"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    const v1, 0x10101ca

    .line 290
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-nez p1, :cond_4

    return v2

    .line 293
    :cond_4
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private checkAnimator(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z
    .locals 4

    .line 328
    const-string v0, "animator"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 331
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-nez p1, :cond_1

    return v2

    .line 335
    :cond_1
    const-string v1, "selector"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 340
    :cond_2
    const-string v1, "item"

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    .line 341
    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 342
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const v3, 0x101009e

    .line 343
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 344
    const-string v3, "objectAnimator"

    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 353
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0

    :cond_4
    return v2
.end method

.method private checkArray(Lcom/reandroid/arsc/value/ResTableMapEntry;)Z
    .locals 4

    .line 141
    const-string v0, "array"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 144
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v1

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1

    return v2

    .line 147
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/array/ArrayBag;->isArray(Lcom/reandroid/arsc/value/Entry;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 150
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p1

    .line 151
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    const/4 p0, 0x1

    return p0
.end method

.method private checkAttr(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 2

    .line 397
    const-string v0, "attr"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 400
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private checkBag(Lcom/reandroid/arsc/model/ResourceEntry;)Z
    .locals 4

    .line 118
    const-string v0, "style"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const-string v0, "attr"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    .line 122
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p1

    move v2, v1

    .line 123
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 124
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/Entry;

    .line 125
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    .line 129
    :cond_0
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/ResTableMapEntry;

    .line 130
    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkPlurals(Lcom/reandroid/arsc/value/ResTableMapEntry;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v0

    .line 133
    :cond_1
    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkArray(Lcom/reandroid/arsc/value/ResTableMapEntry;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v0

    :cond_2
    move v2, v0

    goto :goto_0

    :cond_3
    return v2

    :cond_4
    return v1
.end method

.method private checkBool(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 2

    .line 422
    const-string v0, "bool"

    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->BOOL:Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-direct {p0, v0, p1, v1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkWithAndroidAttribute(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Lcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p0

    return p0
.end method

.method private checkColor(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 4

    .line 404
    const-string v0, "color"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 407
    :cond_0
    const-string v1, "drawable"

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    :cond_1
    const v1, 0x1010098

    .line 411
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v3

    if-eq v3, v1, :cond_2

    return v2

    .line 415
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_3

    return v3

    .line 418
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    return v3
.end method

.method private checkDimen(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 4

    .line 450
    const-string v0, "dimen"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 455
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    const v3, 0x10100f4

    if-eq v1, v3, :cond_1

    const v3, 0x10100f5

    if-eq v1, v3, :cond_1

    return v2

    .line 459
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_2

    return v3

    .line 462
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    return v3
.end method

.method private checkDrawable(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z
    .locals 5

    .line 357
    const-string v0, "drawable"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 360
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-nez p1, :cond_1

    return v2

    .line 364
    :cond_1
    const-string v1, "vector"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 369
    :cond_2
    const-string v1, "path"

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    move v1, v2

    .line 370
    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 371
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const v4, 0x1010405

    .line 372
    invoke-virtual {v3, v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v3

    if-eqz v3, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    if-nez v1, :cond_5

    return v2

    .line 379
    :cond_5
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private checkEntryGroup(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 1

    .line 108
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v0

    .line 109
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 112
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkBag(Lcom/reandroid/arsc/model/ResourceEntry;)Z

    return-void
.end method

.method private checkId(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 4

    .line 467
    const-string v0, "id"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 470
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_id:I

    if-eq v1, v3, :cond_1

    return v2

    .line 473
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_2

    return v3

    .line 476
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    return v3
.end method

.method private checkInteger(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 2

    .line 426
    const-string v0, "integer"

    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-direct {p0, v0, p1, v1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkWithAndroidAttribute(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Lcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p0

    return p0
.end method

.method private checkInterpolator(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z
    .locals 3

    .line 261
    const-string v0, "interpolator"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 264
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-nez p1, :cond_1

    return v2

    .line 268
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p1

    .line 269
    const-string v1, "pathInterpolator"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "linearInterpolator"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    .line 272
    :cond_2
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private checkLayout(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z
    .locals 3

    .line 383
    const-string v0, "layout"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 386
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-nez p1, :cond_1

    return v2

    .line 390
    :cond_1
    const-string v1, "LinearLayout"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    .line 393
    :cond_2
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private checkMenu(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z
    .locals 3

    .line 311
    const-string v0, "menu"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 314
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-nez p1, :cond_1

    return v2

    .line 318
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 321
    :cond_2
    const-string v1, "item"

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    .line 324
    :cond_3
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private checkPlurals(Lcom/reandroid/arsc/value/ResTableMapEntry;)Z
    .locals 4

    .line 156
    const-string v0, "plurals"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 159
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-virtual {v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v1

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1

    return v2

    .line 162
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->isPlurals(Lcom/reandroid/arsc/value/Entry;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 165
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p1

    .line 166
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    const/4 p0, 0x1

    return p0
.end method

.method private checkString(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 4

    .line 495
    const-string v0, "string"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 498
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_label:I

    if-eq v1, v3, :cond_1

    return v2

    .line 501
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_2

    return v3

    .line 504
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    return v3
.end method

.method private checkStyle(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 4

    .line 481
    const-string v0, "style"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 484
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v1

    sget v3, Lcom/reandroid/app/AndroidManifest;->ID_theme:I

    if-eq v1, v3, :cond_1

    return v2

    .line 487
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_2

    return v3

    .line 490
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    return v3
.end method

.method private checkWithAndroidAttribute(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Lcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 5

    .line 432
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 435
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 439
    :cond_1
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v2

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v4, 0x1

    if-eq v2, v3, :cond_2

    return v4

    .line 442
    :cond_2
    invoke-direct {p0, v0, p3}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isEqualAndroidAttributeType(ILcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p3

    if-nez p3, :cond_3

    return v1

    .line 445
    :cond_3
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p2

    invoke-direct {p0, p2, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    return v4
.end method

.method private checkXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z
    .locals 3

    .line 297
    const-string v0, "xml"

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredName(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 300
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-nez p1, :cond_1

    return v2

    .line 304
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isXml(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    .line 307
    :cond_2
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->rename(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private getTypeString(I)Lcom/reandroid/arsc/item/TypeString;
    .locals 1

    .line 598
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->mTypeStrings:Ljava/util/Map;

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/TypeString;

    return-object p0
.end method

.method private hasRefactoredId(I)Z
    .locals 0

    .line 595
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->contains(I)Z

    move-result p0

    return p0
.end method

.method private hasRefactoredName(Ljava/lang/String;)Z
    .locals 0

    .line 592
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->contains(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isEqualAndroidAttributeType(ILcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 1

    .line 558
    invoke-static {}, Lcom/reandroid/apk/AndroidFrameworks;->getCurrent()Lcom/reandroid/apk/FrameworkApk;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 562
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/FrameworkApk;->getTableBlock()Lcom/reandroid/arsc/model/FrameworkTable;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 566
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/FrameworkTable;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-nez p0, :cond_2

    return v0

    .line 570
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 571
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 575
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/array/ResValueMapArray;

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->create(Lcom/reandroid/arsc/array/ResValueMapArray;)Lcom/reandroid/arsc/value/attribute/AttributeBag;

    move-result-object p0

    if-nez p0, :cond_3

    return v0

    .line 579
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isFlag()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isEnum()Z

    move-result p1

    if-nez p1, :cond_4

    .line 582
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    .line 583
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isEqualType(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p0

    return p0

    :cond_4
    return v0
.end method

.method private isFinished()Z
    .locals 0

    .line 589
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->mTypeStrings:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isPaths(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 3

    .line 524
    const-string p0, "paths"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 527
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElements()Ljava/util/Iterator;

    move-result-object p0

    .line 528
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 529
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 530
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object p1

    .line 531
    const-string v1, "files-path"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    const-string v1, "cache-path"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 534
    const-string v1, "external-path"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "root-path"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 537
    const-string v1, "external-files-path"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "external-cache-path"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_2
    return v2

    :cond_3
    return v0
.end method

.method private isPreferenceScreen(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 1

    .line 517
    const-string p0, "PreferenceScreen"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 520
    :cond_0
    const-string p0, "PreferenceCategory"

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, "CheckBoxPreference"

    .line 521
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private isXml(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z
    .locals 2

    .line 508
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isPaths(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 511
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isPreferenceScreen(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private loadTypeStrings(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 5

    .line 183
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->mTypeStrings:Ljava/util/Map;

    .line 184
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 185
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    .line 186
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/TypeStringPool;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/TypeString;

    shl-int/lit8 v3, v1, 0x18

    .line 187
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/TypeString;->getId()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    .line 188
    iget-object v4, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->mTypeStrings:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method

.method private logFinished()V
    .locals 6

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Finished type rename="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-virtual {v1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->count()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 71
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-virtual {v1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->count()I

    move-result v1

    const-string v2, "\n"

    if-lez v1, :cond_0

    .line 72
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    iget-object v1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-virtual {v1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->toXMLDocument()Lcom/reandroid/xml/XMLDocument;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object v1

    .line 74
    const-string v3, "renamed"

    invoke-virtual {v1, v3}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;)V

    .line 75
    iget-object v3, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->refactoredTypeMap:Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-virtual {v3}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->count()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "count"

    invoke-virtual {v1, v4, v3}, Lcom/reandroid/xml/XMLElement;->setAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    .line 76
    invoke-virtual {v1}, Lcom/reandroid/xml/XMLElement;->getDebugText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    :cond_0
    new-instance v1, Lcom/reandroid/apkeditor/refactor/TypeNameMap;

    invoke-direct {v1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;-><init>()V

    .line 79
    iget-object v3, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->mTypeStrings:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 80
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/item/TypeString;

    invoke-virtual {v4}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->add(ILjava/lang/String;)V

    goto :goto_0

    .line 82
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->count()I

    move-result v3

    if-lez v3, :cond_2

    .line 83
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {v1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->toXMLDocument()Lcom/reandroid/xml/XMLDocument;

    move-result-object v1

    .line 85
    invoke-virtual {v1}, Lcom/reandroid/xml/XMLDocument;->getDocumentElement()Lcom/reandroid/xml/XMLElement;

    move-result-object v2

    .line 86
    const-string v3, "remain"

    invoke-virtual {v2, v3}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;)V

    .line 87
    invoke-virtual {v1}, Lcom/reandroid/xml/XMLDocument;->getDebugText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->logMessage(Ljava/lang/String;)V

    return-void
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    .line 604
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 606
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logVerbose(Ljava/lang/String;)V
    .locals 0

    .line 610
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 612
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logVerbose(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private removeTypeString(I)V
    .locals 1

    .line 601
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->mTypeStrings:Ljava/util/Map;

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private rename(ILjava/lang/String;)Z
    .locals 3

    .line 544
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->getTypeString(I)Lcom/reandroid/arsc/item/TypeString;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 548
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->removeTypeString(I)V

    .line 549
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->addRefactored(ILjava/lang/String;)V

    .line 550
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    return v1

    .line 553
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Renamed: \'"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\' --> \'"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\'"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->logMessage(Ljava/lang/String;)V

    .line 554
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/item/TypeString;->set(Ljava/lang/String;)V

    return v1
.end method

.method private scanAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Z)V
    .locals 1

    if-eqz p2, :cond_0

    .line 233
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkString(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result p2

    if-nez p2, :cond_5

    .line 235
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkStyle(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    return-void

    .line 239
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkAttr(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result p2

    .line 240
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredId(I)Z

    move-result v0

    if-nez v0, :cond_5

    if-nez p2, :cond_1

    .line 244
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkId(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result p2

    :cond_1
    if-nez p2, :cond_2

    .line 247
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkDimen(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result p2

    :cond_2
    if-nez p2, :cond_3

    .line 250
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkInteger(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result p2

    :cond_3
    if-nez p2, :cond_4

    .line 253
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkColor(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result p2

    :cond_4
    if-nez p2, :cond_5

    .line 256
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkBool(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    :cond_5
    return-void
.end method

.method private scanPackageEntries(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 1

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResources()Ljava/util/Iterator;

    move-result-object p1

    .line 102
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 103
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 104
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkEntryGroup(Lcom/reandroid/arsc/model/ResourceEntry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanResFiles()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    const-string v0, "Refactoring from resource files ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->logMessage(Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    .line 172
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isFinished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 175
    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 176
    new-instance v2, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 177
    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->readBytes(Ljava/io/InputStream;)V

    .line 178
    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v1

    invoke-direct {p0, v2, v1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->scanXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private scanTableEntries(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 2

    .line 92
    const-string v0, "Refactoring from TableBlock ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->logMessage(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 94
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isFinished()Z

    move-result v1

    if-nez v1, :cond_0

    .line 97
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->scanPackageEntries(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)V
    .locals 2

    .line 193
    instance-of v0, p1, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    .line 194
    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->hasRefactoredId(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 196
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkLayout(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 200
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkDrawable(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 204
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkAnimator(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 208
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkMenu(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 212
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 216
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkAnim(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 220
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->checkInterpolator(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)Z

    move-result p2

    if-nez p2, :cond_1

    .line 225
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->recursiveAttributes()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 226
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 227
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->scanAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;Z)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public refactor()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    const-string v0, "Refactoring types ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->logMessage(Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->loadTypeStrings(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 58
    const-string v0, "Refactoring from AndroidManifest ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->logMessage(Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    const/4 v1, 0x0

    .line 60
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->scanXml(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;I)V

    .line 61
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->scanResFiles()V

    .line 62
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkModule:Lcom/reandroid/apk/ApkModule;

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->scanTableEntries(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 65
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->logFinished()V

    return-void
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameRefactor;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
