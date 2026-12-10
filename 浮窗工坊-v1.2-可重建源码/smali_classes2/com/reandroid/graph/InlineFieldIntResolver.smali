.class public Lcom/reandroid/graph/InlineFieldIntResolver;
.super Lcom/reandroid/graph/BaseDexClassProcessor;
.source "InlineFieldIntResolver.java"


# instance fields
.field private mResolvedCount:I

.field private final resourceIdChecker:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 1

    .line 43
    invoke-static {}, Lcom/reandroid/graph/InlineFieldIntResolver;->createDefaultChecker()Ljava/util/function/Predicate;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/graph/InlineFieldIntResolver;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 40
    invoke-static {p2}, Lcom/reandroid/graph/InlineFieldIntResolver;->createChecker(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/function/Predicate;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/graph/InlineFieldIntResolver;-><init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lcom/reandroid/graph/BaseDexClassProcessor;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 37
    iput-object p2, p0, Lcom/reandroid/graph/InlineFieldIntResolver;->resourceIdChecker:Ljava/util/function/Predicate;

    return-void
.end method

.method private static createChecker(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ")",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 116
    new-instance v0, Lcom/reandroid/graph/InlineFieldIntResolver$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/reandroid/graph/InlineFieldIntResolver$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    return-object v0
.end method

.method private static createDefaultChecker()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 123
    new-instance v0, Lcom/reandroid/graph/InlineFieldIntResolver$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/graph/InlineFieldIntResolver$$ExternalSyntheticLambda0;-><init>()V

    return-object v0
.end method

.method private getValueFromStaticField(Lcom/reandroid/dex/model/DexInstruction;)Lcom/reandroid/dex/key/Key;
    .locals 2

    .line 76
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->SGET:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 79
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    .line 80
    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    .line 83
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->findDeclaration()Lcom/reandroid/dex/model/DexDeclaration;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexField;

    if-nez p0, :cond_2

    return-object v0

    .line 87
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$createChecker$0(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/Integer;)Z
    .locals 1

    .line 117
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 118
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private reset()V
    .locals 1

    const/4 v0, 0x0

    .line 112
    iput v0, p0, Lcom/reandroid/graph/InlineFieldIntResolver;->mResolvedCount:I

    return-void
.end method

.method private resolve(Lcom/reandroid/dex/model/DexInstruction;Lcom/reandroid/dex/key/Key;)V
    .locals 3

    .line 90
    instance-of v0, p2, Lcom/reandroid/dex/key/PrimitiveKey;

    if-eqz v0, :cond_0

    .line 93
    move-object v0, p2

    check-cast v0, Lcom/reandroid/dex/key/PrimitiveKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isInteger()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    check-cast p2, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p2}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p2

    .line 97
    iget-object v0, p0, Lcom/reandroid/graph/InlineFieldIntResolver;->resourceIdChecker:Ljava/util/function/Predicate;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegister()I

    move-result v1

    .line 102
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/model/DexInstruction;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p1

    .line 103
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/model/DexInstruction;->setRegister(I)V

    .line 104
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/model/DexInstruction;->setAsInteger(I)V

    .line 105
    iget p2, p0, Lcom/reandroid/graph/InlineFieldIntResolver;->mResolvedCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/reandroid/graph/InlineFieldIntResolver;->mResolvedCount:I

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/graph/InlineFieldIntResolver;->isDebugEnabled()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 107
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " WITH "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/graph/InlineFieldIntResolver;->debug(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private scanClass(Lcom/reandroid/dex/model/DexClass;)V
    .locals 1

    .line 60
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object p1

    .line 61
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexMethod;

    invoke-direct {p0, v0}, Lcom/reandroid/graph/InlineFieldIntResolver;->scanMethod(Lcom/reandroid/dex/model/DexMethod;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private scanMethod(Lcom/reandroid/dex/model/DexMethod;)V
    .locals 2

    .line 66
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object p1

    .line 67
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 68
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexInstruction;

    .line 69
    invoke-direct {p0, v0}, Lcom/reandroid/graph/InlineFieldIntResolver;->getValueFromStaticField(Lcom/reandroid/dex/model/DexInstruction;)Lcom/reandroid/dex/key/Key;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 71
    invoke-direct {p0, v0, v1}, Lcom/reandroid/graph/InlineFieldIntResolver;->resolve(Lcom/reandroid/dex/model/DexInstruction;Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public apply()V
    .locals 2

    .line 48
    const-string v0, "Resolving inline resource ids .."

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/InlineFieldIntResolver;->verbose(Ljava/lang/String;)V

    .line 49
    invoke-direct {p0}, Lcom/reandroid/graph/InlineFieldIntResolver;->reset()V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/graph/InlineFieldIntResolver;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClasses()Ljava/util/Iterator;

    move-result-object v0

    .line 51
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 52
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexClass;

    invoke-direct {p0, v1}, Lcom/reandroid/graph/InlineFieldIntResolver;->scanClass(Lcom/reandroid/dex/model/DexClass;)V

    goto :goto_0

    .line 54
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Resolved ids count: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/graph/InlineFieldIntResolver;->getResolvedCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/graph/InlineFieldIntResolver;->verbose(Ljava/lang/String;)V

    return-void
.end method

.method public getResolvedCount()I
    .locals 0

    .line 57
    iget p0, p0, Lcom/reandroid/graph/InlineFieldIntResolver;->mResolvedCount:I

    return p0
.end method
