.class public Lcom/reandroid/dex/key/AnnotationGroupKey;
.super Lcom/reandroid/dex/key/AnnotationsKey;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/key/AnnotationsKey<",
        "Lcom/reandroid/dex/key/AnnotationSetKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/dex/key/AnnotationGroupKey;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    sget-object v1, Lcom/reandroid/dex/key/AnnotationGroupKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/AnnotationGroupKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    sput-object v0, Lcom/reandroid/dex/key/AnnotationGroupKey;->EMPTY:Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-void
.end method

.method private constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/key/AnnotationsKey;-><init>([Lcom/reandroid/dex/key/Key;Z)V

    return-void
.end method

.method private static checkBlank(Lcom/reandroid/dex/key/AnnotationGroupKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->isBlank()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public static combine(Ljava/util/Iterator;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/AnnotationGroupKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationGroupKey;"
        }
    .end annotation

    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/AnnotationsKey;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object v0

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 4

    if-eqz p0, :cond_3

    array-length v0, p0

    if-eqz v0, :cond_3

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p0, v2

    if-nez v3, :cond_1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v1

    :cond_0
    aput-object v1, p0, v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->createNonNull([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method private static createNonNull([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public static empty()Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    sget-object v0, Lcom/reandroid/dex/key/AnnotationGroupKey;->EMPTY:Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object v0
.end method

.method public static empty(I)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    if-nez p0, :cond_0

    sget-object p0, Lcom/reandroid/dex/key/AnnotationGroupKey;->EMPTY:Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object p0

    :cond_0
    new-array p0, p0, [Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public static varargs of([Lcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object p0
.end method

.method public bridge synthetic add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    check-cast p1, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->add(Lcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public append(Lcom/reandroid/dex/program/MethodProgram;Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Lcom/reandroid/dex/program/MethodProgram;->isStatic()Z

    move-result v0

    invoke-interface {p1}, Lcom/reandroid/dex/program/MethodProgram;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->append(ZLcom/reandroid/dex/key/ProtoKey;Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-array v0, v0, [Lcom/reandroid/dex/key/TypeKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ArrayUtil;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    invoke-static {v1, v0}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->append(ZLcom/reandroid/dex/key/ProtoKey;Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public append(ZLcom/reandroid/dex/key/ProtoKey;Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->isBlank()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->size()I

    move-result v0

    invoke-virtual {p2}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v0

    xor-int/lit8 p1, p1, 0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->get(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p3}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    sget-object v3, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v3, p3}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v3, 0x70

    invoke-virtual {p3, v3}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/ProtoKey;->getRegister(I)I

    move-result v3

    add-int/2addr v3, p1

    invoke-virtual {p3, v3}, Lcom/reandroid/dex/smali/SmaliWriter;->appendInteger(I)V

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/key/ProtoKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    invoke-virtual {v2, p3}, Lcom/reandroid/dex/key/AnnotationSetKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p3}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v2, p3}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public clearAt(I)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->set(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public clearDuplicates()Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->getElements()[Lcom/reandroid/dex/key/Key;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    check-cast v4, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-virtual {v4}, Lcom/reandroid/dex/key/AnnotationSetKey;->clearDuplicates()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v5

    if-eq v4, v5, :cond_1

    if-nez v2, :cond_0

    invoke-virtual {v0}, [Lcom/reandroid/dex/key/Key;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/reandroid/dex/key/Key;

    :cond_0
    aput-object v5, v2, v3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->checkBlank(Lcom/reandroid/dex/key/AnnotationGroupKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-static {v2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->createNonNull([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->checkBlank(Lcom/reandroid/dex/key/AnnotationGroupKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationSetKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationGroupKey;"
        }
    .end annotation

    return-object p0
.end method

.method public bridge synthetic clearDuplicates()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->clearDuplicates()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic get(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->get(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrEmpty(I)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->get(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public isBlank()Z
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->get(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public merge(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->getOrEmpty(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->set(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "+",
            "Lcom/reandroid/dex/key/AnnotationSetKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationGroupKey;"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationsKey;->isBlank()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->isBlank()Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p1, Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object p1

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationsKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/AnnotationsKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->merge(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public bridge synthetic merge(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0

    check-cast p2, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->merge(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    invoke-static {p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->remove(I)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->remove(I)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    check-cast p1, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->remove(Lcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationsKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 5

    if-nez p2, :cond_0

    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p2

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationsKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->checkBlank(Lcom/reandroid/dex/key/AnnotationGroupKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->isBlank()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v1, p1, 0x1

    new-array v2, v1, [Lcom/reandroid/dex/key/Key;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/AnnotationGroupKey;->get(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    :goto_1
    if-ge v0, v1, :cond_4

    aput-object p0, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    aput-object p2, v2, p1

    invoke-static {v2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->createNonNull([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    check-cast p2, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->set(ILcom/reandroid/dex/key/AnnotationSetKey;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public setParametersCount(I)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->isBlank()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->setSize(I)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public setSize(I)Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->size()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-object p0

    :cond_0
    if-nez p1, :cond_1

    invoke-static {}, Lcom/reandroid/dex/key/AnnotationGroupKey;->empty()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0

    :cond_1
    new-array v1, p1, [Lcom/reandroid/dex/key/Key;

    invoke-static {v0, p1}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/AnnotationGroupKey;->get(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_1
    if-ge v0, p1, :cond_4

    if-nez p0, :cond_3

    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    :cond_3
    aput-object p0, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lcom/reandroid/dex/key/AnnotationGroupKey;->createNonNull([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public sorted()Lcom/reandroid/dex/key/AnnotationGroupKey;
    .locals 0

    return-object p0
.end method

.method public bridge synthetic sorted()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationGroupKey;->sorted()Lcom/reandroid/dex/key/AnnotationGroupKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
