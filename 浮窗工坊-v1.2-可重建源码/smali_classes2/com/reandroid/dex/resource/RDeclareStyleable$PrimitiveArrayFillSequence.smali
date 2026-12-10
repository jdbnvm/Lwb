.class Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;
.super Ljava/lang/Object;
.source "RDeclareStyleable.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/resource/RDeclareStyleable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PrimitiveArrayFillSequence"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        ">;"
    }
.end annotation


# instance fields
.field private newArrayInstruction:Lcom/reandroid/dex/model/DexInstruction;

.field private sizeInstruction:Lcom/reandroid/dex/model/DexInstruction;

.field private final sputObject:Lcom/reandroid/dex/model/DexInstruction;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 0

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    iput-object p1, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->sputObject:Lcom/reandroid/dex/model/DexInstruction;

    return-void
.end method

.method static synthetic access$000(Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;I)Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 211
    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->getValueReference(I)Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method private getNewArrayInstruction()Lcom/reandroid/dex/model/DexInstruction;
    .locals 3

    .line 303
    iget-object v0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->newArrayInstruction:Lcom/reandroid/dex/model/DexInstruction;

    if-eqz v0, :cond_0

    return-object v0

    .line 306
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->sputObject:Lcom/reandroid/dex/model/DexInstruction;

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexInstruction;->getRegister()I

    move-result v1

    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->NEW_ARRAY:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousSetter(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 308
    iput-object v0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->newArrayInstruction:Lcom/reandroid/dex/model/DexInstruction;

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSizeInstruction()Lcom/reandroid/dex/model/DexInstruction;
    .locals 4

    .line 287
    iget-object v0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->sizeInstruction:Lcom/reandroid/dex/model/DexInstruction;

    if-eqz v0, :cond_0

    return-object v0

    .line 290
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->getNewArrayInstruction()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    const/4 v2, 0x1

    .line 294
    invoke-virtual {v0, v2}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v2

    new-instance v3, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousSetter(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 297
    iput-object v0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->sizeInstruction:Lcom/reandroid/dex/model/DexInstruction;

    return-object v0

    :cond_2
    return-object v1
.end method

.method private getValueInstruction(I)Lcom/reandroid/dex/model/DexInstruction;
    .locals 2

    .line 270
    iget-object p0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->sputObject:Lcom/reandroid/dex/model/DexInstruction;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegister()I

    move-result v0

    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousReader(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    const/4 v1, 0x2

    .line 273
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousSetter(I)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 277
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexInstruction;->getAsInteger()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_1

    const/4 p1, 0x0

    .line 278
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result p1

    new-instance v0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousSetter(ILjava/util/function/Predicate;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v0, 0x1

    .line 281
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result v0

    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->APUT:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousReader(ILcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private getValueReference(I)Lcom/reandroid/arsc/item/IntegerReference;
    .locals 1

    .line 248
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 251
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->getValueInstruction(I)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p1

    if-nez p1, :cond_1

    .line 253
    new-instance p0, Lcom/reandroid/arsc/item/NumberIntegerReference;

    invoke-direct {p0}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>()V

    return-object p0

    .line 255
    :cond_1
    new-instance v0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$2;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$2;-><init>(Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;Lcom/reandroid/dex/model/DexInstruction;)V

    return-object v0
.end method


# virtual methods
.method public isValid()Z
    .locals 0

    .line 267
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->getSizeInstruction()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 222
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 225
    :cond_0
    new-instance v0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;-><init>(Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;)V

    return-object v0
.end method

.method public size()I
    .locals 0

    .line 240
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->getSizeInstruction()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAsInteger()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method
