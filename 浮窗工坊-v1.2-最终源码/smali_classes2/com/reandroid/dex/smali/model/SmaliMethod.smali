.class public Lcom/reandroid/dex/smali/model/SmaliMethod;
.super Lcom/reandroid/dex/smali/model/SmaliMember;
.source "SmaliMethod.java"

# interfaces
.implements Lcom/reandroid/dex/program/MethodProgram;
.implements Lcom/reandroid/dex/common/RegistersTable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;
    }
.end annotation


# instance fields
.field private final codeSet:Lcom/reandroid/dex/smali/model/SmaliCodeSet;

.field private final paramSet:Lcom/reandroid/dex/smali/model/SmaliParamSet;

.field private protoKey:Lcom/reandroid/dex/key/ProtoKey;

.field private final smaliRegistersCount:Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 51
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliMember;-><init>()V

    .line 52
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliParamSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->paramSet:Lcom/reandroid/dex/smali/model/SmaliParamSet;

    .line 53
    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->smaliRegistersCount:Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    .line 54
    new-instance v2, Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    invoke-direct {v2}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->codeSet:Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    .line 56
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 57
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 58
    invoke-virtual {v2, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method public static create(Lcom/reandroid/dex/program/MethodProgram;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 3

    .line 292
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;-><init>()V

    .line 293
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 294
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setAccessFlagsValue(I)V

    .line 295
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliRegistersCount()Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    move-result-object v1

    const/4 v2, 0x1

    .line 296
    invoke-virtual {v1, v2}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setLocalsMode(Z)V

    .line 297
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getLocalRegistersCount()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->setValue(I)V

    return-object v0
.end method

.method private parseNoneCode(Lcom/reandroid/dex/smali/SmaliReader;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 226
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v1

    .line 227
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->REGISTERS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq v1, v2, :cond_2

    .line 232
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v1, v2, :cond_0

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    .line 236
    :cond_0
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v1, v2, :cond_1

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3

    :cond_1
    return v0

    .line 229
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliRegistersCount()Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return v3
.end method

.method private parseProto(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 244
    invoke-static {p1}, Lcom/reandroid/dex/key/ProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setProtoKey(Lcom/reandroid/dex/key/ProtoKey;)V

    return-void
.end method

.method private runFixes(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0

    .line 221
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->isFixGoto()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 222
    new-instance p1, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;

    invoke-direct {p1, p0}, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;-><init>(Lcom/reandroid/dex/smali/model/SmaliMethod;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;->apply()V

    :cond_0
    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getModifiers()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/common/Modifier;->append(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/util/Iterator;)V

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ProtoKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 185
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->hasInstructions()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 187
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliRegistersCount()Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 190
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->hasAnnotation()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 192
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 195
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 196
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public ensureLocalRegistersCount(I)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->codeSet:Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    return-object p0
.end method

.method public getDebugElements()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliDebugElement;",
            ">;"
        }
    .end annotation

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getDebugElements()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliInstruction;",
            ">;"
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getLocalRegistersCount()I
    .locals 0

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliRegistersCount()Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getLocals()I

    move-result p0

    return p0
.end method

.method public getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;
    .locals 0

    .line 109
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->paramSet:Lcom/reandroid/dex/smali/model/SmaliParamSet;

    return-object p0
.end method

.method public bridge synthetic getParameter(I)Lcom/reandroid/dex/program/MethodParameter;
    .locals 0

    .line 42
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParameter(I)Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    move-result-object p0

    return-object p0
.end method

.method public getParameter(I)Lcom/reandroid/dex/smali/model/SmaliMethodParameter;
    .locals 0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;

    return-object p0
.end method

.method public getParameterAnnotations()Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->getParameterAnnotations(Lcom/reandroid/dex/smali/model/SmaliMethod;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public getParameterRegistersCount()I
    .locals 1

    .line 254
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isStatic()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameterRegistersCount()I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public getParameters()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethodParameter;",
            ">;"
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getParametersCount()I
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result p0

    return p0

    .line 117
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->size()I

    move-result p0

    return p0
.end method

.method public getProtoKey()Lcom/reandroid/dex/key/ProtoKey;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->protoKey:Lcom/reandroid/dex/key/ProtoKey;

    return-object p0
.end method

.method public getRegistersCount()I
    .locals 0

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliRegistersCount()Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;->getRegisters()I

    move-result p0

    return p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 137
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getSmaliRegistersCount()Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->smaliRegistersCount:Lcom/reandroid/dex/smali/model/SmaliMethod$SmaliRegistersCount;

    return-object p0
.end method

.method public getTryItems()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;",
            ">;"
        }
    .end annotation

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getTryItems()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hasDebugElements()Z
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getDebugElements()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasInstructions()Z
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasParameterAnnotations()Z
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getParamSet()Lcom/reandroid/dex/smali/model/SmaliParamSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->hasParameterAnnotations()Z

    move-result p0

    return p0
.end method

.method public matches(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 144
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    .line 145
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 144
    invoke-virtual {p0, v0, v1, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->matches(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public matches(Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Z
    .locals 2

    if-nez p2, :cond_0

    const/4 p2, 0x0

    move-object v0, p2

    goto :goto_0

    .line 154
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    .line 155
    invoke-virtual {p2}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p2

    move-object v1, v0

    move-object v0, p2

    move-object p2, v1

    .line 157
    :goto_0
    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->matches(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public matches(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    if-eqz p2, :cond_1

    if-nez p0, :cond_0

    .line 163
    invoke-virtual {p2}, Lcom/reandroid/dex/key/TypeListKey;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    return v0

    .line 167
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/ProtoKey;->equalsParameters(Lcom/reandroid/dex/key/TypeListKey;)Z

    move-result p1

    if-nez p1, :cond_1

    return v0

    :cond_1
    if-eqz p0, :cond_2

    if-eqz p3, :cond_2

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_2
    if-nez p3, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    return v0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 203
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 204
    invoke-static {p1}, Lcom/reandroid/dex/common/AccessFlag;->parse(Lcom/reandroid/dex/smali/SmaliReader;)[Lcom/reandroid/dex/common/AccessFlag;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setAccessFlags([Lcom/reandroid/dex/common/AccessFlag;)V

    .line 205
    invoke-static {p1}, Lcom/reandroid/dex/common/HiddenApiFlag;->parseValues(Lcom/reandroid/dex/smali/SmaliReader;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setHiddenApiFlagsValue(I)V

    const/16 v0, 0x28

    .line 206
    invoke-static {p1, v0}, Lcom/reandroid/dex/key/StringKey;->readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;C)Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setName(Lcom/reandroid/dex/key/StringKey;)V

    .line 207
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->parseProto(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->checkInterned(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 212
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 213
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->parseNoneCode(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    .line 216
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;Z)V

    .line 218
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->runFixes(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void

    .line 209
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin(Z)Lcom/reandroid/common/Origin;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " Method "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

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

    .line 70
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setName(Lcom/reandroid/dex/key/StringKey;)V

    .line 72
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setProtoKey(Lcom/reandroid/dex/key/ProtoKey;)V

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->setDefining(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public setParameterRegistersCount(I)V
    .locals 0

    return-void
.end method

.method public setProtoKey(Lcom/reandroid/dex/key/ProtoKey;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliMethod;->protoKey:Lcom/reandroid/dex/key/ProtoKey;

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method

.method public toDebugString()Ljava/lang/String;
    .locals 2

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 282
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 283
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    :cond_0
    const-string v1, "method = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 288
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
