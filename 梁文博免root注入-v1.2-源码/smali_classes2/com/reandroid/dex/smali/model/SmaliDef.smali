.class public abstract Lcom/reandroid/dex/smali/model/SmaliDef;
.super Lcom/reandroid/dex/smali/model/Smali;

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleProgram;
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# instance fields
.field private accessFlagsValue:I

.field private annotation:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

.field private defining:Lcom/reandroid/dex/key/TypeKey;

.field private name:Lcom/reandroid/dex/key/StringKey;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    return-void
.end method

.method private getDefSet()Lcom/reandroid/dex/smali/model/SmaliDefSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliDefSet<",
            "*>;"
        }
    .end annotation

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliDefSet;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliDefSet;

    return-object p0
.end method


# virtual methods
.method public addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    return-void
.end method

.method public clearAnnotations()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliDef;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    return-void
.end method

.method public getAccessFlagsValue()I
    .locals 0

    iget p0, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->accessFlagsValue:I

    return p0
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->annotation:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    return-object p0
.end method

.method public getAnnotationSetKey()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefining()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getDefSet()Lcom/reandroid/dex/smali/model/SmaliDefSet;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->defining:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_1
    return-object v0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/ProgramKey;
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->name:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliDef;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    :cond_0
    return-object v0
.end method

.method public getSmaliClass()Lcom/reandroid/dex/smali/model/SmaliClass;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliClass;

    return-object p0

    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliDef;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliClass;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public hasAnnotation()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAnnotations()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setAccessFlags(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/dex/common/AccessFlag;->combineAccessFlags(Ljava/util/Iterator;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDef;->setAccessFlagsValue(I)V

    return-void
.end method

.method public setAccessFlags([Lcom/reandroid/dex/common/AccessFlag;)V
    .locals 0

    invoke-static {p1}, Lcom/reandroid/dex/common/Modifier;->combineValues([Lcom/reandroid/dex/common/Modifier;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDef;->setAccessFlagsValue(I)V

    return-void
.end method

.method public setAccessFlagsValue(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->accessFlagsValue:I

    return-void
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDef;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    return-void
.end method

.method public setAnnotation(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDef;->getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->addAnnotations(Ljava/util/Iterator;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDef;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    return-void
.end method

.method public setDefining(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->defining:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->name:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDef;->setName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->annotation:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDef;->annotation:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    if-eqz v0, :cond_1

    if-eq v0, p1, :cond_1

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_1
    return-void
.end method
