.class public Lcom/reandroid/dex/smali/model/SmaliClass;
.super Lcom/reandroid/dex/smali/model/SmaliDef;
.source "SmaliClass.java"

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

    .line 45
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;-><init>()V

    .line 47
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->interfaces:Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    .line 48
    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    .line 49
    new-instance v2, Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-direct {v2}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    .line 51
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 52
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 53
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

    .line 236
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 239
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 240
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 241
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_1

    return v1

    .line 244
    :cond_1
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_2

    .line 245
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parseSuper(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    .line 248
    :cond_2
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_3

    .line 249
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parseSource(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    .line 252
    :cond_3
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_4

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    .line 256
    :cond_4
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_5

    .line 257
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    .line 260
    :cond_5
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_6

    .line 261
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    .line 264
    :cond_6
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->IMPLEMENTS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v2, :cond_7

    .line 265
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

    .line 275
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 276
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 277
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

    .line 271
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 272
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

    .line 135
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

    .line 168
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

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/common/Modifier;->append(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/util/Iterator;)V

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 199
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 200
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSourceFileKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 204
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 205
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 206
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 208
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->hasAnnotation()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 210
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 211
    const-string v0, "annotations"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendCommentNewLine(Ljava/lang/String;)V

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    .line 214
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 215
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

    .line 123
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

    .line 147
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method fixUninitializedFinalFields()V
    .locals 1

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    .line 184
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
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

    .line 127
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->size()I

    move-result p0

    return p0
.end method

.method public getDeclaredMethod(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0

    .line 159
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethod(Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0

    .line 162
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethod(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0

    .line 165
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaredMethodsCount()I
    .locals 0

    .line 151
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

    .line 139
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    .line 58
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

    .line 119
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->interfaces:Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    return-object p0
.end method

.method public getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->getKey()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 191
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getSourceFileKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->sourceFile:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getSourceFileName()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getSourceFileKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStaticConstructor()Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 3

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getDirectMethods()Ljava/util/Iterator;

    move-result-object p0

    .line 173
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 174
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    .line 175
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isConstructor()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isStatic()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR_STATIC:Lcom/reandroid/dex/key/MethodKey;

    .line 176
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

    .line 115
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 77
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

    .line 143
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hasClassData()Z
    .locals 1

    .line 111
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

    .line 131
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->fields:Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hasDeclaredMethods()Z
    .locals 0

    .line 155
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

    .line 220
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 221
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 222
    invoke-static {p1}, Lcom/reandroid/dex/common/AccessFlag;->parse(Lcom/reandroid/dex/smali/SmaliReader;)[Lcom/reandroid/dex/common/AccessFlag;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliClass;->setAccessFlags([Lcom/reandroid/dex/common/AccessFlag;)V

    const/4 v0, 0x0

    .line 223
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin(Z)Lcom/reandroid/common/Origin;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setOrigin(Lcom/reandroid/common/Origin;)V

    .line 224
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setKey(Lcom/reandroid/dex/key/TypeKey;)V

    .line 225
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 226
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    .line 228
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 229
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 230
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 229
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->is(Lcom/reandroid/dex/smali/SmaliDirective;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 231
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Unexpected character"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    .line 233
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

    .line 281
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

    .line 284
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->methods:Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    return-object p0
.end method

.method public setInterfaces(Lcom/reandroid/dex/key/TypeListKey;)V
    .locals 0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliClass;->getInterfaces()Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 72
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setSourceFile(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->sourceFile:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public setSourceFile(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 94
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    .line 95
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->setSourceFile(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliClass;->superClass:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public toDebugString()Ljava/lang/String;
    .locals 2

    .line 289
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
