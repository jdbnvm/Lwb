.class public Lorg/jf/dexlib2/builder/BuilderTryBlock;
.super Lorg/jf/dexlib2/base/BaseTryBlock;
.source "BuilderTryBlock.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/base/BaseTryBlock<",
        "Lorg/jf/dexlib2/builder/BuilderExceptionHandler;",
        ">;"
    }
.end annotation


# instance fields
.field public final end:Lorg/jf/dexlib2/builder/Label;

.field public final exceptionHandler:Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

.field public final start:Lorg/jf/dexlib2/builder/Label;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Ljava/lang/String;Lorg/jf/dexlib2/builder/Label;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;-><init>()V

    .line 55
    iput-object p1, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->start:Lorg/jf/dexlib2/builder/Label;

    .line 56
    iput-object p2, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->end:Lorg/jf/dexlib2/builder/Label;

    .line 57
    invoke-static {p3, p4}, Lorg/jf/dexlib2/builder/BuilderExceptionHandler;->newExceptionHandler(Ljava/lang/String;Lorg/jf/dexlib2/builder/Label;)Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->exceptionHandler:Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;-><init>()V

    .line 68
    iput-object p1, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->start:Lorg/jf/dexlib2/builder/Label;

    .line 69
    iput-object p2, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->end:Lorg/jf/dexlib2/builder/Label;

    .line 70
    invoke-static {p3}, Lorg/jf/dexlib2/builder/BuilderExceptionHandler;->newExceptionHandler(Lorg/jf/dexlib2/builder/Label;)Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->exceptionHandler:Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/iface/reference/TypeReference;Lorg/jf/dexlib2/builder/Label;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;-><init>()V

    .line 62
    iput-object p1, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->start:Lorg/jf/dexlib2/builder/Label;

    .line 63
    iput-object p2, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->end:Lorg/jf/dexlib2/builder/Label;

    .line 64
    invoke-static {p3, p4}, Lorg/jf/dexlib2/builder/BuilderExceptionHandler;->newExceptionHandler(Lorg/jf/dexlib2/iface/reference/TypeReference;Lorg/jf/dexlib2/builder/Label;)Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->exceptionHandler:Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    return-void
.end method


# virtual methods
.method public getCodeUnitCount()I
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->end:Lorg/jf/dexlib2/builder/Label;

    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/Label;->getCodeAddress()I

    move-result v0

    iget-object p0, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->start:Lorg/jf/dexlib2/builder/Label;

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/Label;->getCodeAddress()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public getExceptionHandlers()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/builder/BuilderExceptionHandler;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 86
    new-array v0, v0, [Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    const/4 v1, 0x0

    iget-object p0, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->exceptionHandler:Lorg/jf/dexlib2/builder/BuilderExceptionHandler;

    aput-object p0, v0, v1

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getStartCodeAddress()I
    .locals 0

    .line 75
    iget-object p0, p0, Lorg/jf/dexlib2/builder/BuilderTryBlock;->start:Lorg/jf/dexlib2/builder/Label;

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/Label;->getCodeAddress()I

    move-result p0

    return p0
.end method
