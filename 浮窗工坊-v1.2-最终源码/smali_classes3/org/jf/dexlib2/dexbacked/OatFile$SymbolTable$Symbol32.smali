.class public Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;
.super Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Symbol32"
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;I)V
    .locals 0

    .line 523
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;-><init>(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 2

    .line 526
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->access$900(Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;)Lorg/jf/dexlib2/dexbacked/OatFile$StringTable;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->offset:I

    invoke-virtual {v1, p0}, Lorg/jf/dexlib2/dexbacked/OatFile;->readSmallUint(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/OatFile$StringTable;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSectionIndex()I
    .locals 1

    .line 529
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->offset:I

    add-int/lit8 p0, p0, 0xe

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/OatFile;->readUshort(I)I

    move-result p0

    return p0
.end method

.method public getSize()I
    .locals 1

    .line 528
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->offset:I

    add-int/lit8 p0, p0, 0x8

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/OatFile;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getValue()J
    .locals 2

    .line 527
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->this$1:Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;->offset:I

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/OatFile;->readSmallUint(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method
