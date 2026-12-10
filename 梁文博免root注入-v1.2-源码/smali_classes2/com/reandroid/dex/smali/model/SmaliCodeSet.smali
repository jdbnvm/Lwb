.class public Lcom/reandroid/dex/smali/model/SmaliCodeSet;
.super Lcom/reandroid/dex/smali/model/SmaliSet;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSet<",
        "Lcom/reandroid/dex/smali/model/SmaliCode;",
        ">;"
    }
.end annotation


# instance fields
.field private addressOffset:I

.field private nullInstruction:Lcom/reandroid/dex/smali/model/SmaliNullInstruction;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    return-void
.end method

.method private static createFor(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/smali/model/SmaliCode;
    .locals 1

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->LINE:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_0

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliLineNumber;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliLineNumber;-><init>()V

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq p0, v0, :cond_a

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH_ALL:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq p0, v0, :cond_a

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_1

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;-><init>()V

    return-object p0

    :cond_1
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->END_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_2

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliDebugEndLocal;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugEndLocal;-><init>()V

    return-object p0

    :cond_2
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_3

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugLocal;-><init>()V

    return-object p0

    :cond_3
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->RESTART_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_4

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliDebugRestartLocal;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugRestartLocal;-><init>()V

    return-object p0

    :cond_4
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->ARRAY_DATA:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_5

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;-><init>()V

    return-object p0

    :cond_5
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->PACKED_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_6

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;-><init>()V

    return-object p0

    :cond_6
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SPARSE_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_7

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;-><init>()V

    return-object p0

    :cond_7
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->PROLOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_8

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliDebugPrologue;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugPrologue;-><init>()V

    return-object p0

    :cond_8
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->EPILOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_9

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliDebugEpilogue;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugEpilogue;-><init>()V

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0

    :cond_a
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;-><init>()V

    return-object p0
.end method

.method public static createInstruction(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/smali/model/SmaliInstruction;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    if-ne p0, v0, :cond_0

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;-><init>()V

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    if-ne p0, v0, :cond_1

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;-><init>()V

    return-object p0

    :cond_1
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    if-ne p0, v0, :cond_2

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;-><init>()V

    return-object p0

    :cond_2
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-object v0
.end method

.method static synthetic lambda$getInstructions$0(Lcom/reandroid/dex/smali/model/SmaliLabel;Lcom/reandroid/dex/smali/model/SmaliInstruction;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->hasLabelOperand(Lcom/reandroid/dex/smali/model/SmaliLabel;)Z

    move-result p0

    return p0
.end method

.method private needsNullInstruction()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public clearDebugs()V
    .locals 1

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliDebug;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->removeInstances(Ljava/lang/Class;)Z

    return-void
.end method

.method public clearInstructions()V
    .locals 1

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliDebug;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->removeInstances(Ljava/lang/Class;)Z

    return-void
.end method

.method bridge synthetic createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliCode;

    move-result-object p0

    return-object p0
.end method

.method createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliCode;
    .locals 2

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->createFor(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/smali/model/SmaliCode;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x3a

    if-ne v0, v1, :cond_1

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    return-object p0

    :cond_1
    invoke-static {p1, p0}, Lcom/reandroid/dex/ins/Opcode;->parseSmali(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    if-eqz p0, :cond_2

    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>()V

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAddressOffset()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->addressOffset:I

    return p0
.end method

.method public getDebugElements()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliDebugElement;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliDebugElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getDebugs()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliDebug;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliDebug;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliInstruction;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions(Lcom/reandroid/dex/smali/model/SmaliLabel;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/model/SmaliLabel;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliInstruction;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliCodeSet$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/smali/model/SmaliLabel;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getMethodParameters()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethodParameter;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getNullInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->nullInstruction:Lcom/reandroid/dex/smali/model/SmaliNullInstruction;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->needsNullInstruction()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_1

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliNullInstruction;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliNullInstruction;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliNullInstruction;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->nullInstruction:Lcom/reandroid/dex/smali/model/SmaliNullInstruction;

    return-object v0

    :cond_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliNullInstruction;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    iput-object v1, p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->nullInstruction:Lcom/reandroid/dex/smali/model/SmaliNullInstruction;

    return-object v1

    :cond_1
    return-object v0
.end method

.method public getTryItems()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public newInstruction(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/smali/model/SmaliInstruction;"
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->createInstruction(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    return-object p1
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->updateAddresses()V

    return-void
.end method

.method public setAddressOffset(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->addressOffset:I

    return-void
.end method

.method public updateAddresses()V
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getAddressOffset()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getInstructions()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {v2, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setAddress(I)V

    invoke-virtual {v2}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getNullInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->setAddress(I)V

    :cond_1
    return-void
.end method
