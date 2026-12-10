.class public Lcom/reandroid/dex/dalvik/DalvikThrows;
.super Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.source "DalvikThrows.java"


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V
    .locals 1

    .line 27
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikThrows;
    .locals 5

    .line 78
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 79
    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v3, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    .line 82
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 79
    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 86
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikThrows;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikThrows;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikThrows;
    .locals 1

    .line 72
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikThrows;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikThrows;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 2

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikThrows;->getThrows()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayKey;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 33
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p1

    .line 34
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikThrows;->setThrows(Lcom/reandroid/dex/key/ArrayKey;)V

    :cond_0
    return-void
.end method

.method public contains(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikThrows;->getThrows()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikThrows;->getAnnotatedProgram()Lcom/reandroid/dex/program/MethodProgram;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotatedProgram()Lcom/reandroid/dex/program/MethodProgram;
    .locals 0

    .line 63
    invoke-super {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/program/MethodProgram;

    return-object p0
.end method

.method public getThrows()Lcom/reandroid/dex/key/ArrayKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 51
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikThrows;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 52
    instance-of v0, p0, Lcom/reandroid/dex/key/ArrayKey;

    if-nez v0, :cond_0

    .line 53
    invoke-static {}, Lcom/reandroid/dex/key/ArrayKey;->empty()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0

    .line 55
    :cond_0
    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 2

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikThrows;->getThrows()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    .line 42
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayKey;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 43
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p1

    .line 44
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikThrows;->setThrows(Lcom/reandroid/dex/key/ArrayKey;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setThrows(Lcom/reandroid/dex/key/ArrayKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    .line 58
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-static {p1}, Lcom/reandroid/dex/key/ArrayValueKey;->create(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikThrows;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikThrows;->getThrows()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, ", "

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
