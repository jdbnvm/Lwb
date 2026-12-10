.class public Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;
.super Lcom/reandroid/dex/dalvik/DalvikEnclosing;
.source "DalvikEnclosingMethod.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/dalvik/DalvikEnclosing<",
        "Lcom/reandroid/dex/key/MethodKey;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V
    .locals 1

    .line 25
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikEnclosing;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;
    .locals 5

    .line 35
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 36
    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v3, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    sget-object v4, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    .line 39
    invoke-static {v3, v4}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 36
    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 43
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;
    .locals 1

    .line 29
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 30
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosingMethod;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
