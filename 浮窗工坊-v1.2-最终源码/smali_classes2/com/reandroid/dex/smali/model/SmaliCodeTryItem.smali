.class public Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;
.super Lcom/reandroid/dex/smali/model/SmaliCode;
.source "SmaliCodeTryItem.java"


# instance fields
.field private catchAll:Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;

.field private final catchSet:Lcom/reandroid/dex/smali/model/SmaliSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "Lcom/reandroid/dex/smali/model/SmaliCodeCatch;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    .line 34
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->catchSet:Lcom/reandroid/dex/smali/model/SmaliSet;

    .line 35
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method private isDifferentGroup(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)Z
    .locals 0

    .line 131
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->pickStartLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;->getStart()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliLabel;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private parseCatchAll(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    .line 118
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 119
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH_ALL:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v1, :cond_1

    .line 120
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;-><init>()V

    .line 121
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    .line 122
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 123
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->isDifferentGroup(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 124
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-void

    .line 126
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->setCatchAll(Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;)V

    :cond_1
    return-void
.end method

.method private parseCatches(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCatchSet()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    const/4 v1, 0x0

    .line 102
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v2

    .line 103
    :goto_0
    sget-object v3, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v2, v3, :cond_1

    .line 104
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    .line 105
    new-instance v3, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;

    invoke-direct {v3}, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;-><init>()V

    .line 106
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 107
    invoke-direct {p0, v3}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->isDifferentGroup(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 108
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-void

    .line 111
    :cond_0
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/smali/model/SmaliSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    .line 112
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 113
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v2

    goto :goto_0

    :cond_1
    return-void
.end method

.method private pickStartLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;
    .locals 2

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCatchSet()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 74
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;->getStart()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    return-object p0

    .line 77
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCatchAll()Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;->getStart()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    return-object p0

    :cond_1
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

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCatchSet()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;)V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCatchAll()Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 89
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 90
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    return-void
.end method

.method public getAddress()I
    .locals 2

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 51
    :cond_0
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(I)Ljava/util/Iterator;

    move-result-object p0

    .line 52
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    .line 53
    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    .line 52
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    if-eqz p0, :cond_1

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method public getCatchAll()Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->catchAll:Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;

    return-object p0
.end method

.method public getCatchSet()Lcom/reandroid/dex/smali/model/SmaliSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "Lcom/reandroid/dex/smali/model/SmaliCodeCatch;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->catchSet:Lcom/reandroid/dex/smali/model/SmaliSet;

    return-object p0
.end method

.method public getStartAddress()I
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->pickStartLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->parseCatches(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 97
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->parseCatchAll(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public setCatchAll(Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->catchAll:Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;

    if-eqz p1, :cond_0

    .line 66
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method
