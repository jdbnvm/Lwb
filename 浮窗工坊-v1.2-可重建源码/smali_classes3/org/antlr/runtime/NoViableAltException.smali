.class public Lorg/antlr/runtime/NoViableAltException;
.super Lorg/antlr/runtime/RecognitionException;
.source "NoViableAltException.java"


# instance fields
.field public decisionNumber:I

.field public grammarDecisionDescription:Ljava/lang/String;

.field public stateNumber:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lorg/antlr/runtime/RecognitionException;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V
    .locals 0

    .line 43
    invoke-direct {p0, p4}, Lorg/antlr/runtime/RecognitionException;-><init>(Lorg/antlr/runtime/IntStream;)V

    .line 44
    iput-object p1, p0, Lorg/antlr/runtime/NoViableAltException;->grammarDecisionDescription:Ljava/lang/String;

    .line 45
    iput p2, p0, Lorg/antlr/runtime/NoViableAltException;->decisionNumber:I

    .line 46
    iput p3, p0, Lorg/antlr/runtime/NoViableAltException;->stateNumber:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 51
    iget-object v0, p0, Lorg/antlr/runtime/NoViableAltException;->input:Lorg/antlr/runtime/IntStream;

    instance-of v0, v0, Lorg/antlr/runtime/CharStream;

    const-string v1, "])"

    if-eqz v0, :cond_0

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "NoViableAltException(\'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/NoViableAltException;->getUnexpectedType()I

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'@["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/NoViableAltException;->grammarDecisionDescription:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "NoViableAltException("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/NoViableAltException;->getUnexpectedType()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "@["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/NoViableAltException;->grammarDecisionDescription:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
