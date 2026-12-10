.class public Lcom/reandroid/dex/model/DexIntegerVisitor;
.super Lcom/reandroid/utils/collection/CombiningIterator;
.source "DexIntegerVisitor.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/CombiningIterator<",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 1

    .line 33
    invoke-static {p1}, Lcom/reandroid/dex/model/DexIntegerVisitor;->getEncodedArrayReferences(Lcom/reandroid/dex/model/DexClassRepository;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1}, Lcom/reandroid/dex/model/DexIntegerVisitor;->getCodeItemReferences(Lcom/reandroid/dex/model/DexClassRepository;)Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-void
.end method

.method private static getCodeItemReferences(Lcom/reandroid/dex/model/DexClassRepository;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 47
    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor$2;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    .line 48
    invoke-interface {p0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor$2;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method private static getEncodedArrayReferences(Lcom/reandroid/dex/model/DexClassRepository;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 37
    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor$1;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;

    .line 38
    invoke-interface {p0, v1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor$1;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method private static iterator(Lcom/reandroid/dex/data/AnnotationItem;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/AnnotationItem;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 102
    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor$6;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor$6;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method static iterator(Lcom/reandroid/dex/data/CodeItem;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/CodeItem;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 58
    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor$3;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor$3;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method static iterator(Lcom/reandroid/dex/data/EncodedArray;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/EncodedArray;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 76
    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor$4;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor$4;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method static iterator(Lcom/reandroid/dex/ins/Ins;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Ins;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 67
    instance-of v0, p0, Lcom/reandroid/dex/ins/ConstNumber;

    if-eqz v0, :cond_0

    .line 68
    check-cast p0, Lcom/reandroid/dex/ins/ConstNumber;

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 69
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/ins/PayloadData;

    if-eqz v0, :cond_1

    .line 70
    check-cast p0, Lcom/reandroid/dex/ins/PayloadData;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/PayloadData;->getReferences()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 72
    :cond_1
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method private static iterator(Lcom/reandroid/dex/value/ArrayValue;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/ArrayValue;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/reandroid/dex/model/DexIntegerVisitor$5;

    invoke-virtual {p0}, Lcom/reandroid/dex/value/ArrayValue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/DexIntegerVisitor$5;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method static iterator(Lcom/reandroid/dex/value/DexValueBlock;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 84
    instance-of v0, p0, Lcom/reandroid/dex/value/IntValue;

    if-eqz v0, :cond_0

    .line 85
    check-cast p0, Lcom/reandroid/dex/value/IntValue;

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 86
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/value/ArrayValue;

    if-eqz v0, :cond_1

    .line 87
    check-cast p0, Lcom/reandroid/dex/value/ArrayValue;

    invoke-static {p0}, Lcom/reandroid/dex/model/DexIntegerVisitor;->iterator(Lcom/reandroid/dex/value/ArrayValue;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 88
    :cond_1
    instance-of v0, p0, Lcom/reandroid/dex/value/AnnotationValue;

    if-eqz v0, :cond_2

    .line 89
    check-cast p0, Lcom/reandroid/dex/value/AnnotationValue;

    invoke-virtual {p0}, Lcom/reandroid/dex/value/AnnotationValue;->get()Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/DexIntegerVisitor;->iterator(Lcom/reandroid/dex/data/AnnotationItem;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 91
    :cond_2
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method
