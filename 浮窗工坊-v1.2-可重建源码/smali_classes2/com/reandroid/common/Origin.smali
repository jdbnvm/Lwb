.class public Lcom/reandroid/common/Origin;
.super Ljava/lang/Object;
.source "Origin.java"


# instance fields
.field private final name:Ljava/lang/Object;

.field private parent:Lcom/reandroid/common/Origin;

.field private separator:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/reandroid/common/Origin;Ljava/lang/Object;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-string v0, ":"

    iput-object v0, p0, Lcom/reandroid/common/Origin;->separator:Ljava/lang/Object;

    .line 27
    iput-object p1, p0, Lcom/reandroid/common/Origin;->parent:Lcom/reandroid/common/Origin;

    .line 28
    iput-object p2, p0, Lcom/reandroid/common/Origin;->name:Ljava/lang/Object;

    return-void
.end method

.method public static createNew(Ljava/lang/Object;)Lcom/reandroid/common/Origin;
    .locals 1

    .line 96
    invoke-static {}, Lcom/reandroid/common/Origin;->newRoot()Lcom/reandroid/common/Origin;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/reandroid/common/Origin;->createChild(Ljava/lang/Object;)Lcom/reandroid/common/Origin;

    move-result-object p0

    return-object p0
.end method

.method public static newRoot()Lcom/reandroid/common/Origin;
    .locals 3

    .line 93
    new-instance v0, Lcom/reandroid/common/Origin;

    const/4 v1, 0x0

    sget-object v2, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/common/Origin;-><init>(Lcom/reandroid/common/Origin;Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public createChild(Ljava/lang/Object;)Lcom/reandroid/common/Origin;
    .locals 1

    .line 74
    new-instance v0, Lcom/reandroid/common/Origin;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/common/Origin;-><init>(Lcom/reandroid/common/Origin;Ljava/lang/Object;)V

    return-object v0
.end method

.method public getName()Ljava/lang/Object;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/reandroid/common/Origin;->name:Ljava/lang/Object;

    return-object p0
.end method

.method public getParent()Lcom/reandroid/common/Origin;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/common/Origin;->parent:Lcom/reandroid/common/Origin;

    return-object p0
.end method

.method public getSeparator()Ljava/lang/Object;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/common/Origin;->separator:Ljava/lang/Object;

    if-nez p0, :cond_0

    .line 47
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public isRoot()Z
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/common/Origin;->getParent()Lcom/reandroid/common/Origin;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setParent(Lcom/reandroid/common/Origin;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/reandroid/common/Origin;->parent:Lcom/reandroid/common/Origin;

    return-void
.end method

.method public setSeparator(Ljava/lang/Object;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/reandroid/common/Origin;->separator:Ljava/lang/Object;

    return-void
.end method

.method public toArray()[Lcom/reandroid/common/Origin;
    .locals 3

    const/4 v0, 0x0

    move-object v1, p0

    .line 58
    :goto_0
    invoke-virtual {v1}, Lcom/reandroid/common/Origin;->isRoot()Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 60
    invoke-virtual {v1}, Lcom/reandroid/common/Origin;->getParent()Lcom/reandroid/common/Origin;

    move-result-object v1

    goto :goto_0

    .line 62
    :cond_0
    new-array v1, v0, [Lcom/reandroid/common/Origin;

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_1

    .line 66
    aput-object p0, v1, v0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/common/Origin;->getParent()Lcom/reandroid/common/Origin;

    move-result-object p0

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_1
    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/common/Origin;->toArray()[Lcom/reandroid/common/Origin;

    move-result-object p0

    .line 81
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 83
    aget-object v3, p0, v2

    if-eqz v2, :cond_0

    .line 85
    invoke-virtual {v3}, Lcom/reandroid/common/Origin;->getSeparator()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 87
    :cond_0
    invoke-virtual {v3}, Lcom/reandroid/common/Origin;->getName()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 89
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
