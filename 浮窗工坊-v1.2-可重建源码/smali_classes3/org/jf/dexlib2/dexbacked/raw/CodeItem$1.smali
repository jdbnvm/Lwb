.class Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1;
.super Lorg/jf/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator;
.source "CodeItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->makeAnnotatorForCDex(Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;Lorg/jf/dexlib2/dexbacked/raw/MapItem;)Lorg/jf/dexlib2/dexbacked/raw/SectionAnnotator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private sortedItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$rdD0uzSjgGNnLF7R8MQuWzJoi1s(Ljava/lang/Integer;Ljava/lang/Integer;)I
    .locals 0

    invoke-virtual {p0, p1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result p0

    return p0
.end method

.method constructor <init>(Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;Lorg/jf/dexlib2/dexbacked/raw/MapItem;)V
    .locals 0

    .line 101
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator;-><init>(Lorg/jf/dexlib2/dexbacked/raw/util/DexAnnotator;Lorg/jf/dexlib2/dexbacked/raw/MapItem;)V

    return-void
.end method


# virtual methods
.method protected annotatePreInstructionFields(Lorg/jf/dexlib2/util/AnnotatedBytes;Lorg/jf/dexlib2/dexbacked/DexReader;Ljava/lang/String;)Lorg/jf/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator$PreInstructionInfo;
    .locals 12

    .line 123
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    .line 125
    sget v0, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_TRIES_SIZE_SHIFT:I

    shr-int v0, p3, v0

    and-int/lit8 v0, v0, 0xf

    .line 126
    sget v1, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_OUTS_COUNT_SHIFT:I

    shr-int v1, p3, v1

    and-int/lit8 v1, v1, 0xf

    .line 127
    sget v2, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_INS_COUNT_SHIFT:I

    shr-int v2, p3, v2

    and-int/lit8 v2, v2, 0xf

    .line 128
    sget v3, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_REGISTER_COUNT_SHIFT:I

    shr-int/2addr p3, v3

    and-int/lit8 p3, p3, 0xf

    .line 130
    invoke-virtual {p1}, Lorg/jf/dexlib2/util/AnnotatedBytes;->getCursor()I

    move-result v3

    .line 132
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x2

    const-string v6, "tries_size = %d"

    invoke-virtual {p1, v5, v6, v4}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x0

    const-string v7, "outs_size = %d"

    invoke-virtual {p1, v6, v7, v4}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 134
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v7, "ins_size = %d"

    invoke-virtual {p1, v6, v7, v4}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 135
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v7, "registers_size = %d"

    invoke-virtual {p1, v6, v7, v4}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 137
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v4

    .line 139
    sget v7, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_INSTRUCTIONS_SIZE_SHIFT:I

    shr-int v7, v4, v7

    .line 141
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "insns_size = %d"

    invoke-virtual {p1, v5, v9, v8}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 143
    invoke-virtual {p1}, Lorg/jf/dexlib2/util/AnnotatedBytes;->getCursor()I

    move-result v8

    .line 149
    sget v9, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAGS_MASK:I

    and-int/2addr v9, v4

    if-eqz v9, :cond_1

    .line 150
    sget v9, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAGS_MASK:I

    and-int/2addr v9, v4

    invoke-static {v9}, Ljava/lang/Integer;->bitCount(I)I

    move-result v9

    .line 152
    sget v10, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v10, v4

    if-eqz v10, :cond_0

    add-int/lit8 v9, v9, 0x1

    :cond_0
    shl-int/lit8 v9, v9, 0x1

    sub-int v9, v3, v9

    .line 157
    invoke-virtual {p1, v9}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 158
    invoke-virtual {p1}, Lorg/jf/dexlib2/util/AnnotatedBytes;->deindent()V

    .line 159
    const-string v9, "[preheader for next code_item]"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, v9, v10}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 160
    invoke-virtual {p1}, Lorg/jf/dexlib2/util/AnnotatedBytes;->indent()V

    .line 161
    invoke-virtual {p1, v8}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 164
    :cond_1
    sget v9, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v9, v4

    if-eqz v9, :cond_2

    .line 165
    const-string v9, "insns_size_preheader_flag=1"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, v9, v10}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v9, v3, -0x2

    .line 167
    invoke-virtual {p2, v9}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 168
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v9

    add-int/lit8 v3, v3, -0x4

    .line 170
    invoke-virtual {p2, v3}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 171
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v10

    add-int/2addr v9, v10

    .line 173
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    add-int v10, v7, v9

    .line 176
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v7, v9, v11}, [Ljava/lang/Object;

    move-result-object v7

    .line 175
    const-string v9, "insns_size = %d + %d = %d"

    invoke-virtual {p1, v5, v9, v7}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 177
    invoke-virtual {p1, v8}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    move v7, v10

    .line 180
    :cond_2
    sget v9, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_REGISTER_COUNT:I

    and-int/2addr v9, v4

    if-eqz v9, :cond_3

    .line 181
    const-string v9, "registers_size_preheader_flag=1"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, v9, v10}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 183
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 184
    invoke-virtual {p2, v3}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 185
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v9

    .line 187
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    add-int/2addr p3, v9

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {v10, v11, p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 186
    const-string v9, "registers_size = %d + %d = %d"

    invoke-virtual {p1, v5, v9, p3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 188
    invoke-virtual {p1, v8}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 190
    :cond_3
    sget p3, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INS_COUNT:I

    and-int/2addr p3, v4

    if-eqz p3, :cond_4

    .line 191
    const-string p3, "ins_size_preheader_flag=1"

    new-array v9, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, p3, v9}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 193
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 194
    invoke-virtual {p2, v3}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 195
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    .line 197
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    add-int/2addr v2, p3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {v9, v10, p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 196
    const-string v2, "ins_size = %d + %d = %d"

    invoke-virtual {p1, v5, v2, p3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 198
    invoke-virtual {p1, v8}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 200
    :cond_4
    sget p3, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_OUTS_COUNT:I

    and-int/2addr p3, v4

    if-eqz p3, :cond_5

    .line 201
    const-string p3, "outs_size_preheader_flag=1"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, p3, v2}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 203
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 204
    invoke-virtual {p2, v3}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 205
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    .line 207
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    add-int/2addr v1, p3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {v2, v9, p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 206
    const-string v1, "outs_size = %d + %d = %d"

    invoke-virtual {p1, v5, v1, p3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 208
    invoke-virtual {p1, v8}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 210
    :cond_5
    sget p3, Lorg/jf/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_TRIES_COUNT:I

    and-int/2addr v4, p3

    if-eqz v4, :cond_6

    .line 211
    const-string p3, "tries_size_preheader_flag=1"

    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, p3, v1}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 213
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 214
    invoke-virtual {p2, v3}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 215
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    add-int v1, v0, p3

    .line 218
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, p3, v2}, [Ljava/lang/Object;

    move-result-object p3

    .line 217
    const-string v0, "tries_size = %d + %d = %d"

    invoke-virtual {p1, v5, v0, p3}, Lorg/jf/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 219
    invoke-virtual {p1, v8}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    move v0, v1

    .line 222
    :cond_6
    invoke-virtual {p2, v8}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 224
    new-instance p1, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator$PreInstructionInfo;

    invoke-direct {p1, p0, v0, v7}, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator$PreInstructionInfo;-><init>(Lorg/jf/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator;II)V

    return-object p1
.end method

.method public annotateSection(Lorg/jf/dexlib2/util/AnnotatedBytes;)V
    .locals 2

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1;->itemIdentities:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1;->sortedItems:Ljava/util/List;

    .line 108
    new-instance v1, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 111
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1;->sectionOffset:I

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 112
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1;->itemIdentities:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1;->annotateSectionInner(Lorg/jf/dexlib2/util/AnnotatedBytes;I)V

    return-void
.end method

.method protected getItemOffset(II)I
    .locals 0

    .line 117
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/raw/CodeItem$1;->sortedItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method
