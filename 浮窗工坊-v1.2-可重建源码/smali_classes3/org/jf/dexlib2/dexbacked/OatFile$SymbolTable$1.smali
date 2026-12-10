.class Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;
.super Ljava/util/AbstractList;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->getSymbols()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)V
    .locals 0

    .line 470
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 470
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->get(I)Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;
    .locals 3

    if-ltz p1, :cond_1

    .line 473
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->access$600(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 476
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/OatFile;->access$300(Lorg/jf/dexlib2/dexbacked/OatFile;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 477
    new-instance v0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol64;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v1}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->access$700(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v2

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->access$800(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol64;-><init>(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-object v0

    .line 479
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v1}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->access$700(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v2

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->access$800(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;-><init>(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-object v0

    .line 474
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public size()I
    .locals 0

    .line 485
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->access$600(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    return p0
.end method
