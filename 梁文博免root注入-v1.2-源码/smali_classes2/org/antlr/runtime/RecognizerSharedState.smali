.class public Lorg/antlr/runtime/RecognizerSharedState;
.super Ljava/lang/Object;


# instance fields
.field public _fsp:I

.field public backtracking:I

.field public channel:I

.field public errorRecovery:Z

.field public failed:Z

.field public following:[Lorg/antlr/runtime/BitSet;

.field public lastErrorIndex:I

.field public ruleMemo:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public syntaxErrors:I

.field public text:Ljava/lang/String;

.field public token:Lorg/antlr/runtime/Token;

.field public tokenStartCharIndex:I

.field public tokenStartCharPositionInLine:I

.field public tokenStartLine:I

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    new-array v0, v0, [Lorg/antlr/runtime/BitSet;

    iput-object v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->following:[Lorg/antlr/runtime/BitSet;

    const/4 v0, -0x1

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->lastErrorIndex:I

    iput-boolean v1, p0, Lorg/antlr/runtime/RecognizerSharedState;->failed:Z

    iput v1, p0, Lorg/antlr/runtime/RecognizerSharedState;->syntaxErrors:I

    iput v1, p0, Lorg/antlr/runtime/RecognizerSharedState;->backtracking:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->tokenStartCharIndex:I

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    new-array v0, v0, [Lorg/antlr/runtime/BitSet;

    iput-object v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->following:[Lorg/antlr/runtime/BitSet;

    const/4 v1, -0x1

    iput v1, p0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    iput v1, p0, Lorg/antlr/runtime/RecognizerSharedState;->lastErrorIndex:I

    iput-boolean v2, p0, Lorg/antlr/runtime/RecognizerSharedState;->failed:Z

    iput v2, p0, Lorg/antlr/runtime/RecognizerSharedState;->syntaxErrors:I

    iput v2, p0, Lorg/antlr/runtime/RecognizerSharedState;->backtracking:I

    iput v1, p0, Lorg/antlr/runtime/RecognizerSharedState;->tokenStartCharIndex:I

    array-length v1, v0

    iget-object v3, p1, Lorg/antlr/runtime/RecognizerSharedState;->following:[Lorg/antlr/runtime/BitSet;

    array-length v4, v3

    if-ge v1, v4, :cond_0

    array-length v0, v3

    new-array v0, v0, [Lorg/antlr/runtime/BitSet;

    iput-object v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->following:[Lorg/antlr/runtime/BitSet;

    :cond_0
    iget-object v1, p1, Lorg/antlr/runtime/RecognizerSharedState;->following:[Lorg/antlr/runtime/BitSet;

    array-length v3, v1

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->_fsp:I

    iget-boolean v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    iput-boolean v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->errorRecovery:Z

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->lastErrorIndex:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->lastErrorIndex:I

    iget-boolean v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->failed:Z

    iput-boolean v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->failed:Z

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->syntaxErrors:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->syntaxErrors:I

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->backtracking:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->backtracking:I

    iget-object v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->ruleMemo:[Ljava/util/Map;

    if-eqz v0, :cond_1

    array-length v0, v0

    new-array v0, v0, [Ljava/util/Map;

    move-object v1, v0

    check-cast v1, [Ljava/util/Map;

    iput-object v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->ruleMemo:[Ljava/util/Map;

    iget-object v1, p1, Lorg/antlr/runtime/RecognizerSharedState;->ruleMemo:[Ljava/util/Map;

    array-length v3, v1

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    iget-object v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->token:Lorg/antlr/runtime/Token;

    iput-object v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->token:Lorg/antlr/runtime/Token;

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->tokenStartCharIndex:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->tokenStartCharIndex:I

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->tokenStartCharPositionInLine:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->tokenStartCharPositionInLine:I

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->channel:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->channel:I

    iget v0, p1, Lorg/antlr/runtime/RecognizerSharedState;->type:I

    iput v0, p0, Lorg/antlr/runtime/RecognizerSharedState;->type:I

    iget-object p1, p1, Lorg/antlr/runtime/RecognizerSharedState;->text:Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/runtime/RecognizerSharedState;->text:Ljava/lang/String;

    return-void
.end method
