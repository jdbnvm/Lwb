.class public Lorg/jf/dexlib2/dexbacked/raw/CdexDebugOffsetTable;
.super Ljava/lang/Object;
.source "CdexDebugOffsetTable.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static annotate(Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;Lorg/jf/dexlib2/dexbacked/DexBuffer;)V
    .locals 14

    .line 71
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->getCursor()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object p1

    const/16 v0, 0x2003

    .line 73
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->getAnnotator(I)Lorg/jf/dexlib2/dexbacked/raw/SectionAnnotator;

    move-result-object v0

    .line 75
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    .line 78
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    add-int/lit8 v5, v3, 0x10

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "Offset chuck for methods %d-%d"

    invoke-virtual {p0, v2, v6, v4}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 79
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->indent()V

    .line 81
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v4

    shl-int/lit8 v4, v4, 0x8

    .line 82
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v6

    or-int/2addr v4, v6

    .line 83
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move v7, v2

    :goto_1
    const/16 v8, 0x10

    if-ge v7, v8, :cond_0

    shr-int v8, v4, v7

    and-int/lit8 v8, v8, 0x1

    .line 85
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 87
    :cond_0
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x2

    const-string v9, "bitmask: 0b%s"

    invoke-virtual {p0, v7, v9, v6}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 89
    iget-object v6, p0, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    check-cast v6, Lorg/jf/dexlib2/dexbacked/CDexBackedDexFile;

    invoke-virtual {v6}, Lorg/jf/dexlib2/dexbacked/CDexBackedDexFile;->getDebugInfoBase()I

    move-result v6

    move v7, v2

    :goto_2
    if-ge v7, v8, :cond_2

    and-int/lit8 v9, v4, 0x1

    if-eqz v9, :cond_1

    .line 92
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readBigUleb128()I

    move-result v9

    add-int/2addr v6, v9

    .line 96
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v10

    add-int v11, v3, v7

    .line 97
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 98
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v12, v9, v13}, [Ljava/lang/Object;

    move-result-object v9

    .line 96
    const-string v12, "[method_id: %d]: offset_delta: %d  (offset=0x%x)"

    invoke-virtual {p0, v10, v12, v9}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->annotateTo(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 100
    iget-object v9, p0, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 101
    invoke-virtual {v9}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v9

    invoke-virtual {v9, v11}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodReference;

    invoke-virtual {v9}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodReference;->toString()Ljava/lang/String;

    move-result-object v9

    .line 100
    invoke-virtual {v0, v6, v9}, Lorg/jf/dexlib2/dexbacked/raw/SectionAnnotator;->setItemIdentity(ILjava/lang/String;)V

    :cond_1
    shr-int/lit8 v4, v4, 0x1

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 107
    :cond_2
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;->deindent()V

    move v3, v5

    goto/16 :goto_0

    :cond_3
    return-void
.end method
