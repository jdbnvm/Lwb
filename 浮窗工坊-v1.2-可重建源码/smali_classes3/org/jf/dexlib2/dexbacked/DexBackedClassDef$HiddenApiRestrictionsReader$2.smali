.class Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;
.super Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;
.source "DexBackedClassDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;->getRestrictionsForInstanceFields()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V
    .locals 0

    .line 649
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;

    invoke-direct {p0, p2, p3, p4}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;-><init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V

    return-void
.end method


# virtual methods
.method public next()Ljava/lang/Integer;
    .locals 2

    .line 658
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;->nextIndex()I

    move-result v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-static {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->access$400(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 659
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;->this$1:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;->getReaderOffset()I

    move-result v1

    invoke-static {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;->access$1202(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader;I)I

    .line 661
    :cond_0
    invoke-super {p0}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeListIterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 649
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;->next()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method protected readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Integer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBuffer;",
            ">;I)",
            "Ljava/lang/Integer;"
        }
    .end annotation

    .line 653
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
    .locals 0

    .line 649
    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$HiddenApiRestrictionsReader$2;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
