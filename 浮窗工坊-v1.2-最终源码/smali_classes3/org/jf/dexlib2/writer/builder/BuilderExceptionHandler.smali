.class public Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;
.super Lorg/jf/dexlib2/base/BaseExceptionHandler;
.source "BuilderExceptionHandler.java"


# instance fields
.field final exceptionType:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

.field final handlerCodeAddress:I


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;I)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;-><init>()V

    .line 43
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;->exceptionType:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    .line 44
    iput p2, p0, Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;->handlerCodeAddress:I

    return-void
.end method


# virtual methods
.method public getExceptionType()Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;->exceptionType:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getHandlerCodeAddress()I
    .locals 0

    .line 55
    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderExceptionHandler;->handlerCodeAddress:I

    return p0
.end method
