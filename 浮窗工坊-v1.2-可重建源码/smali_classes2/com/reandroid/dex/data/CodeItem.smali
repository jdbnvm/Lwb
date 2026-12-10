.class public Lcom/reandroid/dex/data/CodeItem;
.super Lcom/reandroid/dex/data/DataItem;
.source "CodeItem.java"

# interfaces
.implements Lcom/reandroid/dex/common/RegistersTable;
.implements Lcom/reandroid/dex/base/PositionAlignedItem;
.implements Lcom/reandroid/dex/key/KeyReference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/CodeItem$Header;
    }
.end annotation


# instance fields
.field private final codeItemKey:Lcom/reandroid/dex/key/DataKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/key/DataKey<",
            "Lcom/reandroid/dex/data/CodeItem;",
            ">;"
        }
    .end annotation
.end field

.field private final header:Lcom/reandroid/dex/data/CodeItem$Header;

.field private final instructionList:Lcom/reandroid/dex/data/InstructionList;

.field private methodDef:Lcom/reandroid/dex/data/MethodDef;

.field private tryBlock:Lcom/reandroid/dex/ins/TryBlock;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    .line 61
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 62
    new-instance v0, Lcom/reandroid/dex/data/CodeItem$Header;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/CodeItem$Header;-><init>(Lcom/reandroid/dex/data/CodeItem;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    .line 63
    new-instance v1, Lcom/reandroid/dex/data/InstructionList;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/data/InstructionList;-><init>(Lcom/reandroid/dex/data/CodeItem;)V

    iput-object v1, p0, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    const/4 v2, 0x0

    .line 64
    iput-object v2, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    .line 66
    new-instance v2, Lcom/reandroid/dex/key/DataKey;

    invoke-direct {v2, p0}, Lcom/reandroid/dex/key/DataKey;-><init>(Lcom/reandroid/dex/data/DataItem;)V

    iput-object v2, p0, Lcom/reandroid/dex/data/CodeItem;->codeItemKey:Lcom/reandroid/dex/key/DataKey;

    const/4 v2, 0x0

    .line 68
    invoke-virtual {p0, v2, v0}, Lcom/reandroid/dex/data/CodeItem;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 69
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/CodeItem;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public appendRegistersCount(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->setCurrentRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V

    .line 342
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 343
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->isLocalRegistersCount()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 344
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getLocalRegistersCount()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    return-void

    .line 347
    :cond_0
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->REGISTERS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 348
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getRegistersCount()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    return-void
.end method

.method public combineTries()Z
    .locals 0

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->combineTries()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public compactSimilarCatches()Z
    .locals 0

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->compactSimilarCatches()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public edit()V
    .locals 0

    .line 255
    invoke-virtual {p0, p0}, Lcom/reandroid/dex/data/CodeItem;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 259
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/CodeItem$Header;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public ensureLocalRegistersCount(I)Z
    .locals 5

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getLocalRegistersCount()I

    move-result v1

    if-gt p1, v1, :cond_1

    return v0

    .line 111
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getParameterRegistersCount()I

    move-result v1

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getLocalRegistersCount()I

    move-result v2

    sub-int v2, p1, v2

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v3

    .line 115
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/data/InstructionList;->canAddLocalRegisters(I)Z

    move-result v4

    if-nez v4, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    if-lez v2, :cond_3

    .line 119
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/data/InstructionList;->addLocalRegisters(I)V

    :cond_3
    add-int/2addr p1, v1

    .line 121
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/CodeItem;->setRegistersCount(I)V

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 357
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 360
    check-cast p1, Lcom/reandroid/dex/data/CodeItem;

    .line 361
    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object v3, p1, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/data/CodeItem$Header;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    iget-object v3, p1, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    .line 362
    invoke-virtual {v2, v3}, Lcom/reandroid/dex/data/InstructionList;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    iget-object p1, p1, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    .line 363
    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public flattenTryItems()Z
    .locals 0

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->flattenCompactCatches()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliMethod;)V
    .locals 3

    .line 312
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getRegistersCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/CodeItem;->setRegistersCount(I)V

    .line 313
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParameterRegistersCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/CodeItem;->setParameterRegistersCount(I)V

    .line 314
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/InstructionList;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)V

    .line 315
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getTryItems()Ljava/util/Iterator;

    move-result-object v0

    .line 317
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 318
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getOrCreateTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 320
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 321
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/TryBlock;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;)V

    goto :goto_0

    .line 323
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->hasDebugElements()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    .line 325
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeSet;)V

    :cond_2
    if-eqz v1, :cond_3

    .line 328
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/TryBlock;->combineTries()Z

    .line 329
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/TryBlock;->compactSimilarCatches()Z

    .line 330
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_3
    return-void
.end method

.method public getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;
    .locals 0

    .line 134
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DebugInfo;

    return-object p0
.end method

.method public getDebugLabels()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/debug/DebugElementBlock;",
            ">;"
        }
    .end annotation

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getExtraLines()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 131
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getExternalLabels()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    .line 156
    new-instance v0, Lcom/reandroid/dex/data/CodeItem$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/CodeItem$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/data/CodeItem;)V

    return-object v0
.end method

.method getInstructionCodeUnitsReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->instructionCodeUnits:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 0

    .line 149
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    return-object p0
.end method

.method getInstructionOutsReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 222
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->outs:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/DataKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/DataKey<",
            "Lcom/reandroid/dex/data/CodeItem;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->codeItemKey:Lcom/reandroid/dex/key/DataKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getKey()Lcom/reandroid/dex/key/DataKey;

    move-result-object p0

    return-object p0
.end method

.method public getMethodDef()Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->methodDef:Lcom/reandroid/dex/data/MethodDef;

    return-object p0
.end method

.method public getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object v0, v0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getOrCreateUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/DebugInfo;

    return-object p0
.end method

.method public getOrCreateTryBlock()Lcom/reandroid/dex/ins/TryBlock;
    .locals 0

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->initTryBlock()V

    .line 172
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    return-object p0
.end method

.method public getParameterRegistersCount()I
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    if-eqz v0, :cond_0

    .line 233
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryBlock;->getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;

    move-result-object p0

    return-object p0

    .line 234
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    if-eqz p0, :cond_1

    .line 235
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getBlockAlign()Lcom/reandroid/dex/base/DexPositionAlign;

    move-result-object p0

    return-object p0

    .line 237
    :cond_1
    new-instance p0, Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-direct {p0}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>()V

    return-object p0
.end method

.method public getRegistersCount()I
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/CodeItem;",
            ">;"
        }
    .end annotation

    .line 84
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getTryBlock()Lcom/reandroid/dex/ins/TryBlock;
    .locals 0

    .line 168
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    return-object p0
.end method

.method public getTryBlockLabels()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->getLabels()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 163
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getTryCountReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 152
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    .line 368
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem$Header;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 369
    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    invoke-virtual {v1}, Lcom/reandroid/dex/data/InstructionList;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 371
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    if-eqz p0, :cond_0

    .line 373
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method initTryBlock()V
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    if-nez v0, :cond_0

    .line 226
    new-instance v0, Lcom/reandroid/dex/ins/TryBlock;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/TryBlock;-><init>(Lcom/reandroid/dex/data/CodeItem;)V

    iput-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    const/4 v1, 0x2

    .line 227
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/CodeItem;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$getExternalLabels$0$com-reandroid-dex-data-CodeItem()Ljava/util/Iterator;
    .locals 1

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlockLabels()Ljava/util/Iterator;

    move-result-object v0

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getDebugLabels()Ljava/util/Iterator;

    move-result-object p0

    .line 156
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/data/CodeItem;)V
    .locals 2

    if-eq p1, p0, :cond_0

    .line 303
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object v1, p1, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/CodeItem$Header;->merge(Lcom/reandroid/dex/data/CodeItem$Header;)V

    .line 304
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/InstructionList;->merge(Lcom/reandroid/dex/data/InstructionList;)V

    .line 305
    invoke-virtual {p1}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 307
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getOrCreateTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    .line 308
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryBlock;->merge(Lcom/reandroid/dex/ins/TryBlock;)V

    :cond_0
    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 264
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onRefreshed()V

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 266
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->removeTryBlock()V

    :cond_0
    return-void
.end method

.method public removeDebugInfo()V
    .locals 1

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 143
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/CodeItem;->setDebugInfo(Lcom/reandroid/dex/data/DebugInfo;)V

    return-void
.end method

.method public removeLastAlign()V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 242
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryBlock;->getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/base/DexPositionAlign;->setSize(I)V

    return-void

    .line 243
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    if-eqz p0, :cond_1

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getBlockAlign()Lcom/reandroid/dex/base/DexPositionAlign;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/base/DexPositionAlign;->setSize(I)V

    :cond_1
    return-void
.end method

.method public removeTryBlock()V
    .locals 3

    .line 175
    iget-object v0, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 179
    iput-object v1, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    .line 180
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->tryBlockCount:Lcom/reandroid/arsc/item/IntegerReference;

    const/4 v2, 0x0

    invoke-interface {p0, v2}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 181
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/TryBlock;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/InstructionList;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setDebugInfo(Lcom/reandroid/dex/data/DebugInfo;)V
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->debugInfoOffset:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 79
    check-cast p1, Lcom/reandroid/dex/key/DataKey;

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/CodeItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/CodeItem;->merge(Lcom/reandroid/dex/data/CodeItem;)V

    return-void
.end method

.method public setMethodDef(Lcom/reandroid/dex/data/MethodDef;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem;->methodDef:Lcom/reandroid/dex/data/MethodDef;

    return-void
.end method

.method public setParameterRegistersCount(I)V
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->parameterRegisters:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$Header;->registersCount:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public splitTryHandlers()Z
    .locals 0

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 200
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->splitTryHandlers()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toSmali(Lcom/reandroid/dex/smali/model/SmaliMethod;)V
    .locals 2

    .line 334
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliRegistersCount()Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    move-result-object v0

    const/4 v1, 0x1

    .line 335
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setLocalsMode(Z)V

    .line 336
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getLocalRegistersCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setValue(I)V

    .line 337
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->toSmali(Lcom/reandroid/dex/smali/model/SmaliMethod;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 381
    const-string p0, "NULL"

    return-object p0

    .line 383
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem;->header:Lcom/reandroid/dex/data/CodeItem$Header;

    invoke-virtual {v1}, Lcom/reandroid/dex/data/CodeItem$Header;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n instructionList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem;->instructionList:Lcom/reandroid/dex/data/InstructionList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n tryBlock="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/data/CodeItem;->tryBlock:Lcom/reandroid/dex/ins/TryBlock;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n debug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 386
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 282
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 285
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object v0

    goto :goto_0

    .line 287
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/DebugInfo;->usedIds()Ljava/util/Iterator;

    move-result-object v0

    .line 290
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v1

    if-nez v1, :cond_1

    .line 292
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object v1

    goto :goto_1

    .line 294
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/TryBlock;->usedIds()Ljava/util/Iterator;

    move-result-object v1

    .line 296
    :goto_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->three(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 273
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 274
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryBlock;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 277
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method
