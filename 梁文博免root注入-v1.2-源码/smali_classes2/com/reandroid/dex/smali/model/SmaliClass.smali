.class public Lcom/reandroid/dex/smali/model/SmaliClass;
.super Lcom/reandroid/dex/smali/model/SmaliDef;

# interfaces
.implements Lcom/reandroid/dex/program/ClassProgram;


# instance fields
.field private final fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

.field private final interfaces:Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

.field private final methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

.field private sourceFile:Lcom/reandroid/dex/key/StringKey;

.field private superClass:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;-><init>()V

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->interfaces:Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    new-instance v2, Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-direct {v2}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    invoke-virtual {v2, p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method private parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_1

    return v1

    :cond_1
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_2

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parseSuper(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    :cond_2
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_3

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parseSource(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    :cond_3
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    :cond_4
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_5

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    :cond_5
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_6

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    :cond_6
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->IMPLEMENTS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_7

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->interfaces:Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    :cond_7
    return v1
.end method

.method private parseSource(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSourceFile(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method private parseSuper(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method


# virtual methods
.method public addFields(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliField;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->addAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public addMethods(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethod;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->addAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/common/Modifier;->append(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/util/Iterator;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSourceFileKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->hasAnnotation()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    const-string v0, "annotations"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendCommentNewLine(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public declaredFields()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliField;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public declaredMethods()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethod;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method fixUninitializedFinalFields()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliField;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliField;->fixUninitializedFinalValue()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getDeclaredFieldsCount()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->size()I

    move-result p0

    return p0
.end method

.method public getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethod(Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethod(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethodsCount()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->size()I

    move-result p0

    return p0
.end method

.method public getDirectMethods()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethod;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    sget-object p0, Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliField;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->interfaces:Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    return-object p0
.end method

.method public getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getSourceFileKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->sourceFile:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getSourceFileName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSourceFileKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStaticConstructor()Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isConstructor()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isStatic()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR_STATIC:Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/key/MethodKey;->equalsIgnoreDeclaring(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliField;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->superClass:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethod;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hasClassData()Z
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public hasDeclaredFields()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hasDeclaredMethods()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-static {p1}, Lcom/reandroid/dex/common/AccessFlag;->parse(Lcom/reandroid/dex/smali/SmaliReader;)[Lcom/reandroid/dex/common/AccessFlag;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->setAccessFlags([Lcom/reandroid/dex/common/AccessFlag;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin(Z)Lcom/reandroid/common/Origin;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setOrigin(Lcom/reandroid/common/Origin;)V

    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setKey(Lcom/reandroid/dex/key/TypeKey;)V

    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->is(Lcom/reandroid/dex/smali/SmaliDirective;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Unexpected character"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->fixUninitializedFinalFields()V

    return-void
.end method

.method public parseField(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliField;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliField;

    return-object p0
.end method

.method public parseMethod(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    return-object p0
.end method

.method public setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setSourceFile(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->sourceFile:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public setSourceFile(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSourceFile(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->superClass:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public toDebugString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "class = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
