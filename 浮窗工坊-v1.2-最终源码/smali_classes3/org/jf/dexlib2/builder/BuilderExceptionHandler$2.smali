.class Lorg/jf/dexlib2/builder/BuilderExceptionHandler$2;
.super Lorg/jf/dexlib2/builder/BuilderExceptionHandler;
.source "BuilderExceptionHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/builder/BuilderExceptionHandler;->newExceptionHandler(Lorg/jf/dexlib2/builder/Label;)Lorg/jf/dexlib2/builder/BuilderExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/builder/Label;)V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/builder/BuilderExceptionHandler;-><init>(Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/BuilderExceptionHandler$1;)V

    return-void
.end method


# virtual methods
.method public getExceptionType()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHandlerCodeAddress()I
    .locals 0

    .line 80
    iget-object p0, p0, Lorg/jf/dexlib2/builder/BuilderExceptionHandler$2;->handler:Lorg/jf/dexlib2/builder/Label;

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/Label;->getCodeAddress()I

    move-result p0

    return p0
.end method
