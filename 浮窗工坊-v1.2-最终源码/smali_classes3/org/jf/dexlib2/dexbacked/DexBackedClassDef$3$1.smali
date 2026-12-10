.class Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;
.super Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;
.source "DexBackedClassDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator<",
        "Lorg/jf/dexlib2/dexbacked/DexBackedField;",
        ">;"
    }
.end annotation


# instance fields
.field private count:I

.field private previousField:Lorg/jf/dexlib2/iface/reference/FieldReference;

.field private previousIndex:I

.field final synthetic this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

.field final synthetic val$annotationIterator:Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;

.field final synthetic val$staticInitialValueIterator:Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;Lorg/jf/dexlib2/dexbacked/DexBuffer;ILorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

    iput-object p4, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->val$staticInitialValueIterator:Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    iput-object p5, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->val$annotationIterator:Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;

    invoke-direct {p0, p2, p3}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;-><init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/lang/Object;
    .locals 0

    .line 228
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/dexbacked/DexBackedField;

    move-result-object p0

    return-object p0
.end method

.method protected readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/dexbacked/DexBackedField;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;)",
            "Lorg/jf/dexlib2/dexbacked/DexBackedField;"
        }
    .end annotation

    .line 238
    :goto_0
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->count:I

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-static {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->access$100(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;)I

    move-result v1

    .line 244
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

    if-le v0, v1, :cond_0

    .line 239
    iget-object v0, v2, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    invoke-static {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->access$202(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;I)I

    .line 240
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->endOfData()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;

    return-object p0

    .line 244
    :cond_0
    iget-object v0, v2, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->val$hiddenApiRestrictionIterator:Ljava/util/Iterator;

    if-eqz v0, :cond_1

    .line 245
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->val$hiddenApiRestrictionIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x7

    :goto_1
    move v8, v0

    .line 248
    new-instance v1, Lorg/jf/dexlib2/dexbacked/DexBackedField;

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v2, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-object v4, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget v5, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousIndex:I

    iget-object v6, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->val$staticInitialValueIterator:Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    iget-object v7, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->val$annotationIterator:Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;

    move-object v3, p1

    invoke-direct/range {v1 .. v8}, Lorg/jf/dexlib2/dexbacked/DexBackedField;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;ILorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V

    .line 256
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousField:Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 257
    invoke-static {v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;->of(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v0

    .line 259
    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousField:Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 260
    iget v2, v1, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousIndex:I

    .line 262
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-boolean v2, v2, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$3;->val$skipDuplicates:Z

    if-eqz v2, :cond_2

    if-eqz p1, :cond_2

    .line 263
    invoke-interface {p1, v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move-object p1, v3

    goto :goto_0

    :cond_2
    return-object v1
.end method
