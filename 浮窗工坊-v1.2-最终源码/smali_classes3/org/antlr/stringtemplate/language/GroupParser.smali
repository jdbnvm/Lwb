.class public Lorg/antlr/stringtemplate/language/GroupParser;
.super Lantlr/LLkParser;
.source "GroupParser.java"

# interfaces
.implements Lorg/antlr/stringtemplate/language/GroupParserTokenTypes;


# static fields
.field public static final _tokenNames:[Ljava/lang/String;

.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_2:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_3:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_4:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_5:Lantlr/collections/impl/BitSet;


# instance fields
.field protected group:Lorg/antlr/stringtemplate/StringTemplateGroup;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x1c

    .line 635
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "<0>"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "EOF"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "<2>"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "NULL_TREE_LOOKAHEAD"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\"group\""

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "ID"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "COLON"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\"implements\""

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "COMMA"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "SEMI"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "AT"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "DOT"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "LPAREN"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "RPAREN"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "DEFINED_TO_BE"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "STRING"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "BIGSTRING"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "ASSIGN"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "ANONYMOUS_TEMPLATE"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "LBRACK"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "RBRACK"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "\"default\""

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "STAR"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "PLUS"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "OPTIONAL"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "SL_COMMENT"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "ML_COMMENT"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "WS"

    aput-object v2, v0, v1

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenNames:[Ljava/lang/String;

    .line 670
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupParser;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    .line 675
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupParser;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    .line 680
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupParser;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    .line 685
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupParser;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    .line 690
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupParser;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    .line 695
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/GroupParser;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/ParserSharedInputState;)V
    .locals 1

    const/4 v0, 0x3

    .line 103
    invoke-direct {p0, p1, v0}, Lantlr/LLkParser;-><init>(Lantlr/ParserSharedInputState;I)V

    .line 104
    sget-object p1, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenBuffer;)V
    .locals 1

    const/4 v0, 0x3

    .line 90
    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;-><init>(Lantlr/TokenBuffer;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenBuffer;I)V
    .locals 0

    .line 85
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenBuffer;I)V

    .line 86
    sget-object p1, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenStream;)V
    .locals 1

    const/4 v0, 0x3

    .line 99
    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;-><init>(Lantlr/TokenStream;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenStream;I)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenStream;I)V

    .line 95
    sget-object p1, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 1

    const/4 v0, 0x2

    .line 667
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_1()[J
    .locals 1

    const/4 v0, 0x2

    .line 672
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x422
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_2()[J
    .locals 1

    const/4 v0, 0x2

    .line 677
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2000
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_3()[J
    .locals 1

    const/4 v0, 0x2

    .line 682
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2100
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_4()[J
    .locals 1

    const/4 v0, 0x2

    .line 687
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x100000
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_5()[J
    .locals 1

    const/4 v0, 0x2

    .line 692
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x100100
        0x0
    .end array-data
.end method


# virtual methods
.method public final arg(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 419
    const-string v0, "_val_"

    const/4 v1, 0x1

    .line 427
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v2

    const/4 v3, 0x5

    .line 428
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 430
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, " default value subtemplate>"

    const-string v5, "\'s arg "

    const/4 v6, 0x2

    const/16 v7, 0x11

    const-string v8, "<"

    if-ne v3, v7, :cond_0

    :try_start_1
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v9, 0xf

    if-ne v3, v9, :cond_0

    .line 431
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 432
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v1

    .line 433
    invoke-virtual {p0, v9}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 435
    new-instance v3, Lorg/antlr/stringtemplate/StringTemplate;

    const-string v6, "$_val_$"

    invoke-direct {v3, v6}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Ljava/lang/String;)V

    .line 436
    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 437
    invoke-virtual {v3, v0}, Lorg/antlr/stringtemplate/StringTemplate;->defineFormalArgument(Ljava/lang/String;)V

    .line 438
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    goto :goto_0

    .line 441
    :cond_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    if-ne v0, v7, :cond_1

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    const/16 v3, 0x12

    if-ne v0, v3, :cond_1

    .line 442
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 443
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 444
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 446
    new-instance v3, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v1, v0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    .line 447
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v8}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    goto :goto_0

    .line 450
    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    const/16 v3, 0x8

    if-eq v0, v3, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    const/16 v3, 0xd

    if-eq v0, v3, :cond_2

    .line 453
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    :cond_2
    const/4 v3, 0x0

    .line 457
    :goto_0
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v3}, Lorg/antlr/stringtemplate/StringTemplate;->defineFormalArgument(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplate;)V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 460
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 461
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public final args(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 394
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->arg(Lorg/antlr/stringtemplate/StringTemplate;)V

    :goto_0
    const/4 v0, 0x1

    .line 398
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    .line 399
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 400
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->arg(Lorg/antlr/stringtemplate/StringTemplate;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 410
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 411
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public final defaultValuePair(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/16 v0, 0x15

    .line 572
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    const/4 v0, 0x6

    .line 573
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 574
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->keyValue()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0

    .line 575
    const-string v1, "_default_"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 578
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 579
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public final group(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/GroupParser;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    const/4 v0, 0x4

    .line 120
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    const/4 v0, 0x1

    .line 121
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v1

    const/4 v2, 0x5

    .line 122
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 123
    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setName(Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v1

    const/4 v3, 0x6

    const/16 v4, 0x9

    const/4 v5, 0x7

    if-eq v1, v3, :cond_0

    if-eq v1, v5, :cond_1

    if-eq v1, v4, :cond_1

    .line 141
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 128
    :cond_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 129
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v1

    .line 130
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 131
    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->setSuperGroup(Ljava/lang/String;)V

    .line 146
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v1

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_3

    .line 176
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 149
    :cond_2
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 150
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v1

    .line 151
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 152
    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->implementInterface(Ljava/lang/String;)V

    .line 156
    :goto_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-ne v1, v3, :cond_3

    .line 157
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 158
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v1

    .line 159
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 160
    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->implementInterface(Ljava/lang/String;)V

    goto :goto_0

    .line 180
    :cond_3
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    const/4 v1, 0x0

    .line 185
    :goto_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v4, 0xe

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eq v3, v2, :cond_4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v7, 0xa

    if-ne v3, v7, :cond_6

    :cond_4
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    if-eq v3, v2, :cond_5

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v7, 0xc

    if-eq v3, v7, :cond_5

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    if-ne v3, v4, :cond_6

    :cond_5
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    if-eq v3, v2, :cond_9

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v7, 0xb

    if-eq v3, v7, :cond_9

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v7, 0xd

    if-eq v3, v7, :cond_9

    .line 188
    :cond_6
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    if-ne v3, v2, :cond_7

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    if-ne v3, v4, :cond_7

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v4, 0x13

    if-ne v3, v4, :cond_7

    .line 189
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->mapdef(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    goto :goto_2

    :cond_7
    if-lt v1, v0, :cond_8

    return-void

    .line 192
    :cond_8
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 186
    :cond_9
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->template(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 200
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 201
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public final keyValue()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 591
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_3

    const/16 v3, 0x8

    if-eq v2, v3, :cond_2

    const/16 v3, 0x14

    if-eq v2, v3, :cond_2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_1

    const/16 v3, 0x10

    if-ne v2, v3, :cond_0

    .line 594
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 595
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 596
    new-instance v2, Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupParser;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    return-object v2

    .line 623
    :cond_0
    new-instance v2, Lantlr/NoViableAltException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v2

    .line 601
    :cond_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 602
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 603
    new-instance v2, Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/GroupParser;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    return-object v2

    :cond_2
    return-object v1

    .line 608
    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 609
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 610
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    const-string v2, "key"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 612
    sget-object p0, Lorg/antlr/stringtemplate/language/ASTExpr;->MAP_KEY_VALUE:Lorg/antlr/stringtemplate/StringTemplate;

    return-object p0

    .line 611
    :cond_4
    new-instance v0, Lantlr/SemanticException;

    const-string v2, "k.getText().equals(\"key\")"

    invoke-direct {v0, v2}, Lantlr/SemanticException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 628
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 629
    sget-object v2, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-object v1
.end method

.method public final keyValuePair(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 551
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    const/16 v1, 0xf

    .line 552
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    const/4 v1, 0x6

    .line 553
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 554
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->keyValue()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    .line 555
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 558
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 559
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public final map()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 466
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/16 v1, 0x13

    .line 470
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 471
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->mapPairs(Ljava/util/Map;)V

    const/16 v1, 0x14

    .line 472
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 475
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 476
    sget-object v2, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-object v0
.end method

.method public final mapPairs(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 487
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v1

    const/16 v2, 0xf

    if-eq v1, v2, :cond_1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_0

    .line 526
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->defaultValuePair(Ljava/util/Map;)V

    return-void

    .line 531
    :cond_0
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 490
    :cond_1
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->keyValuePair(Ljava/util/Map;)V

    .line 494
    :goto_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-ne v1, v3, :cond_2

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 495
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 496
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->keyValuePair(Ljava/util/Map;)V

    goto :goto_0

    .line 505
    :cond_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v1

    if-eq v1, v3, :cond_4

    const/16 p1, 0x14

    if-ne v1, p1, :cond_3

    return-void

    .line 518
    :cond_3
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 508
    :cond_4
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 509
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->defaultValuePair(Ljava/util/Map;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 536
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 537
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public final mapdef(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const-string v0, "redefinition of template as map: "

    const-string v1, "redefinition of map: "

    const/4 v2, 0x1

    .line 366
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v2

    const/4 v3, 0x5

    .line 367
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    const/16 v3, 0xe

    .line 368
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 369
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->map()Ljava/util/Map;

    move-result-object v3

    .line 371
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 372
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    return-void

    .line 374
    :cond_0
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->isDefinedInThisGroup(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 375
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    return-void

    .line 378
    :cond_1
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineMap(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 383
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 384
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 2

    .line 75
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/GroupParser;->group:Lorg/antlr/stringtemplate/StringTemplateGroup;

    if-eqz p0, :cond_0

    .line 76
    const-string v0, "template group parse error"

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void

    .line 79
    :cond_0
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "template group parse error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 80
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p1, p0}, Lantlr/RecognitionException;->printStackTrace(Ljava/io/PrintStream;)V

    return-void
.end method

.method public final template(Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const-string v0, "redefinition of template: "

    const/4 v1, 0x1

    .line 221
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v2}, Lantlr/Token;->getLine()I

    move-result v2

    .line 225
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v4, 0xe

    const/16 v5, 0xa

    const/4 v6, 0x2

    const/4 v7, 0x5

    if-eq v3, v7, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    if-ne v3, v5, :cond_1

    :cond_0
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/16 v8, 0xc

    if-eq v3, v7, :cond_3

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    if-eq v3, v8, :cond_3

    .line 337
    :cond_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    if-ne v0, v7, :cond_2

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    if-ne v0, v4, :cond_2

    .line 338
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 339
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 340
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 341
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v1

    .line 342
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 343
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplateAlias(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    return-void

    .line 346
    :cond_2
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 227
    :cond_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v3

    const/4 v6, 0x0

    if-eq v3, v7, :cond_9

    if-ne v3, v5, :cond_8

    .line 230
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 231
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 232
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    const/16 v3, 0xb

    .line 233
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 234
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v3

    .line 235
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 237
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v5, v9}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMangledRegionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 238
    invoke-virtual {p1, v5}, Lorg/antlr/stringtemplate/StringTemplateGroup;->isDefinedInThisGroup(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v9, " line "

    const-string v10, "group "

    if-eqz v5, :cond_4

    .line 239
    :try_start_1
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, ": redefinition of template region: @"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v5, "."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    .line 241
    new-instance p1, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {p1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    goto/16 :goto_1

    .line 246
    :cond_4
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v5

    if-nez v5, :cond_5

    .line 248
    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v11

    const-string v12, ": reference to region within undefined template: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    move v11, v1

    goto :goto_0

    :cond_5
    const/4 v11, 0x0

    .line 252
    :goto_0
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Lorg/antlr/stringtemplate/StringTemplate;->containsRegionName(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 253
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v10}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v9, ": template "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v9, " has no region called "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    move v11, v1

    :cond_6
    if-eqz v11, :cond_7

    .line 258
    new-instance p1, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {p1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    goto :goto_1

    .line 261
    :cond_7
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    invoke-virtual {p1, v0, v3, v6, v5}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineRegionTemplate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p1

    goto :goto_1

    .line 288
    :cond_8
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 272
    :cond_9
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v3

    .line 273
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 274
    invoke-virtual {v3}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    .line 276
    invoke-virtual {p1, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->isDefinedInThisGroup(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 277
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    .line 278
    new-instance p1, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {p1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    goto :goto_1

    .line 281
    :cond_a
    invoke-virtual {p1, v3, v6}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineTemplate(Ljava/lang/String;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p1

    :goto_1
    if-eqz p1, :cond_b

    .line 292
    invoke-virtual {p1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setGroupFileLine(I)V

    .line 293
    :cond_b
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 295
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    const/16 v2, 0xd

    if-eq v0, v7, :cond_d

    if-ne v0, v2, :cond_c

    .line 303
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->defineEmptyFormalArgumentList()V

    goto :goto_2

    .line 308
    :cond_c
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 298
    :cond_d
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->args(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 312
    :goto_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 313
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 315
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LA(I)I

    move-result v0

    const/16 v2, 0xf

    if-eq v0, v2, :cond_f

    const/16 v2, 0x10

    if-ne v0, v2, :cond_e

    .line 325
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 326
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 327
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V

    return-void

    .line 332
    :cond_e
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/GroupParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 318
    :cond_f
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/GroupParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 319
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/GroupParser;->match(I)V

    .line 320
    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 351
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/GroupParser;->reportError(Lantlr/RecognitionException;)V

    .line 352
    sget-object v0, Lorg/antlr/stringtemplate/language/GroupParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/GroupParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method
