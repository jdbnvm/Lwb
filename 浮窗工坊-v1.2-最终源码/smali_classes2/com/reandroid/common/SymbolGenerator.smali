.class public Lcom/reandroid/common/SymbolGenerator;
.super Ljava/lang/Object;
.source "SymbolGenerator.java"


# instance fields
.field private final characters:[C

.field private final lowercaseAndSuffix:I

.field private final reservedNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final suffixLength:I

.field private final totalCharacters:I


# direct methods
.method public constructor <init>([CII)V
    .locals 1

    .line 41
    invoke-static {}, Lcom/reandroid/common/SymbolGenerator;->loadDefaultReservedNames()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/reandroid/common/SymbolGenerator;-><init>([CIILjava/util/Set;)V

    return-void
.end method

.method public constructor <init>([CIILjava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/common/SymbolGenerator;->characters:[C

    .line 35
    array-length p1, p1

    iput p1, p0, Lcom/reandroid/common/SymbolGenerator;->totalCharacters:I

    add-int/2addr p2, p3

    .line 36
    iput p2, p0, Lcom/reandroid/common/SymbolGenerator;->lowercaseAndSuffix:I

    .line 37
    iput p3, p0, Lcom/reandroid/common/SymbolGenerator;->suffixLength:I

    .line 38
    iput-object p4, p0, Lcom/reandroid/common/SymbolGenerator;->reservedNames:Ljava/util/Set;

    return-void
.end method

.method private static loadDefaultReservedNames()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/16 v0, 0xc

    .line 96
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "boolean"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "byte"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "char"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "double"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "float"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "int"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "long"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "short"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "void"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "it"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "by"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "class"

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->newHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addReserved(Ljava/lang/String;)V
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/reandroid/common/SymbolGenerator;->reservedNames:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearReserved()V
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/reandroid/common/SymbolGenerator;->reservedNames:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public generate(IZ)Ljava/lang/String;
    .locals 11

    const/4 v0, 0x1

    add-int/2addr p1, v0

    if-eqz p2, :cond_0

    .line 53
    iget v1, p0, Lcom/reandroid/common/SymbolGenerator;->totalCharacters:I

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/reandroid/common/SymbolGenerator;->lowercaseAndSuffix:I

    .line 54
    :goto_0
    iget v2, p0, Lcom/reandroid/common/SymbolGenerator;->suffixLength:I

    sub-int v2, v1, v2

    move v3, p1

    move v5, v0

    move v4, v2

    :goto_1
    if-le v3, v4, :cond_1

    add-int/lit8 v3, v3, -0x1

    .line 58
    div-int/2addr v3, v4

    add-int/lit8 v5, v5, 0x1

    move v4, v1

    goto :goto_1

    .line 62
    :cond_1
    new-array v3, v5, [C

    .line 68
    iget v4, p0, Lcom/reandroid/common/SymbolGenerator;->suffixLength:I

    const/4 v5, 0x0

    move v6, p1

    move v7, v5

    .line 74
    :goto_2
    iget-object v8, p0, Lcom/reandroid/common/SymbolGenerator;->characters:[C

    if-le v6, v2, :cond_2

    add-int/lit8 v9, v7, 0x1

    add-int/lit8 v6, v6, -0x1

    .line 69
    rem-int v10, v6, v2

    add-int/2addr v10, v4

    aget-char v4, v8, v10

    aput-char v4, v3, v7

    .line 70
    div-int/2addr v6, v2

    move v2, v1

    move v4, v5

    move v7, v9

    goto :goto_2

    :cond_2
    sub-int/2addr v6, v0

    add-int/2addr v6, v4

    .line 74
    aget-char v0, v8, v6

    aput-char v0, v3, v7

    .line 76
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/String;-><init>([C)V

    .line 77
    invoke-virtual {p0, v0}, Lcom/reandroid/common/SymbolGenerator;->isReserved(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 78
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/common/SymbolGenerator;->generate(IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method public generateLowercase(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/common/SymbolGenerator;->generate(IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public generateMixedCase(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 48
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/common/SymbolGenerator;->generate(IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isReserved(Ljava/lang/String;)Z
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/reandroid/common/SymbolGenerator;->reservedNames:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public removeReserved(Ljava/lang/String;)Z
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/reandroid/common/SymbolGenerator;->reservedNames:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
