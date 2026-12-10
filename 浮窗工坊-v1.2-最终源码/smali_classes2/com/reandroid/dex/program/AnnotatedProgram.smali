.class public interface abstract Lcom/reandroid/dex/program/AnnotatedProgram;
.super Ljava/lang/Object;
.source "AnnotatedProgram.java"


# virtual methods
.method public addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V
    .locals 1

    .line 32
    invoke-interface {p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->add(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/AnnotatedProgram;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method

.method public abstract clearAnnotations()V
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 51
    invoke-interface {p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 54
    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 56
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->getValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 48
    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAnnotations()Z
    .locals 0

    .line 45
    invoke-interface {p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public removeAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 62
    invoke-interface {p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    .line 63
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p1

    .line 64
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_0
    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/AnnotatedProgram;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    const/4 p0, 0x1

    return p0
.end method

.method public removeAnnotationIf(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)Z"
        }
    .end annotation

    .line 35
    invoke-interface {p0}, Lcom/reandroid/dex/program/AnnotatedProgram;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    .line 36
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p1

    .line 37
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 40
    :cond_0
    invoke-interface {p0, p1}, Lcom/reandroid/dex/program/AnnotatedProgram;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    const/4 p0, 0x1

    return p0
.end method

.method public abstract setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
.end method
