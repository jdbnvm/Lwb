.class public Lcom/reandroid/dex/dalvik/DalvikSignature;
.super Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.source "DalvikSignature.java"


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V
    .locals 1

    .line 28
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;
    .locals 5

    .line 77
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 78
    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v3, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    .line 81
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 78
    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 85
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;

    move-result-object p0

    return-object p0
.end method

.method public static getSignature(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 0

    .line 88
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getSignature()Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;
    .locals 1

    .line 71
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikSignature;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getArrayKey()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayValueKey;

    if-nez p0, :cond_0

    .line 38
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getSignature()Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->values()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, ""

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public replace(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getSignature()Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 61
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/DalvikSignatureKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikSignature;->setSignature(Lcom/reandroid/dex/key/DalvikSignatureKey;)V

    :cond_0
    return-void
.end method

.method public setArrayKey(Lcom/reandroid/dex/key/ArrayValueKey;)V
    .locals 2

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->add(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikSignature;->setKey(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    return-void
.end method

.method public setSignature(Lcom/reandroid/dex/key/DalvikSignatureKey;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DalvikSignatureKey;->toStringValues()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikSignature;->setArrayKey(Lcom/reandroid/dex/key/ArrayValueKey;)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public values()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getArrayKey()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->stringValuesIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
