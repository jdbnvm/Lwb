.class public Lcom/reandroid/dex/smali/model/SmaliFieldSet;
.super Lcom/reandroid/dex/smali/model/SmaliDefSet;
.source "SmaliFieldSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliDefSet<",
        "Lcom/reandroid/dex/smali/model/SmaliField;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;-><init>()V

    return-void
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliFieldSet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliFieldSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;-><init>()V

    .line 76
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 77
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 43
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLineDouble()V

    if-nez v2, :cond_0

    .line 46
    const-string v2, "static fields"

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 49
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliField;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move v2, v4

    goto :goto_0

    .line 53
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->getInstanceFields()Ljava/util/Iterator;

    move-result-object p0

    .line 54
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLineDouble()V

    if-nez v1, :cond_2

    .line 57
    const-string v0, "instance fields"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 60
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliField;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliField;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move v1, v4

    goto :goto_1

    :cond_3
    return-void
.end method

.method bridge synthetic createNew()Lcom/reandroid/dex/smali/model/SmaliDef;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->createNew()Lcom/reandroid/dex/smali/model/SmaliField;

    move-result-object p0

    return-object p0
.end method

.method createNew()Lcom/reandroid/dex/smali/model/SmaliField;
    .locals 0

    .line 67
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliField;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliField;-><init>()V

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliField;",
            ">;"
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliFieldSet$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 71
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliField;",
            ">;"
        }
    .end annotation

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliFieldSet$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliFieldSet$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
