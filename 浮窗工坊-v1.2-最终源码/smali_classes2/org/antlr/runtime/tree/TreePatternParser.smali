.class public Lorg/antlr/runtime/tree/TreePatternParser;
.super Ljava/lang/Object;
.source "TreePatternParser.java"


# instance fields
.field protected adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field protected tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

.field protected ttype:I

.field protected wizard:Lorg/antlr/runtime/tree/TreeWizard;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/tree/TreePatternLexer;Lorg/antlr/runtime/tree/TreeWizard;Lorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    .line 41
    iput-object p2, p0, Lorg/antlr/runtime/tree/TreePatternParser;->wizard:Lorg/antlr/runtime/tree/TreeWizard;

    .line 42
    iput-object p3, p0, Lorg/antlr/runtime/tree/TreePatternParser;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 43
    invoke-virtual {p1}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    return-void
.end method


# virtual methods
.method public parseNode()Ljava/lang/Object;
    .locals 6

    .line 96
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    const/4 v1, 0x5

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v0, v1, :cond_2

    .line 97
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    if-eq v0, v2, :cond_0

    return-object v3

    .line 101
    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    iget-object v0, v0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 102
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v1

    iput v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    const/4 v4, 0x6

    if-eq v1, v4, :cond_1

    return-object v3

    .line 106
    :cond_1
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v1

    iput v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    goto :goto_0

    :cond_2
    move v1, v0

    move-object v0, v3

    :goto_0
    const/4 v4, 0x7

    if-ne v1, v4, :cond_4

    .line 111
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v1

    iput v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    .line 112
    new-instance p0, Lorg/antlr/runtime/CommonToken;

    const/4 v1, 0x0

    const-string v2, "."

    invoke-direct {p0, v1, v2}, Lorg/antlr/runtime/CommonToken;-><init>(ILjava/lang/String;)V

    .line 113
    new-instance v1, Lorg/antlr/runtime/tree/TreeWizard$WildcardTreePattern;

    invoke-direct {v1, p0}, Lorg/antlr/runtime/tree/TreeWizard$WildcardTreePattern;-><init>(Lorg/antlr/runtime/Token;)V

    if-eqz v0, :cond_3

    .line 116
    iput-object v0, v1, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->label:Ljava/lang/String;

    :cond_3
    return-object v1

    :cond_4
    if-eq v1, v2, :cond_5

    return-object v3

    .line 125
    :cond_5
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    iget-object v1, v1, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 126
    iget-object v2, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v2}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v2

    iput v2, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    .line 127
    const-string v2, "nil"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 128
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0}, Lorg/antlr/runtime/tree/TreeAdaptor;->nil()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 133
    :cond_6
    iget v2, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    const/4 v4, 0x4

    if-ne v2, v4, :cond_7

    .line 134
    iget-object v2, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    iget-object v2, v2, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 136
    iget-object v4, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v4}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v4

    iput v4, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    move-object v4, v2

    goto :goto_1

    :cond_7
    move-object v2, v1

    move-object v4, v3

    .line 140
    :goto_1
    iget-object v5, p0, Lorg/antlr/runtime/tree/TreePatternParser;->wizard:Lorg/antlr/runtime/tree/TreeWizard;

    invoke-virtual {v5, v1}, Lorg/antlr/runtime/tree/TreeWizard;->getTokenType(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_8

    return-object v3

    .line 145
    :cond_8
    iget-object p0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {p0, v1, v2}, Lorg/antlr/runtime/tree/TreeAdaptor;->create(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz v0, :cond_9

    .line 146
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    if-ne v1, v2, :cond_9

    .line 147
    move-object v1, p0

    check-cast v1, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    iput-object v0, v1, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->label:Ljava/lang/String;

    :cond_9
    if-eqz v4, :cond_a

    .line 149
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    if-ne v0, v1, :cond_a

    .line 150
    move-object v0, p0

    check-cast v0, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->hasTextArg:Z

    :cond_a
    return-object p0
.end method

.method public parseTree()Ljava/lang/Object;
    .locals 5

    .line 61
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    .line 64
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    .line 65
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternParser;->parseNode()Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 69
    :cond_0
    :goto_0
    iget v3, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    if-eq v3, v1, :cond_2

    const/4 v4, 0x3

    if-eq v3, v4, :cond_2

    const/4 v4, 0x5

    if-eq v3, v4, :cond_2

    const/4 v4, 0x7

    if-eq v3, v4, :cond_2

    const/4 v1, 0x2

    if-ne v3, v1, :cond_1

    .line 89
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->tokenizer:Lorg/antlr/runtime/tree/TreePatternLexer;

    invoke-virtual {v1}, Lorg/antlr/runtime/tree/TreePatternLexer;->nextToken()I

    move-result v1

    iput v1, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    return-object v0

    .line 87
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "no END"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    if-ne v3, v1, :cond_3

    .line 75
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternParser;->parseTree()Ljava/lang/Object;

    move-result-object v3

    .line 76
    iget-object v4, p0, Lorg/antlr/runtime/tree/TreePatternParser;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v4, v0, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->addChild(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 79
    :cond_3
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternParser;->parseNode()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    return-object v2

    .line 83
    :cond_4
    iget-object v4, p0, Lorg/antlr/runtime/tree/TreePatternParser;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v4, v0, v3}, Lorg/antlr/runtime/tree/TreeAdaptor;->addChild(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 62
    :cond_5
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "no BEGIN"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public pattern()Ljava/lang/Object;
    .locals 3

    .line 47
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 48
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternParser;->parseTree()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 51
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternParser;->parseNode()Ljava/lang/Object;

    move-result-object v0

    .line 52
    iget p0, p0, Lorg/antlr/runtime/tree/TreePatternParser;->ttype:I

    const/4 v1, -0x1

    if-ne p0, v1, :cond_1

    return-object v0

    :cond_1
    return-object v2
.end method
