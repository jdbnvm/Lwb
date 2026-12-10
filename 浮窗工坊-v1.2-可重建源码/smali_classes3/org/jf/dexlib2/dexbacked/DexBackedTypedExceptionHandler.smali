.class public Lorg/jf/dexlib2/dexbacked/DexBackedTypedExceptionHandler;
.super Lorg/jf/dexlib2/dexbacked/DexBackedExceptionHandler;
.source "DexBackedTypedExceptionHandler.java"


# instance fields
.field private final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

.field private final handlerCodeAddress:I

.field private final typeId:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedExceptionHandler;-><init>()V

    .line 43
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedTypedExceptionHandler;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 44
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedTypedExceptionHandler;->typeId:I

    .line 45
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedTypedExceptionHandler;->handlerCodeAddress:I

    return-void
.end method


# virtual methods
.method public getExceptionType()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedTypedExceptionHandler;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Ljava/util/List;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedTypedExceptionHandler;->typeId:I

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getHandlerCodeAddress()I
    .locals 0

    .line 52
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedTypedExceptionHandler;->handlerCodeAddress:I

    return p0
.end method
