.class public Lcom/reandroid/dex/data/MethodDef;
.super Lcom/reandroid/dex/data/Def;

# interfaces
.implements Lcom/reandroid/dex/program/MethodProgram;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/Def<",
        "Lcom/reandroid/dex/id/MethodId;",
        ">;",
        "Lcom/reandroid/dex/program/MethodProgram;"
    }
.end annotation


# instance fields
.field private final codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/DataItemUle128Reference<",
            "Lcom/reandroid/dex/data/CodeItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/data/Def;-><init>(ILcom/reandroid/dex/sections/SectionType;)V

    new-instance v0, Lcom/reandroid/dex/reference/DataItemUle128Reference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    sget v2, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/reference/DataItemUle128Reference;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    iput-object v0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/MethodDef;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private linkCodeItem()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/CodeItem;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/CodeItem;->addUniqueUser(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/CodeItem;->setMethodDef(Lcom/reandroid/dex/data/MethodDef;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->onWriteMethod(Lcom/reandroid/dex/key/MethodKey;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getModifiers()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/MethodKey;->appendDefinition(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/CodeItem;->appendRegistersCount(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getParameters()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;Z)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/InstructionList;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->setCurrentRegistersTable(Lcom/reandroid/dex/common/RegistersTable;)V

    return-void

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Null MethodKey"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearCode()V
    .locals 1

    iget-object p0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    return-void
.end method

.method public clearDebug()V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->removeDebugInfo()V

    :cond_0
    return-void
.end method

.method public edit()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/CodeItem;

    iget-object v1, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/CodeItem;

    if-eqz v1, :cond_1

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/data/CodeItem;->setMethodDef(Lcom/reandroid/dex/data/MethodDef;)V

    if-eq v0, v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/data/CodeItem;->edit()V

    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    invoke-virtual {v1}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/InstructionList;->onEditing(Lcom/reandroid/dex/data/InstructionList;)V

    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/data/CodeItem;->flattenTryItems()Z

    :cond_1
    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->edit()V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 4

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDef;->setKey(Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getAccessFlagsValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDef;->setAccessFlagsValue(I)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getHiddenApiFlagsValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDef;->setHiddenApiFlagsValue(I)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->hasInstructions()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/CodeItem;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliMethod;)V

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->hasAnnotation()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getAnnotationSetKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodDef;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParameters()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getDefinitionIndex()I

    move-result v2

    if-ltz v2, :cond_2

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/MethodDef;->getParameter(I)Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/reandroid/dex/data/MethodParameterDef;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliMethodParameter;Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Parameter out of range, class = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", method = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParameterAnnotations()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->setParametersAnnotation(Lcom/reandroid/dex/key/AnnotationGroupKey;)V

    invoke-direct {p0}, Lcom/reandroid/dex/data/MethodDef;->linkCodeItem()V

    return-void
.end method

.method public getCodeItem()Lcom/reandroid/dex/data/CodeItem;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/CodeItem;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/CodeItem;->setMethodDef(Lcom/reandroid/dex/data/MethodDef;)V

    :cond_0
    return-object v0
.end method

.method public getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    sget-object p0, Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public getInstruction(I)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->get(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getInstructionAt(I)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList;->getAtAddress(I)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getInstructions()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructionsCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/InstructionList;->getCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/CodeItem;

    iget-object v1, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getOrCreateUniqueItem(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/dex/data/DataItem;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/data/CodeItem;

    if-nez v0, :cond_0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/data/CodeItem;->setMethodDef(Lcom/reandroid/dex/data/MethodDef;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getParameterRegistersCount()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/data/CodeItem;->setRegistersCount(I)V

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/data/CodeItem;->setParameterRegistersCount(I)V

    :cond_0
    return-object v1
.end method

.method public getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugSequence()Lcom/reandroid/dex/debug/DebugSequence;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateTryBlock()Lcom/reandroid/dex/ins/TryBlock;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getOrCreateTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    return-object p0
.end method

.method public getParameter(I)Lcom/reandroid/dex/data/MethodParameterDef;
    .locals 1

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getParametersCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/data/MethodParameterDef;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/data/MethodParameterDef;-><init>(Lcom/reandroid/dex/data/MethodDef;I)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getParameter(I)Lcom/reandroid/dex/program/MethodParameter;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->getParameter(I)Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    return-object p0
.end method

.method public getParameterRegistersCount()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/MethodId;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->getParameterRegistersCount()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->isStatic()Z

    move-result p0

    if-nez p0, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getParameters()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/data/MethodParameterDef;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/data/MethodDef$1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/MethodDef$1;-><init>(Lcom/reandroid/dex/data/MethodDef;)V

    invoke-static {v0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getParametersAnnotation()Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getParameters(Lcom/reandroid/dex/data/MethodDef;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public getParametersCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getParametersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getProtoId()Lcom/reandroid/dex/id/ProtoId;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProtoKey()Lcom/reandroid/dex/key/ProtoKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodId;->getProto()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRegistersCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getRegistersCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getTryBlock()Lcom/reandroid/dex/ins/TryBlock;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasDebugInfo()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasDebugSequence()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DebugInfo;->hasSequence()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasParameter(I)Z
    .locals 0

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getParametersCount()I

    move-result p0

    if-ge p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/Def;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)V"
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/Def;->merge(Lcom/reandroid/dex/data/Def;)V

    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/CodeItem;->getKey()Lcom/reandroid/dex/key/DataKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/Def;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    invoke-direct {p0}, Lcom/reandroid/dex/data/MethodDef;->linkCodeItem()V

    return-void
.end method

.method onRemove()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v0}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/CodeItem;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/CodeItem;->setMethodDef(Lcom/reandroid/dex/data/MethodDef;)V

    iget-object v0, p0, Lcom/reandroid/dex/data/MethodDef;->codeOffset:Lcom/reandroid/dex/reference/DataItemUle128Reference;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/reference/DataItemUle128Reference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    :cond_0
    invoke-super {p0}, Lcom/reandroid/dex/data/Def;->onRemove()V

    return-void
.end method

.method public removeParameter(I)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->getParameter(I)Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodParameterDef;->onRemoved()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/MethodKey;->removeParameter(I)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->setItem(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/data/Def;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/data/CodeItem;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setDebugInfo(Lcom/reandroid/dex/data/DebugInfo;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/CodeItem;->setDebugInfo(Lcom/reandroid/dex/data/DebugInfo;)V

    :cond_0
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/MethodId;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setParametersAnnotation(Lcom/reandroid/dex/key/AnnotationGroupKey;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->isBlank()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->setParameters(Lcom/reandroid/dex/data/MethodDef;Lcom/reandroid/dex/key/AnnotationGroupKey;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->setParameters(Lcom/reandroid/dex/data/MethodDef;Lcom/reandroid/dex/key/AnnotationGroupKey;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic toSmali()Lcom/reandroid/dex/smali/model/SmaliDef;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->toSmali()Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 2

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setKey(Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setAccessFlagsValue(I)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getHiddenApiFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setHiddenApiFlagsValue(I)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/CodeItem;->toSmali(Lcom/reandroid/dex/smali/model/SmaliMethod;)V

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->isReading()Z

    move-result v0

    const-string v1, " "

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getModifiers()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/MethodId;

    if-eqz v0, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getModifiers()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/MethodId;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getRelativeIdValue()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->usedIds()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    invoke-interface {v0, p1}, Lcom/reandroid/dex/key/Key;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/CodeItem;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v2
.end method
