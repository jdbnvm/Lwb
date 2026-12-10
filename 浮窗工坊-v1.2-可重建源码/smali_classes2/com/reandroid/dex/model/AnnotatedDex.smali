.class public interface abstract Lcom/reandroid/dex/model/AnnotatedDex;
.super Ljava/lang/Object;
.source "AnnotatedDex.java"

# interfaces
.implements Lcom/reandroid/dex/program/ProgramElement;


# virtual methods
.method public clearAnnotations()V
    .locals 0

    .line 55
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ProgramElement;->clearAnnotations()V

    return-void
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 43
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/ProgramElement;->getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 35
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ProgramElement;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 47
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/reandroid/dex/program/ProgramElement;->getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 31
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ProgramElement;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getProgramElement()Lcom/reandroid/dex/program/ProgramElement;
.end method

.method public hasAnnotations()Z
    .locals 0

    .line 51
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ProgramElement;->hasAnnotations()Z

    move-result p0

    return p0
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 0

    .line 39
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/ProgramElement;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method
