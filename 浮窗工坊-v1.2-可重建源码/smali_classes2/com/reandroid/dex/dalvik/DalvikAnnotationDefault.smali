.class public Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;
.super Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.source "DalvikAnnotationDefault.java"


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/program/ClassProgram;)V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_AnnotationDefault:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;
    .locals 8

    .line 87
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_AnnotationDefault:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 88
    instance-of v0, p0, Lcom/reandroid/dex/program/ClassProgram;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 91
    :cond_0
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/program/ClassProgram;

    .line 92
    sget-object v2, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v3, Lcom/reandroid/dex/key/TypeKey;->DALVIK_AnnotationDefault:Lcom/reandroid/dex/key/TypeKey;

    const/4 v4, 0x1

    new-array v4, v4, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v5, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    .line 96
    invoke-interface {v0}, Lcom/reandroid/dex/program/ClassProgram;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    const/4 v6, 0x0

    new-array v7, v6, [Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-static {v1, v0, v7}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    .line 95
    invoke-static {v5, v0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    aput-object v0, v4, v6

    .line 92
    invoke-static {v2, v3, v4}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 99
    :cond_1
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;
    .locals 1

    .line 79
    instance-of v0, p0, Lcom/reandroid/dex/program/ClassProgram;

    if-eqz v0, :cond_0

    .line 80
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_AnnotationDefault:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;

    check-cast p0, Lcom/reandroid/dex/program/ClassProgram;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;-><init>(Lcom/reandroid/dex/program/ClassProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getAnnotatedProgram()Lcom/reandroid/dex/program/ClassProgram;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotatedProgram()Lcom/reandroid/dex/program/ClassProgram;
    .locals 0

    .line 66
    invoke-super {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/program/ClassProgram;

    return-object p0
.end method

.method public getSubAnnotation()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 3

    .line 57
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 58
    instance-of v1, v0, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-nez v1, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getAnnotatedProgram()Lcom/reandroid/dex/program/ClassProgram;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/program/ClassProgram;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/reandroid/dex/key/AnnotationElementKey;

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    .line 60
    sget-object v1, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    .line 62
    :cond_0
    check-cast v0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object v0
.end method

.method public getValue(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getSubAnnotation()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationElementKey;

    if-eqz p0, :cond_0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getSubAnnotation()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public remove(Ljava/lang/String;)V
    .locals 2

    .line 51
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getSubAnnotation()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->remove(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 48
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getSubAnnotation()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->setValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getSubAnnotation()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 71
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-nez p0, :cond_0

    .line 73
    const-string p0, "NULL subannotation"

    return-object p0

    .line 75
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public values()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/AnnotationElementKey;",
            ">;"
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotationDefault;->getSubAnnotation()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
