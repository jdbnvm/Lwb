.class public Lorg/antlr/runtime/MissingTokenException;
.super Lorg/antlr/runtime/MismatchedTokenException;


# instance fields
.field public inserted:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/antlr/runtime/MismatchedTokenException;-><init>()V

    return-void
.end method

.method public constructor <init>(ILorg/antlr/runtime/IntStream;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/MismatchedTokenException;-><init>(ILorg/antlr/runtime/IntStream;)V

    iput-object p3, p0, Lorg/antlr/runtime/MissingTokenException;->inserted:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getMissingType()I
    .locals 0

    iget p0, p0, Lorg/antlr/runtime/MissingTokenException;->expecting:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lorg/antlr/runtime/MissingTokenException;->inserted:Ljava/lang/Object;

    const-string v1, ")"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/antlr/runtime/MissingTokenException;->token:Lorg/antlr/runtime/Token;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "MissingTokenException(inserted "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/runtime/MissingTokenException;->inserted:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/MissingTokenException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/MissingTokenException;->token:Lorg/antlr/runtime/Token;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "MissingTokenException(at "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/runtime/MissingTokenException;->token:Lorg/antlr/runtime/Token;

    invoke-interface {p0}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "MissingTokenException"

    return-object p0
.end method
