.class public Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;
.super Lorg/jf/dexlib2/base/BaseTryBlock;
.source "BuilderTryBlock.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/base/BaseTryBlock<",
        "Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;",
        ">;"
    }
.end annotation


# instance fields
.field private final codeUnitCount:I

.field private final exceptionHandlers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;",
            ">;"
        }
    .end annotation
.end field

.field private final startCodeAddress:I


# direct methods
.method public constructor <init>(IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;",
            ">;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;-><init>()V

    .line 47
    iput p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;->startCodeAddress:I

    .line 48
    iput p2, p0, Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;->codeUnitCount:I

    .line 49
    iput-object p3, p0, Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;->exceptionHandlers:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCodeUnitCount()I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;->codeUnitCount:I

    return p0
.end method

.method public getExceptionHandlers()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;->exceptionHandlers:Ljava/util/List;

    return-object p0
.end method

.method public getStartCodeAddress()I
    .locals 0

    .line 54
    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTryBlock;->startCodeAddress:I

    return p0
.end method
