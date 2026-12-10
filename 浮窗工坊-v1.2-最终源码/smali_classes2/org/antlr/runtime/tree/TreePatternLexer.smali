.class public Lorg/antlr/runtime/tree/TreePatternLexer;
.super Ljava/lang/Object;
.source "TreePatternLexer.java"


# static fields
.field public static final ARG:I = 0x4

.field public static final BEGIN:I = 0x1

.field public static final COLON:I = 0x6

.field public static final DOT:I = 0x7

.field public static final END:I = 0x2

.field public static final EOF:I = -0x1

.field public static final ID:I = 0x3

.field public static final PERCENT:I = 0x5


# instance fields
.field protected c:I

.field public error:Z

.field protected n:I

.field protected p:I

.field protected pattern:Ljava/lang/String;

.field public sval:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 44
    iput v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->p:I

    .line 53
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->error:Z

    .line 58
    iput-object p1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->pattern:Ljava/lang/String;

    .line 59
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->n:I

    .line 60
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    return-void
.end method


# virtual methods
.method protected consume()V
    .locals 2

    .line 127
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->p:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->p:I

    .line 128
    iget v1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->n:I

    if-lt v0, v1, :cond_0

    const/4 v0, -0x1

    .line 129
    iput v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->c:I

    return-void

    .line 132
    :cond_0
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->pattern:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->c:I

    return-void
.end method

.method public nextToken()I
    .locals 7

    .line 64
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 65
    :goto_0
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_13

    const/16 v2, 0x20

    if-eq v0, v2, :cond_12

    const/16 v2, 0xa

    if-eq v0, v2, :cond_12

    const/16 v2, 0xd

    if-eq v0, v2, :cond_12

    const/16 v2, 0x9

    if-eq v0, v2, :cond_12

    const/16 v2, 0x5a

    const/16 v3, 0x5f

    const/16 v4, 0x7a

    const/16 v5, 0x41

    const/16 v6, 0x61

    if-lt v0, v6, :cond_0

    if-le v0, v4, :cond_2

    :cond_0
    if-lt v0, v5, :cond_1

    if-le v0, v2, :cond_2

    :cond_1
    if-ne v0, v3, :cond_8

    .line 71
    :cond_2
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 72
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    .line 73
    :goto_1
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->c:I

    if-lt v0, v6, :cond_3

    if-le v0, v4, :cond_6

    :cond_3
    if-lt v0, v5, :cond_4

    if-le v0, v2, :cond_6

    :cond_4
    const/16 v1, 0x30

    if-lt v0, v1, :cond_5

    const/16 v1, 0x39

    if-le v0, v1, :cond_6

    :cond_5
    if-ne v0, v3, :cond_7

    .line 76
    :cond_6
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 77
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    goto :goto_1

    :cond_7
    const/4 p0, 0x3

    return p0

    :cond_8
    const/16 v2, 0x28

    const/4 v3, 0x1

    if-ne v0, v2, :cond_9

    .line 82
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    return v3

    :cond_9
    const/16 v2, 0x29

    if-ne v0, v2, :cond_a

    .line 86
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    const/4 p0, 0x2

    return p0

    :cond_a
    const/16 v2, 0x25

    if-ne v0, v2, :cond_b

    .line 90
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    const/4 p0, 0x5

    return p0

    :cond_b
    const/16 v2, 0x3a

    if-ne v0, v2, :cond_c

    .line 94
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    const/4 p0, 0x6

    return p0

    :cond_c
    const/16 v2, 0x2e

    if-ne v0, v2, :cond_d

    .line 98
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    const/4 p0, 0x7

    return p0

    :cond_d
    const/16 v2, 0x5b

    if-ne v0, v2, :cond_11

    .line 102
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    .line 103
    :goto_2
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->c:I

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_10

    const/16 v2, 0x5c

    if-ne v0, v2, :cond_f

    .line 105
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    .line 106
    iget v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->c:I

    if-eq v0, v1, :cond_e

    .line 107
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 109
    :cond_e
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    iget v1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->c:I

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 112
    :cond_f
    iget-object v1, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->sval:Ljava/lang/StringBuffer;

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 114
    :goto_3
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    goto :goto_2

    .line 116
    :cond_10
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    const/4 p0, 0x4

    return p0

    .line 119
    :cond_11
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    .line 120
    iput-boolean v3, p0, Lorg/antlr/runtime/tree/TreePatternLexer;->error:Z

    return v1

    .line 67
    :cond_12
    invoke-virtual {p0}, Lorg/antlr/runtime/tree/TreePatternLexer;->consume()V

    goto/16 :goto_0

    :cond_13
    return v1
.end method
