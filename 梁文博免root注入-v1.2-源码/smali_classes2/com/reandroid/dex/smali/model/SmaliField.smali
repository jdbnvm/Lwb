.class public Lcom/reandroid/dex/smali/model/SmaliField;
.super Lcom/reandroid/dex/smali/model/SmaliMember;

# interfaces
.implements Lcom/reandroid/dex/program/FieldProgram;


# instance fields
.field private type:Lcom/reandroid/dex/key/TypeKey;

.field private value:Lcom/reandroid/dex/smali/model/SmaliValue;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliMember;-><init>()V

    return-void
.end method

.method private isInitializedInStaticConstructor(Lcom/reandroid/dex/smali/model/SmaliClass;Lcom/reandroid/dex/key/FieldKey;)Z
    .locals 2

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getStaticConstructor()Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Opcode;->isFieldStaticPut()Z

    move-result p0

    return p0

    :cond_2
    return p1
.end method

.method private parseAnnotationSet(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->skipEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;-><init>()V

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;

    return-void

    :cond_1
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-void
.end method

.method private parseValue(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x3d

    if-eq v0, v1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->create(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setStaticValue(Lcom/reandroid/dex/smali/model/SmaliValue;)V

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValue;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getModifiers()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/common/Modifier;->append(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/util/Iterator;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getValue()Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, " = "

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValue;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_1
    return-void
.end method

.method fixUninitializedFinalValue()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getValue()Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->isFinal()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getSmaliClass()Lcom/reandroid/dex/smali/model/SmaliClass;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->isInitializedInStaticConstructor(Lcom/reandroid/dex/smali/model/SmaliClass;Lcom/reandroid/dex/key/FieldKey;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->createForField(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setStaticValue(Lcom/reandroid/dex/smali/model/SmaliValue;)V

    :cond_0
    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getStaticValue()Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getValue()Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliField;->type:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getValue()Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliField;->value:Lcom/reandroid/dex/smali/model/SmaliValue;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-static {p1}, Lcom/reandroid/dex/common/AccessFlag;->parse(Lcom/reandroid/dex/smali/SmaliReader;)[Lcom/reandroid/dex/common/AccessFlag;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setAccessFlags([Lcom/reandroid/dex/common/AccessFlag;)V

    invoke-static {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->parseValues(Lcom/reandroid/dex/smali/SmaliReader;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setHiddenApiFlagsValue(I)V

    const/16 v0, 0x3a

    invoke-static {p1, v0}, Lcom/reandroid/dex/key/StringKey;->readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;C)Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setName(Lcom/reandroid/dex/key/StringKey;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->checkInterned(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->parseValue(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->parseAnnotationSet(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin(Z)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " Field "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " has already been interned"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    check-cast p1, Lcom/reandroid/dex/key/FieldKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setName(Lcom/reandroid/dex/key/StringKey;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliField;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/key/FieldKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->setDefining(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public setStaticValue(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->createForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->setStaticValue(Lcom/reandroid/dex/smali/model/SmaliValue;)V

    return-void
.end method

.method public setStaticValue(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliField;->value:Lcom/reandroid/dex/smali/model/SmaliValue;

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliField;->value:Lcom/reandroid/dex/smali/model/SmaliValue;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliValue;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    if-eqz v0, :cond_1

    if-eq v0, p1, :cond_1

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValue;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_1
    return-void
.end method

.method public setType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliField;->type:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public toDebugString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v1, "field = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliField;->getValue()Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;->toDebugString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
