.class public Lorg/antlr/runtime/MismatchedTokenException;
.super Lorg/antlr/runtime/RecognitionException;
.source "MismatchedTokenException.java"


# instance fields
.field public expecting:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lorg/antlr/runtime/RecognitionException;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lorg/antlr/runtime/MismatchedTokenException;->expecting:I

    return-void
.end method

.method public constructor <init>(ILorg/antlr/runtime/IntStream;)V
    .locals 0

    .line 38
    invoke-direct {p0, p2}, Lorg/antlr/runtime/RecognitionException;-><init>(Lorg/antlr/runtime/IntStream;)V

    .line 39
    iput p1, p0, Lorg/antlr/runtime/MismatchedTokenException;->expecting:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MismatchedTokenException("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/MismatchedTokenException;->getUnexpectedType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "!="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lorg/antlr/runtime/MismatchedTokenException;->expecting:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
