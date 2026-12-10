.class public Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;
.super Lcom/reandroid/dex/smali/model/SmaliSet;
.source "SmaliAnnotationSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSet<",
        "Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    return-void
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;-><init>()V

    .line 126
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 127
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V
    .locals 1

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->getOrCreate(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public addAnnotations(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)V"
        }
    .end annotation

    .line 53
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 54
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public asAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;
    .locals 1

    .line 88
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;

    invoke-direct {v0, p0, p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet$1;-><init>(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    return-object v0
.end method

.method public createNew()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;
    .locals 1

    .line 82
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;-><init>()V

    .line 83
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    return-object v0
.end method

.method bridge synthetic createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p0

    return-object p0
.end method

.method createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;
    .locals 2

    .line 113
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 p0, 0x0

    .line 114
    invoke-static {p1, p0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    .line 115
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    const/4 v1, 0x0

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq p0, v0, :cond_0

    return-object v1

    .line 118
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 119
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;

    return-object v1

    .line 122
    :cond_1
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;-><init>()V

    return-object p0
.end method

.method public get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;
    .locals 4

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 74
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    .line 75
    invoke-virtual {v2}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 4

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->size()I

    move-result v0

    .line 39
    new-array v1, v0, [Lcom/reandroid/dex/key/AnnotationItemKey;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 41
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 43
    :cond_0
    invoke-static {v1}, Lcom/reandroid/dex/key/AnnotationSetKey;->of([Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;
    .locals 1

    .line 61
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->createNew()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p0

    .line 64
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    return-object p0

    :cond_0
    return-object v0
.end method

.method public hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->clear()V

    .line 47
    check-cast p1, Lcom/reandroid/dex/key/AnnotationSetKey;

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/AnnotationItemKey;

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->createNew()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method
