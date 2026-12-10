.class public Lorg/antlr/runtime/DFA;
.super Ljava/lang/Object;


# static fields
.field public static final debug:Z = false


# instance fields
.field protected accept:[S

.field protected decisionNumber:I

.field protected eof:[S

.field protected eot:[S

.field protected max:[C

.field protected min:[C

.field protected recognizer:Lorg/antlr/runtime/BaseRecognizer;

.field protected special:[S

.field protected transition:[[S


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static unpackEncodedString(Ljava/lang/String;)[S
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    new-array v1, v2, [S

    move v2, v0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/4 v5, 0x1

    :goto_2
    if-gt v5, v3, :cond_1

    add-int/lit8 v6, v2, 0x1

    int-to-short v7, v4

    aput-short v7, v1, v2

    add-int/lit8 v5, v5, 0x1

    move v2, v6

    goto :goto_2

    :cond_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    :cond_2
    return-object v1
.end method

.method public static unpackEncodedStringToUnsignedChars(Ljava/lang/String;)[C
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    new-array v1, v2, [C

    move v2, v0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/4 v5, 0x1

    :goto_2
    if-gt v5, v3, :cond_1

    add-int/lit8 v6, v2, 0x1

    aput-char v4, v1, v2

    add-int/lit8 v5, v5, 0x1

    move v2, v6

    goto :goto_2

    :cond_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    :cond_2
    return-object v1
.end method


# virtual methods
.method protected error(Lorg/antlr/runtime/NoViableAltException;)V
    .locals 0

    return-void
.end method

.method public getDescription()Ljava/lang/String;
    .locals 0

    const-string p0, "n/a"

    return-object p0
.end method

.method protected noViableAlt(ILorg/antlr/runtime/IntStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/NoViableAltException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/runtime/DFA;->recognizer:Lorg/antlr/runtime/BaseRecognizer;

    iget-object v0, v0, Lorg/antlr/runtime/BaseRecognizer;->state:Lorg/antlr/runtime/RecognizerSharedState;

    iget v0, v0, Lorg/antlr/runtime/RecognizerSharedState;->backtracking:I

    if-lez v0, :cond_0

    iget-object p0, p0, Lorg/antlr/runtime/DFA;->recognizer:Lorg/antlr/runtime/BaseRecognizer;

    iget-object p0, p0, Lorg/antlr/runtime/BaseRecognizer;->state:Lorg/antlr/runtime/RecognizerSharedState;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/antlr/runtime/RecognizerSharedState;->failed:Z

    return-void

    :cond_0
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    invoke-virtual {p0}, Lorg/antlr/runtime/DFA;->getDescription()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lorg/antlr/runtime/DFA;->decisionNumber:I

    invoke-direct {v0, v1, v2, p1, p2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/DFA;->error(Lorg/antlr/runtime/NoViableAltException;)V

    throw v0
.end method

.method public predict(Lorg/antlr/runtime/IntStream;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;
        }
    .end annotation

    invoke-interface {p1}, Lorg/antlr/runtime/IntStream;->mark()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    :try_start_0
    iget-object v3, p0, Lorg/antlr/runtime/DFA;->special:[S

    aget-short v3, v3, v2

    if-ltz v3, :cond_1

    invoke-virtual {p0, v3, p1}, Lorg/antlr/runtime/DFA;->specialStateTransition(ILorg/antlr/runtime/IntStream;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    invoke-virtual {p0, v2, p1}, Lorg/antlr/runtime/DFA;->noViableAlt(ILorg/antlr/runtime/IntStream;)V

    goto :goto_2

    :cond_0
    invoke-interface {p1}, Lorg/antlr/runtime/IntStream;->consume()V

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lorg/antlr/runtime/DFA;->accept:[S

    aget-short v3, v3, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x1

    if-lt v3, v4, :cond_2

    invoke-interface {p1, v0}, Lorg/antlr/runtime/IntStream;->rewind(I)V

    return v3

    :cond_2
    :try_start_1
    invoke-interface {p1, v4}, Lorg/antlr/runtime/IntStream;->LA(I)I

    move-result v3

    int-to-char v3, v3

    iget-object v4, p0, Lorg/antlr/runtime/DFA;->min:[C

    aget-char v4, v4, v2

    if-lt v3, v4, :cond_5

    iget-object v5, p0, Lorg/antlr/runtime/DFA;->max:[C

    aget-char v5, v5, v2

    if-gt v3, v5, :cond_5

    iget-object v5, p0, Lorg/antlr/runtime/DFA;->transition:[[S

    aget-object v5, v5, v2

    sub-int/2addr v3, v4

    aget-short v3, v5, v3

    if-gez v3, :cond_4

    iget-object v3, p0, Lorg/antlr/runtime/DFA;->eot:[S

    aget-short v3, v3, v2

    if-ltz v3, :cond_3

    invoke-interface {p1}, Lorg/antlr/runtime/IntStream;->consume()V

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v2, p1}, Lorg/antlr/runtime/DFA;->noViableAlt(ILorg/antlr/runtime/IntStream;)V

    goto :goto_2

    :cond_4
    invoke-interface {p1}, Lorg/antlr/runtime/IntStream;->consume()V

    :goto_1
    move v2, v3

    goto :goto_0

    :cond_5
    iget-object v4, p0, Lorg/antlr/runtime/DFA;->eot:[S

    aget-short v4, v4, v2

    if-ltz v4, :cond_6

    invoke-interface {p1}, Lorg/antlr/runtime/IntStream;->consume()V

    move v2, v4

    goto :goto_0

    :cond_6
    const v4, 0xffff

    if-ne v3, v4, :cond_7

    iget-object v3, p0, Lorg/antlr/runtime/DFA;->eof:[S

    aget-short v3, v3, v2

    if-ltz v3, :cond_7

    iget-object p0, p0, Lorg/antlr/runtime/DFA;->accept:[S

    aget-short p0, p0, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-interface {p1, v0}, Lorg/antlr/runtime/IntStream;->rewind(I)V

    return p0

    :cond_7
    :try_start_2
    invoke-virtual {p0, v2, p1}, Lorg/antlr/runtime/DFA;->noViableAlt(ILorg/antlr/runtime/IntStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    invoke-interface {p1, v0}, Lorg/antlr/runtime/IntStream;->rewind(I)V

    return v1

    :catchall_0
    move-exception p0

    invoke-interface {p1, v0}, Lorg/antlr/runtime/IntStream;->rewind(I)V

    throw p0
.end method

.method public specialStateTransition(ILorg/antlr/runtime/IntStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/NoViableAltException;
        }
    .end annotation

    const/4 p0, -0x1

    return p0
.end method
