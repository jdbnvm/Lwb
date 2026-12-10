.class Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;
.super Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;
.source "DexBackedClassDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator<",
        "Lorg/jf/dexlib2/dexbacked/DexBackedMethod;",
        ">;"
    }
.end annotation


# instance fields
.field private count:I

.field private previousIndex:I

.field private previousMethod:Lorg/jf/dexlib2/iface/reference/MethodReference;

.field final synthetic this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;Lorg/jf/dexlib2/dexbacked/DexBuffer;I)V
    .locals 0

    .line 451
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    invoke-direct {p0, p2, p3}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;-><init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/lang/Object;
    .locals 0

    .line 451
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/dexbacked/DexBackedMethod;

    move-result-object p0

    return-object p0
.end method

.method protected readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/dexbacked/DexBackedMethod;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;)",
            "Lorg/jf/dexlib2/dexbacked/DexBackedMethod;"
        }
    .end annotation

    .line 461
    :goto_0
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->count:I

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-static {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->access$1000(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;)I

    move-result v1

    if-le v0, v1, :cond_0

    .line 462
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->endOfData()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;

    return-object p0

    .line 466
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->val$hiddenApiRestrictionIterator:Ljava/util/Iterator;

    if-eqz v0, :cond_1

    .line 467
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->val$hiddenApiRestrictionIterator:Ljava/util/Iterator;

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

    .line 470
    new-instance v1, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v2, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-object v4, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget v5, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->previousIndex:I

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-object v6, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->methodAnnotationIterator:Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-object v7, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->parameterAnnotationIterator:Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;

    move-object v3, p1

    invoke-direct/range {v1 .. v8}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;ILorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V

    .line 473
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->previousMethod:Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 474
    invoke-static {v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;->of(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v0

    .line 476
    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->previousMethod:Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 477
    iget v2, v1, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIndex:I

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->previousIndex:I

    .line 479
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6$1;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;

    iget-boolean v2, v2, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$6;->val$skipDuplicates:Z

    if-eqz v2, :cond_2

    if-eqz p1, :cond_2

    invoke-interface {p1, v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move-object p1, v3

    goto :goto_0

    :cond_2
    return-object v1
.end method
