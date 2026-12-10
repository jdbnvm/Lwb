.class Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;
.super Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
.source "DexBackedDexFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
        "Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V
    .locals 0

    .line 438
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 438
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->get(I)Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;
    .locals 3

    .line 441
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->getOffset(I)I

    move-result v2

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 442
    invoke-static {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->access$800(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)I

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;II)V

    return-object v0
.end method

.method public getOffset(I)I
    .locals 1

    if-ltz p1, :cond_0

    .line 452
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 457
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->access$900(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    shl-int/lit8 p1, p1, 0x5

    add-int/2addr p0, p1

    return p0

    .line 453
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 454
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid class index %d, not in [0, %d)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .locals 0

    .line 447
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->access$000(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    return p0
.end method
