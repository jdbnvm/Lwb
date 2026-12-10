.class Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;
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
        "Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V
    .locals 0

    .line 497
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 497
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->get(I)Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;
    .locals 1

    .line 500
    new-instance v0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v0
.end method

.method public getOffset(I)I
    .locals 2

    .line 514
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lorg/jf/dexlib2/dexbacked/raw/MapItem;

    move-result-object v0

    if-ltz p1, :cond_0

    .line 515
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 519
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/raw/MapItem;->getOffset()I

    move-result p0

    shl-int/lit8 p1, p1, 0x3

    add-int/2addr p0, p1

    return p0

    .line 516
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 517
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid method handle index %d, not in [0, %d)"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .locals 1

    .line 505
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lorg/jf/dexlib2/dexbacked/raw/MapItem;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 509
    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/raw/MapItem;->getItemCount()I

    move-result p0

    return p0
.end method
