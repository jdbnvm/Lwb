.class public Lcom/reandroid/dex/data/MethodParameterDef;
.super Ljava/lang/Object;
.source "MethodParameterDef.java"

# interfaces
.implements Lcom/reandroid/dex/common/DefIndex;
.implements Lcom/reandroid/dex/program/MethodParameter;
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# instance fields
.field private final index:I

.field private final methodDef:Lcom/reandroid/dex/data/MethodDef;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/data/MethodDef;I)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/reandroid/dex/data/MethodParameterDef;->methodDef:Lcom/reandroid/dex/data/MethodDef;

    .line 45
    iput p2, p0, Lcom/reandroid/dex/data/MethodParameterDef;->index:I

    return-void
.end method

.method private getTypeId()Lcom/reandroid/dex/id/TypeId;
    .locals 1

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getProtoId()Lcom/reandroid/dex/id/ProtoId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/id/ProtoId;->getParameter(I)Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDebugParameter()Lcom/reandroid/dex/debug/DebugParameterBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 216
    invoke-virtual {v0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 217
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v2

    .line 218
    invoke-virtual {v2}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v3

    if-nez v1, :cond_1

    if-nez v3, :cond_4

    .line 222
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v4, 0x70

    .line 224
    invoke-virtual {p1, v4}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getRegister()I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    if-eqz v1, :cond_2

    .line 227
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/debug/DebugParameterBlock;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 229
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getParameterisedTypeKey()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 231
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getComment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    goto :goto_1

    .line 233
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    :goto_1
    if-eqz v3, :cond_5

    :cond_4
    return-void

    .line 238
    :cond_5
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 239
    invoke-virtual {v2}, Lcom/reandroid/dex/key/AnnotationSetKey;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    .line 240
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public clearAnnotations()V
    .locals 1

    .line 82
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/MethodParameterDef;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method

.method public clearDebugParameter()V
    .locals 1

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/DebugInfo;->removeDebugParameter(I)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 254
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 257
    check-cast p1, Lcom/reandroid/dex/data/MethodParameterDef;

    .line 258
    iget v2, p0, Lcom/reandroid/dex/data/MethodParameterDef;->index:I

    iget v3, p1, Lcom/reandroid/dex/data/MethodParameterDef;->index:I

    if-ne v2, v3, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliMethodParameter;)V
    .locals 1

    const/4 v0, 0x1

    .line 188
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/MethodParameterDef;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliMethodParameter;Z)V

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliMethodParameter;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 191
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->hasAnnotations()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 192
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/MethodParameterDef;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    .line 194
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getDebugName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodParameterDef;->setDebugName(Ljava/lang/String;)V

    return-void
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotation(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getParameter(Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 64
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0, p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsDirectory;->getAnnotationValue(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDebugName()Ljava/lang/String;
    .locals 0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDebugParameter()Lcom/reandroid/dex/debug/DebugParameterBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/debug/DebugParameterBlock;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDebugParameter()Lcom/reandroid/dex/debug/DebugParameterBlock;
    .locals 1

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/DebugInfo;->getDebugParameter(I)Lcom/reandroid/dex/debug/DebugParameterBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefinitionIndex()I
    .locals 0

    .line 127
    iget p0, p0, Lcom/reandroid/dex/data/MethodParameterDef;->index:I

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getTypeId()Lcom/reandroid/dex/id/TypeId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/id/TypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethodDef()Lcom/reandroid/dex/data/MethodDef;
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/reandroid/dex/data/MethodParameterDef;->methodDef:Lcom/reandroid/dex/data/MethodDef;

    return-object p0
.end method

.method public getParameterisedTypeKey()Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 1

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getSignature()Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 203
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    .line 202
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->getProtoParameter(I)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 204
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isParametrisedType()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRegister()I
    .locals 2

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->isStatic()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 138
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/ProtoKey;->getRegister(I)I

    move-result p0

    add-int/2addr v1, p0

    return v1
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 263
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public hasAnnotations()Z
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/reandroid/dex/data/MethodParameterDef;->methodDef:Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/reandroid/dex/data/MethodParameterDef;->index:I

    add-int/2addr v0, p0

    return v0
.end method

.method public onRemoved()V
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->clearAnnotations()V

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->clearDebugParameter()V

    return-void
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 76
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object v0

    .line 77
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void

    .line 70
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 71
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->contains(Lcom/reandroid/dex/common/DefIndex;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 72
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateUniqueAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p1

    const/4 v0, 0x0

    .line 73
    invoke-virtual {p1, p0, v0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->put(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/key/AnnotationSetKey;)V

    :cond_1
    return-void
.end method

.method public setDebugName(Ljava/lang/String;)V
    .locals 2

    .line 159
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 162
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getMethodDef()Lcom/reandroid/dex/data/MethodDef;

    move-result-object v0

    .line 163
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object v1

    if-nez v1, :cond_2

    if-nez p1, :cond_1

    return-void

    .line 168
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/data/MethodDef;->getOrCreateDebugInfo()Lcom/reandroid/dex/data/DebugInfo;

    move-result-object v1

    :cond_2
    if-nez p1, :cond_3

    .line 171
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/data/DebugInfo;->removeDebugParameter(I)V

    return-void

    .line 175
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    .line 174
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/data/DebugInfo;->getOrCreateDebugParameter(I)Lcom/reandroid/dex/debug/DebugParameterBlock;

    move-result-object p0

    .line 176
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/debug/DebugParameterBlock;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 268
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
