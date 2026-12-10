.class public Lcom/reandroid/dex/model/DexMethodParameter;
.super Lcom/reandroid/dex/model/Dex;

# interfaces
.implements Lcom/reandroid/dex/model/AnnotatedDex;
.implements Lcom/reandroid/dex/program/MethodParameter;


# instance fields
.field private final dexMethod:Lcom/reandroid/dex/model/DexMethod;

.field private final parameterDef:Lcom/reandroid/dex/data/MethodParameterDef;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/data/MethodParameterDef;)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/model/Dex;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexMethodParameter;->dexMethod:Lcom/reandroid/dex/model/DexMethod;

    iput-object p2, p0, Lcom/reandroid/dex/model/DexMethodParameter;->parameterDef:Lcom/reandroid/dex/data/MethodParameterDef;

    return-void
.end method

.method public static create(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/model/DexMethodParameter;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    new-instance v0, Lcom/reandroid/dex/model/DexMethodParameter;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/DexMethodParameter;-><init>(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/data/MethodParameterDef;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodParameterDef;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethod;->getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    return-object p0
.end method

.method public getDebugName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDebugName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDefinitionIndex()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getDefinitionIndex()I

    move-result p0

    return p0
.end method

.method public getDexMethod()Lcom/reandroid/dex/model/DexMethod;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexMethodParameter;->dexMethod:Lcom/reandroid/dex/model/DexMethod;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/model/DexMethodParameter;->parameterDef:Lcom/reandroid/dex/data/MethodParameterDef;

    return-object p0
.end method

.method public bridge synthetic getProgramElement()Lcom/reandroid/dex/program/ProgramElement;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    return-object p0
.end method

.method public getRegister()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodParameterDef;->getRegister()I

    move-result p0

    return p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public isRemoved()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->isRemoved()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexMethod;->hasParameter(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public removeSelf()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexMethod;->removeParameter(I)V

    return-void
.end method

.method public setDebugName(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getProgramElement()Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodParameterDef;->setDebugName(Ljava/lang/String;)V

    return-void
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexMethodParameter;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method
