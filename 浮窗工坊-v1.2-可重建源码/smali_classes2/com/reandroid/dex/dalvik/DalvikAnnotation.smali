.class public Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.super Ljava/lang/Object;
.source "DalvikAnnotation.java"


# instance fields
.field private final annotatedProgram:Lcom/reandroid/dex/program/AnnotatedProgram;

.field private final annotationType:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method protected constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->annotatedProgram:Lcom/reandroid/dex/program/AnnotatedProgram;

    .line 31
    iput-object p2, p0, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->annotationType:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikAnnotation;
    .locals 1

    .line 114
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_AnnotationDefault:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;

    move-result-object p0

    return-object p0

    .line 117
    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 118
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;

    move-result-object p0

    return-object p0

    .line 120
    :cond_1
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 121
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;

    move-result-object p0

    return-object p0

    .line 123
    :cond_2
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 124
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object p0

    return-object p0

    .line 126
    :cond_3
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 127
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    return-object p0

    .line 129
    :cond_4
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 130
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    move-result-object p0

    return-object p0

    .line 132
    :cond_5
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 133
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikSignature;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;

    move-result-object p0

    return-object p0

    .line 135
    :cond_6
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 136
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikThrows;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikThrows;

    move-result-object p0

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikAnnotation;
    .locals 1

    .line 90
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;

    move-result-object p0

    return-object p0

    .line 93
    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 94
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;

    move-result-object p0

    return-object p0

    .line 96
    :cond_1
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 97
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object p0

    return-object p0

    .line 99
    :cond_2
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 100
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    return-object p0

    .line 102
    :cond_3
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 103
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    move-result-object p0

    return-object p0

    .line 105
    :cond_4
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 106
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikSignature;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikSignature;

    move-result-object p0

    return-object p0

    .line 108
    :cond_5
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 109
    invoke-static {p1}, Lcom/reandroid/dex/dalvik/DalvikThrows;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikThrows;

    move-result-object p0

    return-object p0

    :cond_6
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->annotatedProgram:Lcom/reandroid/dex/program/AnnotatedProgram;

    return-object p0
.end method

.method public getAnnotationType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->annotationType:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateKey()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 3

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    if-nez v0, :cond_0

    .line 51
    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    .line 52
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->setKey(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    :cond_0
    return-object v0
.end method

.method public isRemoved()Z
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public removeSelf()V
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->removeAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/AnnotationItemKey;)V
    .locals 3

    if-nez p1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->removeAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    return-void

    .line 41
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    return-void

    .line 42
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Different annotation type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotationType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-nez p0, :cond_0

    .line 84
    const-string p0, "# REMOVED"

    return-object p0

    .line 86
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getOrCreateKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->add(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->setKey(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    return-void
.end method
