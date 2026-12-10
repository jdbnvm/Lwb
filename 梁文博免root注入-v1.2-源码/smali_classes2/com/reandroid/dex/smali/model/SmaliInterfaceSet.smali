.class public Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;
.super Lcom/reandroid/dex/smali/model/SmaliSet;

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSet<",
        "Lcom/reandroid/dex/smali/model/SmaliInterface;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliRegion;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/smali/model/SmaliInterface;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    return-void
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;-><init>()V

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    const-string v0, "interfaces"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public createNew()Lcom/reandroid/dex/smali/model/SmaliInterface;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInterface;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInterface;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    return-object v0
.end method

.method bridge synthetic createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliInterface;

    move-result-object p0

    return-object p0
.end method

.method createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliInterface;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    if-eq p1, p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliInterface;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInterface;-><init>()V

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeListKey;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->size()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0

    :cond_0
    new-array v1, v0, [Lcom/reandroid/dex/key/TypeKey;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliInterface;

    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliInterface;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lcom/reandroid/dex/key/TypeListKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->IMPLEMENTS:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->clear()V

    if-eqz p1, :cond_0

    check-cast p1, Lcom/reandroid/dex/key/TypeListKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeListKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInterfaceSet;->createNew()Lcom/reandroid/dex/smali/model/SmaliInterface;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/TypeListKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/smali/model/SmaliInterface;->setKey(Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
