.class public Lcom/reandroid/dex/smali/model/SmaliMethodSet;
.super Lcom/reandroid/dex/smali/model/SmaliDefSet;
.source "SmaliMethodSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliDefSet<",
        "Lcom/reandroid/dex/smali/model/SmaliMethod;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;-><init>()V

    return-void
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliMethodSet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliMethodSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;-><init>()V

    .line 111
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 112
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->isEmpty()Z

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

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 87
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 88
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLineDouble()V

    if-nez v2, :cond_0

    .line 90
    const-string v2, "direct methods"

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 93
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move v2, v4

    goto :goto_0

    .line 97
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object p0

    .line 98
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 99
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLineDouble()V

    if-nez v1, :cond_2

    .line 101
    const-string v0, "virtual methods"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 104
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    move v1, v4

    goto :goto_1

    :cond_3
    return-void
.end method

.method bridge synthetic createNew()Lcom/reandroid/dex/smali/model/SmaliDef;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->createNew()Lcom/reandroid/dex/smali/model/SmaliMethod;

    move-result-object p0

    return-object p0
.end method

.method createNew()Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 0

    .line 45
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;-><init>()V

    return-object p0
.end method

.method public get(Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 4

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 56
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliMethod;

    .line 57
    invoke-virtual {v2, p1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->matches(Lcom/reandroid/dex/key/MethodKey;)Z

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

.method public get(Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 4

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 66
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliMethod;

    .line 67
    invoke-virtual {v2, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliMethod;->matches(Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Z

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

.method public get(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliMethod;
    .locals 4

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 76
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliMethod;

    .line 77
    invoke-virtual {v2, p1, p2, p3}, Lcom/reandroid/dex/smali/model/SmaliMethod;->matches(Ljava/lang/String;Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Z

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

.method public getDirectMethods()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethod;",
            ">;"
        }
    .end annotation

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliMethodSet$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 49
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliMethod;",
            ">;"
        }
    .end annotation

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliMethodSet$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliMethodSet$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
