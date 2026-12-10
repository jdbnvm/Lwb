.class public Lcom/reandroid/dex/key/AnnotationSetKey;
.super Lcom/reandroid/dex/key/AnnotationsKey;
.source "AnnotationSetKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/key/AnnotationsKey<",
        "Lcom/reandroid/dex/key/AnnotationItemKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/dex/key/AnnotationSetKey;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Lcom/reandroid/dex/key/AnnotationSetKey;

    sget-object v1, Lcom/reandroid/dex/key/AnnotationSetKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/AnnotationSetKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    sput-object v0, Lcom/reandroid/dex/key/AnnotationSetKey;->EMPTY:Lcom/reandroid/dex/key/AnnotationSetKey;

    return-void
.end method

.method private constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 1

    const/4 v0, 0x1

    .line 34
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/key/AnnotationsKey;-><init>([Lcom/reandroid/dex/key/Key;Z)V

    return-void
.end method

.method private addUnchecked(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 184
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public static combine(Ljava/util/Iterator;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/AnnotationSetKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationSetKey;"
        }
    .end annotation

    .line 284
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    .line 285
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 286
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/AnnotationsKey;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/AnnotationSetKey;->merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static create(Ljava/util/Iterator;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationSetKey;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 271
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 272
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-nez v0, :cond_0

    .line 274
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 276
    :cond_0
    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-nez v0, :cond_2

    .line 279
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 281
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    new-array p0, p0, [Lcom/reandroid/dex/key/Key;

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method private static createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    if-eqz p0, :cond_1

    .line 260
    array-length v0, p0

    if-eqz v0, :cond_1

    .line 263
    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->removeNulls([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 264
    array-length v0, p0

    if-nez v0, :cond_0

    .line 265
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 267
    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/AnnotationSetKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/AnnotationSetKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-object v0

    .line 261
    :cond_1
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public static empty()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 254
    sget-object v0, Lcom/reandroid/dex/key/AnnotationSetKey;->EMPTY:Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object v0
.end method

.method static synthetic lambda$remove$0(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/AnnotationItemKey;)Z
    .locals 0

    .line 199
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->equalsType(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public static varargs of([Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 257
    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    if-nez p1, :cond_0

    return-object p0

    .line 179
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    .line 180
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->addUnchecked(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->sorted()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->add(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public addAll(Ljava/util/Iterator;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationSetKey;"
        }
    .end annotation

    .line 169
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 170
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->add(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 248
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 249
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public appendClass(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 233
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 234
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 235
    const-string v1, "annotations"

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendCommentNewLine(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    if-eqz v1, :cond_0

    .line 238
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 240
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 241
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public changeType(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 62
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p0

    .line 66
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 67
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->changeType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 68
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->sorted()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public clearDuplicates()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 211
    invoke-super {p0}, Lcom/reandroid/dex/key/AnnotationsKey;->clearDuplicates()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationSetKey;"
        }
    .end annotation

    .line 215
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic clearDuplicates()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->clearDuplicates()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public contains(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 4

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 130
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-eqz v3, :cond_0

    .line 131
    invoke-virtual {v3}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public containsElement(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Z
    .locals 0

    .line 121
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 123
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->containsElement(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 4

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 140
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-eqz v2, :cond_0

    .line 141
    invoke-virtual {v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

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

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 116
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 2

    .line 106
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object p0

    .line 110
    :cond_0
    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->BUILD:Lcom/reandroid/dex/common/AnnotationVisibility;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-static {v0, p1, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 111
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->add(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->sorted()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 90
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->getOrCreate(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    .line 91
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 92
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 93
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 94
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getTypes()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/key/AnnotationSetKey$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/key/AnnotationSetKey$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 165
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->add(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "+",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationSetKey;"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 150
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationsKey;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    check-cast p1, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p1

    .line 157
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationsKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 159
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/AnnotationsKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/AnnotationSetKey;->add(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public bridge synthetic merge(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0

    .line 29
    check-cast p2, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->merge(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationsKey;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->merge(Lcom/reandroid/dex/key/AnnotationsKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 220
    invoke-static {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 192
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->remove(I)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 188
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 199
    new-instance v0, Lcom/reandroid/dex/key/AnnotationSetKey$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->remove(I)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->remove(Lcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public removeElement(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 52
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p0

    .line 56
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 57
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->remove(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 58
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public removeElementIf(Lcom/reandroid/dex/key/TypeKey;Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationElementKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationSetKey;"
        }
    .end annotation

    .line 42
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p0

    .line 46
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 47
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 48
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationItemKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationSetKey;"
        }
    .end annotation

    .line 196
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/AnnotationsKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public renameElement(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 72
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p0

    .line 76
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 77
    invoke-virtual {p1, p2, p3}, Lcom/reandroid/dex/key/AnnotationItemKey;->rename(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 78
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 225
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationsKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 203
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationsKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    check-cast p2, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 82
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->getOrCreate(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    .line 83
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 84
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 85
    invoke-virtual {p1, p2, p3}, Lcom/reandroid/dex/key/AnnotationItemKey;->setValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 86
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public setVisibility(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/common/AnnotationVisibility;)Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 97
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p0

    .line 101
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 102
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->changeVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    .line 103
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->set(ILcom/reandroid/dex/key/AnnotationItemKey;)Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public sorted()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 207
    invoke-super {p0}, Lcom/reandroid/dex/key/AnnotationsKey;->sorted()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    return-object p0
.end method

.method public bridge synthetic sorted()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->sorted()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method
