.class public Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;
.super Lcom/reandroid/dex/dalvik/DalvikEnclosing;
.source "DalvikEnclosingClass.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/dalvik/DalvikEnclosing<",
        "Lcom/reandroid/dex/key/TypeKey;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V
    .locals 1

    .line 30
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;
    .locals 5

    .line 40
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 42
    instance-of v0, p0, Lcom/reandroid/dex/program/ClassProgram;

    if-eqz v0, :cond_0

    .line 43
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/program/ClassProgram;

    invoke-interface {v0}, Lcom/reandroid/dex/program/ClassProgram;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 46
    sget-object v0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    .line 48
    :cond_1
    sget-object v1, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

    const/4 v3, 0x1

    new-array v3, v3, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v4, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    .line 51
    invoke-static {v4, v0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 48
    invoke-static {v1, v2, v3}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 55
    :cond_2
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;
    .locals 1

    .line 34
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 35
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
