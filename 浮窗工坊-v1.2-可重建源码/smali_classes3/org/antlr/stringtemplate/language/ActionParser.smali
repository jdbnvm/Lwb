.class public Lorg/antlr/stringtemplate/language/ActionParser;
.super Lantlr/LLkParser;
.source "ActionParser.java"

# interfaces
.implements Lorg/antlr/stringtemplate/language/ActionParserTokenTypes;


# static fields
.field public static final _tokenNames:[Ljava/lang/String;

.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_10:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_11:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_12:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_13:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_14:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_2:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_3:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_4:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_5:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_6:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_7:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_8:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_9:Lantlr/collections/impl/BitSet;


# instance fields
.field protected self:Lorg/antlr/stringtemplate/StringTemplate;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x2c

    .line 1451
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

    const-string v2, "APPLY"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "MULTI_APPLY"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "ARGS"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "INCLUDE"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\"if\""

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "VALUE"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "TEMPLATE"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "FUNCTION"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "SINGLEVALUEARG"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "LIST"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "NOTHING"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "SEMI"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "LPAREN"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "RPAREN"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "\"elseif\""

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "COMMA"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "ID"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "ASSIGN"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "COLON"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "NOT"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "PLUS"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "DOT"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "\"first\""

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "\"rest\""

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "\"last\""

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "\"length\""

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "\"strip\""

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "\"trunc\""

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string v2, "\"super\""

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "ANONYMOUS_TEMPLATE"

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const-string v2, "STRING"

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const-string v2, "INT"

    aput-object v2, v0, v1

    const/16 v1, 0x24

    const-string v2, "LBRACK"

    aput-object v2, v0, v1

    const/16 v1, 0x25

    const-string v2, "RBRACK"

    aput-object v2, v0, v1

    const/16 v1, 0x26

    const-string v2, "DOTDOTDOT"

    aput-object v2, v0, v1

    const/16 v1, 0x27

    const-string v2, "TEMPLATE_ARGS"

    aput-object v2, v0, v1

    const/16 v1, 0x28

    const-string v2, "NESTED_ANONYMOUS_TEMPLATE"

    aput-object v2, v0, v1

    const/16 v1, 0x29

    const-string v2, "ESC_CHAR"

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    const-string v2, "WS"

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    const-string v2, "WS_CHAR"

    aput-object v2, v0, v1

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenNames:[Ljava/lang/String;

    .line 1506
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    .line 1511
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    .line 1516
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    .line 1521
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    .line 1526
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    .line 1531
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    .line 1536
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_6()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    .line 1541
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_7()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    .line 1546
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_8()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    .line 1551
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_9()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    .line 1556
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_10()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    .line 1561
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_11()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    .line 1566
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_12()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    .line 1571
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_13()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    .line 1576
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_14()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_14:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/ParserSharedInputState;)V
    .locals 1

    const/4 v0, 0x2

    .line 97
    invoke-direct {p0, p1, v0}, Lantlr/LLkParser;-><init>(Lantlr/ParserSharedInputState;I)V

    const/4 p1, 0x0

    .line 57
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    .line 98
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->tokenNames:[Ljava/lang/String;

    .line 99
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->buildTokenTypeASTClassMap()V

    .line 100
    new-instance p1, Lantlr/ASTFactory;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getTokenTypeToASTClassMap()Ljava/util/Hashtable;

    move-result-object v0

    invoke-direct {p1, v0}, Lantlr/ASTFactory;-><init>(Ljava/util/Hashtable;)V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenBuffer;)V
    .locals 1

    const/4 v0, 0x2

    .line 82
    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionParser;-><init>(Lantlr/TokenBuffer;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenBuffer;I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenBuffer;I)V

    const/4 p1, 0x0

    .line 57
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    .line 76
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->tokenNames:[Ljava/lang/String;

    .line 77
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->buildTokenTypeASTClassMap()V

    .line 78
    new-instance p1, Lantlr/ASTFactory;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getTokenTypeToASTClassMap()Ljava/util/Hashtable;

    move-result-object p2

    invoke-direct {p1, p2}, Lantlr/ASTFactory;-><init>(Ljava/util/Hashtable;)V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenStream;)V
    .locals 1

    const/4 v0, 0x2

    .line 93
    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionParser;-><init>(Lantlr/TokenStream;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenStream;I)V
    .locals 0

    .line 86
    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenStream;I)V

    const/4 p1, 0x0

    .line 57
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    .line 87
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->tokenNames:[Ljava/lang/String;

    .line 88
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->buildTokenTypeASTClassMap()V

    .line 89
    new-instance p1, Lantlr/ASTFactory;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getTokenTypeToASTClassMap()Ljava/util/Hashtable;

    move-result-object p2

    invoke-direct {p1, p2}, Lantlr/ASTFactory;-><init>(Ljava/util/Hashtable;)V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenStream;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 1

    const/4 v0, 0x2

    .line 60
    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionParser;-><init>(Lantlr/TokenStream;I)V

    .line 61
    iput-object p2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 1

    const/4 v0, 0x2

    .line 1503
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

    .line 1508
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x1ffc110000L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_10()[J
    .locals 1

    const/4 v0, 0x2

    .line 1553
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0xe00100000L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_11()[J
    .locals 1

    const/4 v0, 0x2

    .line 1558
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x20034a8002L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_12()[J
    .locals 1

    const/4 v0, 0x2

    .line 1563
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x20014a8002L    # 6.79145666E-313
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_13()[J
    .locals 1

    const/4 v0, 0x2

    .line 1568
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x2000080000L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_14()[J
    .locals 1

    const/4 v0, 0x2

    .line 1573
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0xa0000
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_2()[J
    .locals 1

    const/4 v0, 0x2

    .line 1513
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3fff190000L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_3()[J
    .locals 1

    const/4 v0, 0x2

    .line 1518
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x3fff5b8002L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_4()[J
    .locals 1

    const/4 v0, 0x2

    .line 1523
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x28002
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_5()[J
    .locals 1

    const/4 v0, 0x2

    .line 1528
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x20000
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_6()[J
    .locals 1

    const/4 v0, 0x2

    .line 1533
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x80002
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_7()[J
    .locals 1

    const/4 v0, 0x2

    .line 1538
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x20000a0002L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_8()[J
    .locals 1

    const/4 v0, 0x2

    .line 1543
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x20004a8002L
        0x0
    .end array-data
.end method

.method private static final mk_tokenSet_9()[J
    .locals 1

    const/4 v0, 0x2

    .line 1548
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x1ffe110000L
        0x0
    .end array-data
.end method


# virtual methods
.method public final action()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 107
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 111
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x11

    const/16 v5, 0x8

    const/16 v6, 0x10

    if-eq v3, v5, :cond_4

    if-eq v3, v6, :cond_1

    const/16 v5, 0x12

    if-eq v3, v5, :cond_0

    const/16 v4, 0x14

    if-eq v3, v4, :cond_1

    packed-switch v3, :pswitch_data_0

    .line 175
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 165
    :cond_0
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 166
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 167
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifCondition()V

    .line 168
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 169
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 170
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_1

    .line 126
    :cond_1
    :pswitch_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    .line 127
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 129
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-eq v3, v2, :cond_3

    const/16 v4, 0xf

    if-ne v3, v4, :cond_2

    .line 132
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 133
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->optionList()Ljava/util/Map;

    move-result-object v2
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 134
    :try_start_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 143
    :cond_2
    :try_start_2
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :cond_3
    move-object v2, v0

    .line 147
    :goto_0
    :try_start_3
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0

    move-object v0, v2

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_2

    .line 153
    :cond_4
    :try_start_4
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 154
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 155
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 156
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 157
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifCondition()V

    .line 158
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 159
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 160
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_1

    :goto_1
    move-object v2, v0

    move-object v0, v1

    goto :goto_3

    :catch_1
    move-exception v1

    move-object v2, v0

    .line 180
    :goto_2
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_5

    .line 181
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 182
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 187
    :goto_3
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-object v2

    .line 184
    :cond_5
    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final anonymousTemplate()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 623
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 624
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 630
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    .line 631
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 632
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v4, 0x21

    .line 633
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 634
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    .line 636
    new-instance v4, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {v4}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    .line 637
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v5}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    .line 638
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 639
    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V

    .line 640
    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateToken;

    iget-object v2, v2, Lorg/antlr/stringtemplate/language/StringTemplateToken;->args:Ljava/util/List;

    invoke-virtual {v4, v2}, Lorg/antlr/stringtemplate/StringTemplate;->defineFormalArguments(Ljava/util/List;)V

    .line 641
    invoke-virtual {v3, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setStringTemplate(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 644
    :cond_0
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 647
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    .line 648
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 649
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 654
    :goto_0
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 651
    :cond_1
    throw v1
.end method

.method public final argList()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1219
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 1220
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 1224
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    const-string v4, "ARGS"

    const/4 v5, 0x6

    const/16 v6, 0x11

    const/4 v7, 0x2

    const/16 v8, 0x10

    if-ne v3, v8, :cond_1

    :try_start_1
    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-ne v3, v6, :cond_1

    .line 1225
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1226
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1227
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_9

    .line 1228
    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_2

    .line 1229
    :try_start_2
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v0, v5, v4}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    .line 1230
    :try_start_3
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

    .line 1231
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 1233
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto/16 :goto_6

    .line 1238
    :cond_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/4 v9, 0x0

    if-ne v3, v8, :cond_2

    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v10

    invoke-virtual {v3, v10}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1239
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->mark()I

    move-result v3

    .line 1241
    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v11, v10, Lantlr/ParserSharedInputState;->guessing:I

    add-int/2addr v11, v2

    iput v11, v10, Lantlr/ParserSharedInputState;->guessing:I
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_2

    .line 1244
    :try_start_4
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->singleArg()V
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_0

    move v9, v2

    .line 1250
    :catch_0
    :try_start_5
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->rewind(I)V

    .line 1251
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v10, v3, Lantlr/ParserSharedInputState;->guessing:I

    sub-int/2addr v10, v2

    iput v10, v3, Lantlr/ParserSharedInputState;->guessing:I

    :cond_2
    if-eqz v9, :cond_3

    .line 1254
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->singleArg()V

    .line 1255
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1256
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_4

    .line 1258
    :cond_3
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-ne v3, v8, :cond_8

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v9, 0x14

    if-eq v3, v9, :cond_4

    invoke-virtual {p0, v7}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v9, 0x26

    if-ne v3, v9, :cond_8

    .line 1259
    :cond_4
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1260
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argumentAssignment()V

    .line 1261
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v8, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v8}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1265
    :goto_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v8, 0x13

    if-ne v3, v8, :cond_5

    .line 1266
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1267
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argumentAssignment()V

    .line 1268
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v8, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v8}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_1

    .line 1276
    :cond_5
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1277
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_7

    .line 1278
    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_5
    .catch Lantlr/RecognitionException; {:try_start_5 .. :try_end_5} :catch_2

    .line 1279
    :try_start_6
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    new-instance v3, Lantlr/collections/impl/ASTArray;

    invoke-direct {v3, v7}, Lantlr/collections/impl/ASTArray;-><init>(I)V

    iget-object v6, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v6, v5, v4}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {v3, v4}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v0, v3}, Lantlr/ASTFactory;->make(Lantlr/collections/impl/ASTArray;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_6
    .catch Lantlr/RecognitionException; {:try_start_6 .. :try_end_6} :catch_1

    .line 1280
    :try_start_7
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_6

    .line 1281
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_2

    :cond_6
    move-object v2, v0

    :goto_2
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 1283
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_3

    :catch_1
    move-exception v1

    move-object v0, v2

    goto :goto_5

    .line 1285
    :cond_7
    :goto_3
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :goto_4
    move-object v0, v1

    goto :goto_6

    .line 1288
    :cond_8
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1
    :try_end_7
    .catch Lantlr/RecognitionException; {:try_start_7 .. :try_end_7} :catch_2

    :catch_2
    move-exception v1

    .line 1293
    :goto_5
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_a

    .line 1294
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1295
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 1300
    :cond_9
    :goto_6
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1297
    :cond_a
    throw v1
.end method

.method public final argumentAssignment()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1403
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 1404
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 1408
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x14

    if-eq v3, v4, :cond_1

    const/16 v4, 0x26

    if-ne v3, v4, :cond_0

    .line 1427
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1428
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1429
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1430
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    .line 1435
    :cond_0
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 1412
    :cond_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v5

    invoke-virtual {v3, v5}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1413
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v5, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1414
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1416
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1417
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x15

    .line 1418
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1419
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    .line 1420
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1421
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 1440
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 1441
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1442
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_14:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 1447
    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1444
    :cond_2
    throw v1
.end method

.method public final atom()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 901
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 902
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 906
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x14

    if-eq v3, v4, :cond_0

    packed-switch v3, :pswitch_data_0

    .line 945
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 928
    :pswitch_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 929
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x23

    .line 930
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 931
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    .line 919
    :pswitch_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 920
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x22

    .line 921
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 922
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    .line 937
    :pswitch_2
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 938
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x21

    .line 939
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 940
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    .line 910
    :cond_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 911
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 912
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 913
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 950
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    .line 951
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 952
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 957
    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 954
    :cond_1
    throw v1

    :pswitch_data_0
    .packed-switch 0x21
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected buildTokenTypeASTClassMap()V
    .locals 1

    const/4 v0, 0x0

    .line 1499
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->tokenTypeToASTClassMap:Ljava/util/Hashtable;

    return-void
.end method

.method public final expr()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 534
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 535
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    .line 539
    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->primaryExpr()V

    .line 540
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    const/4 v2, 0x1

    .line 544
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x18

    if-ne v3, v4, :cond_0

    .line 546
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 547
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 548
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 549
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->primaryExpr()V

    .line 550
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    .line 558
    :cond_0
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 561
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    .line 562
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 563
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 568
    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 565
    :cond_1
    throw v1
.end method

.method public final function()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 994
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 995
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 1000
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 1051
    new-instance v1, Lantlr/NoViableAltException;

    goto/16 :goto_3

    .line 1044
    :pswitch_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1045
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1f

    .line 1046
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    .line 1036
    :pswitch_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1037
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1e

    .line 1038
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    .line 1028
    :pswitch_2
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1029
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1d

    .line 1030
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    .line 1020
    :pswitch_3
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1021
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1c

    .line 1022
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    .line 1012
    :pswitch_4
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1013
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1b

    .line 1014
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    .line 1004
    :pswitch_5
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1005
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1a

    .line 1006
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1055
    :goto_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->singleArg()V

    .line 1056
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1057
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    .line 1058
    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1059
    :try_start_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    new-instance v3, Lantlr/collections/impl/ASTArray;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lantlr/collections/impl/ASTArray;-><init>(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const/16 v5, 0xb

    invoke-virtual {v4, v5}, Lantlr/ASTFactory;->create(I)Lantlr/collections/AST;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {v3, v4}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v0, v3}, Lantlr/ASTFactory;->make(Lantlr/collections/impl/ASTArray;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1060
    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

    .line 1061
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_1

    :cond_0
    move-object v2, v0

    :goto_1
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 1063
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_4

    .line 1065
    :cond_1
    :goto_2
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_5

    .line 1051
    :goto_3
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v1

    .line 1068
    :goto_4
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 1069
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1070
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    .line 1075
    :goto_5
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1072
    :cond_2
    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final ifAtom()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 659
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 660
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    .line 664
    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    .line 665
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 666
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 669
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_0

    .line 670
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 671
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 676
    :goto_0
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 673
    :cond_0
    throw v1
.end method

.method public final ifCondition()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 315
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 316
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 320
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x10

    if-eq v3, v4, :cond_1

    const/16 v4, 0x14

    if-eq v3, v4, :cond_1

    const/16 v4, 0x17

    if-eq v3, v4, :cond_0

    packed-switch v3, :pswitch_data_0

    .line 353
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 343
    :cond_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 344
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 345
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 346
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifAtom()V

    .line 347
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 348
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    .line 335
    :cond_1
    :pswitch_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifAtom()V

    .line 336
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 337
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 358
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 359
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 360
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 365
    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 362
    :cond_2
    throw v1

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final indirectTemplate()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1306
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 1307
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    .line 1314
    :try_start_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v4

    invoke-virtual {v2, v4}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x10

    .line 1315
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1316
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    .line 1317
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1319
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v3, 0x11

    .line 1320
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1321
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    .line 1322
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1323
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_1

    .line 1324
    iget-object v4, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1325
    :try_start_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    new-instance v5, Lantlr/collections/impl/ASTArray;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Lantlr/collections/impl/ASTArray;-><init>(I)V

    iget-object v6, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const-string v7, "value"

    const/16 v8, 0x9

    invoke-virtual {v6, v8, v7}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v6

    check-cast v6, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {v5, v6}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v5

    invoke-virtual {v5, v2}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v2

    invoke-virtual {v2, v3}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v2

    invoke-virtual {v0, v2}, Lantlr/ASTFactory;->make(Lantlr/collections/impl/ASTArray;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1326
    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

    .line 1327
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 1329
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v0, v4

    goto :goto_1

    :catch_1
    move-exception v1

    .line 1333
    :goto_1
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 1334
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1335
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 1340
    :cond_1
    :goto_2
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1337
    :cond_2
    throw v1
.end method

.method public final list()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1080
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 1081
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 1087
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    .line 1088
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1089
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v3}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v4, 0x24

    .line 1090
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1091
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    const/16 v4, 0xd

    .line 1092
    invoke-virtual {v3, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    const-string v4, "value"

    invoke-virtual {v3, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    .line 1094
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->listElement()V

    .line 1095
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1099
    :goto_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x13

    if-ne v3, v4, :cond_1

    .line 1100
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1101
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->listElement()V

    .line 1102
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_1
    const/16 v2, 0x25

    .line 1110
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1111
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 1114
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 1115
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1116
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 1121
    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1118
    :cond_2
    throw v1
.end method

.method public final listElement()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1345
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 1346
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 1350
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x10

    if-eq v3, v4, :cond_3

    const/16 v4, 0x13

    if-eq v3, v4, :cond_0

    const/16 v4, 0x14

    if-eq v3, v4, :cond_3

    packed-switch v3, :pswitch_data_0

    .line 1386
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 1373
    :cond_0
    :pswitch_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 1374
    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1375
    :try_start_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const-string v3, "NOTHING"

    const/16 v4, 0xe

    invoke-virtual {v0, v4, v3}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1376
    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_1

    .line 1377
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v0

    :goto_0
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 1379
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_1

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_2

    .line 1381
    :cond_2
    :goto_1
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_3

    .line 1365
    :cond_3
    :pswitch_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    .line 1366
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1367
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception v1

    .line 1391
    :goto_2
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    .line 1392
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1393
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    .line 1398
    :goto_3
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1395
    :cond_4
    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final namedTemplate()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const-string v0, "super."

    const/4 v1, 0x0

    .line 1158
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 1159
    new-instance v2, Lantlr/ASTPair;

    invoke-direct {v2}, Lantlr/ASTPair;-><init>()V

    const/4 v3, 0x1

    .line 1165
    :try_start_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    const/16 v5, 0x10

    if-eq v4, v5, :cond_3

    const/16 v5, 0x14

    if-eq v4, v5, :cond_2

    const/16 v6, 0x20

    if-ne v4, v6, :cond_1

    .line 1179
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    const/16 v4, 0x19

    .line 1180
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1181
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    .line 1182
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1183
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1184
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1185
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    .line 1186
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    .line 1188
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    .line 1189
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1190
    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    .line 1202
    :cond_1
    new-instance v0, Lantlr/NoViableAltException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v0

    .line 1169
    :cond_2
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    invoke-virtual {v0, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 1170
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2, v0}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1171
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1172
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    .line 1173
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1174
    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    .line 1195
    :cond_3
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->indirectTemplate()V

    .line 1196
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 1197
    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1207
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    .line 1208
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1209
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 1214
    :goto_1
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1211
    :cond_4
    throw v0
.end method

.method public final nonAlternatingTemplateExpr()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 435
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 436
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    .line 442
    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    .line 443
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    const/4 v2, 0x1

    .line 447
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x16

    if-ne v3, v4, :cond_1

    .line 448
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    .line 449
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 450
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 451
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 452
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_0

    const/4 v3, 0x4

    .line 453
    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    .line 455
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->template()V

    .line 456
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    .line 464
    :cond_1
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 467
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 468
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 469
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 474
    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 471
    :cond_2
    throw v1
.end method

.method public final option(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 372
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 373
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 383
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    .line 384
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 385
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v4, 0x14

    .line 386
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 388
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    if-eq v4, v2, :cond_1

    const/16 v5, 0x13

    if-eq v4, v5, :cond_1

    const/16 v5, 0x15

    if-ne v4, v5, :cond_0

    .line 392
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v4, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 393
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 394
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 395
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    .line 396
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 397
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v4, v1, v5}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 398
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_2

    goto :goto_0

    .line 413
    :cond_0
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    .line 406
    :cond_1
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 407
    const-string v2, "empty expr option"

    goto :goto_0

    :cond_2
    move-object v2, v0

    .line 417
    :goto_0
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_3

    .line 418
    invoke-virtual {v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 420
    :cond_3
    iget-object p1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast p1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 423
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v1, v1, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v1, :cond_4

    .line 424
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 425
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 430
    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 427
    :cond_4
    throw p1
.end method

.method public final optionList()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    .line 277
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 279
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 280
    new-instance v2, Lantlr/ASTPair;

    invoke-direct {v2}, Lantlr/ASTPair;-><init>()V

    .line 284
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->option(Ljava/util/Map;)V

    :goto_0
    const/4 v2, 0x1

    .line 288
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x13

    if-ne v3, v4, :cond_0

    .line 290
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 291
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 292
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->option(Ljava/util/Map;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 302
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_1

    .line 303
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 304
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 309
    :cond_0
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-object v0

    .line 306
    :cond_1
    throw v2
.end method

.method public final parallelArrayTemplateApplication()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 479
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 480
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    .line 486
    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    .line 487
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    .line 492
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    const/16 v5, 0x13

    if-ne v4, v5, :cond_0

    .line 493
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 494
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    .line 495
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    if-lt v2, v3, :cond_3

    .line 504
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    .line 505
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 506
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x16

    .line 507
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 508
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->anonymousTemplate()V

    .line 509
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 510
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 511
    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 512
    :try_start_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    new-instance v3, Lantlr/collections/impl/ASTArray;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lantlr/collections/impl/ASTArray;-><init>(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const-string v5, "MULTI_APPLY"

    const/4 v6, 0x5

    invoke-virtual {v4, v6, v5}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {v3, v4}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v0, v3}, Lantlr/ASTFactory;->make(Lantlr/collections/impl/ASTArray;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 514
    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_1

    .line 515
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 517
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_3

    .line 519
    :cond_2
    :goto_2
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_4

    .line 498
    :cond_3
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v1

    .line 522
    :goto_3
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    .line 523
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 524
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    .line 529
    :goto_4
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 526
    :cond_4
    throw v1
.end method

.method public final primaryExpr()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 681
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 682
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 686
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x24

    if-eq v3, v4, :cond_b

    const/16 v4, 0x19

    const/16 v5, 0x10

    const/16 v6, 0x14

    packed-switch v3, :pswitch_data_0

    .line 745
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-eq v3, v5, :cond_0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-eq v3, v6, :cond_0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v9, 0x20

    if-ne v3, v9, :cond_1

    :cond_0
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v9

    invoke-virtual {v3, v9}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 746
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->mark()I

    move-result v3

    .line 748
    iget-object v9, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v10, v9, Lantlr/ParserSharedInputState;->guessing:I

    add-int/2addr v10, v2

    iput v10, v9, Lantlr/ParserSharedInputState;->guessing:I
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 751
    :try_start_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templateInclude()V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    move v7, v2

    .line 757
    :catch_0
    :try_start_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->rewind(I)V

    .line 758
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v9, v3, Lantlr/ParserSharedInputState;->guessing:I

    sub-int/2addr v9, v2

    iput v9, v3, Lantlr/ParserSharedInputState;->guessing:I

    :cond_1
    if-eqz v7, :cond_2

    .line 761
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templateInclude()V

    .line 762
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 763
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_2

    .line 765
    :cond_2
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v7

    invoke-virtual {v3, v7}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_6

    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v7

    invoke-virtual {v3, v7}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 766
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->atom()V

    .line 767
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 771
    :goto_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-ne v3, v4, :cond_5

    .line 773
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 774
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 775
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 777
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-eq v3, v5, :cond_4

    if-ne v3, v6, :cond_3

    .line 781
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 782
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 783
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    .line 794
    :cond_3
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 788
    :cond_4
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->valueExpr()V

    .line 789
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    .line 805
    :cond_5
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_2

    .line 807
    :cond_6
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-ne v3, v5, :cond_7

    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 808
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->valueExpr()V

    .line 809
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 810
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_2

    .line 813
    :cond_7
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 694
    :pswitch_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->function()V

    .line 695
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 699
    :goto_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-ne v3, v4, :cond_a

    .line 701
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 702
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 703
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 705
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-eq v3, v5, :cond_9

    if-ne v3, v6, :cond_8

    .line 709
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 710
    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 711
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_1

    .line 722
    :cond_8
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 716
    :cond_9
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->valueExpr()V

    .line 717
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_1

    .line 733
    :cond_a
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_2

    .line 738
    :cond_b
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->list()V

    .line 739
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 740
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :goto_2
    move-object v0, v1

    goto :goto_3

    :catch_1
    move-exception v1

    .line 818
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_c

    .line 819
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 820
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 825
    :goto_3
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 822
    :cond_c
    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 3

    .line 65
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    .line 66
    sget-object v1, Lorg/antlr/stringtemplate/StringTemplate;->defaultGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    .line 70
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    if-ne v0, v1, :cond_0

    .line 67
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "action parse error; template context is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 70
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "action parse error in group "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " line "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroupFileLine()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "; template context is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final singleArg()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1126
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 1127
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/16 v2, 0x10

    .line 1131
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1132
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    .line 1133
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x11

    .line 1134
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 1135
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    .line 1136
    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1137
    :try_start_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    new-instance v3, Lantlr/collections/impl/ASTArray;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lantlr/collections/impl/ASTArray;-><init>(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const-string v5, "SINGLEVALUEARG"

    const/16 v6, 0xc

    invoke-virtual {v4, v6, v5}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {v3, v4}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v0, v3}, Lantlr/ASTFactory;->make(Lantlr/collections/impl/ASTArray;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1138
    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

    .line 1139
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 1141
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_1

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_2

    .line 1143
    :cond_1
    :goto_1
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception v1

    .line 1146
    :goto_2
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    .line 1147
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 1148
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    .line 1153
    :goto_3
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 1150
    :cond_2
    throw v1
.end method

.method public final template()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 573
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 574
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 579
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x10

    if-eq v3, v4, :cond_1

    const/16 v4, 0x14

    if-eq v3, v4, :cond_1

    const/16 v4, 0x20

    if-eq v3, v4, :cond_1

    const/16 v4, 0x21

    if-ne v3, v4, :cond_0

    .line 590
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->anonymousTemplate()V

    .line 591
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    .line 596
    :cond_0
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    .line 584
    :cond_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->namedTemplate()V

    .line 585
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 600
    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_3

    .line 601
    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 602
    :try_start_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    new-instance v3, Lantlr/collections/impl/ASTArray;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lantlr/collections/impl/ASTArray;-><init>(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Lantlr/ASTFactory;->create(I)Lantlr/collections/AST;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {v3, v4}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v0, v3}, Lantlr/ASTFactory;->make(Lantlr/collections/impl/ASTArray;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 603
    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_2

    .line 604
    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    goto :goto_1

    :cond_2
    move-object v2, v0

    :goto_1
    iput-object v2, v1, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 606
    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_3

    .line 608
    :cond_3
    :goto_2
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v1

    .line 611
    :goto_3
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    .line 612
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 613
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    .line 618
    :goto_4
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 615
    :cond_4
    throw v1
.end method

.method public final templateInclude()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const-string v0, "super."

    const/4 v1, 0x0

    .line 830
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 831
    new-instance v2, Lantlr/ASTPair;

    invoke-direct {v2}, Lantlr/ASTPair;-><init>()V

    const/4 v3, 0x1

    .line 840
    :try_start_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    const/16 v5, 0x10

    if-eq v4, v5, :cond_3

    const/16 v5, 0x14

    if-eq v4, v5, :cond_2

    const/16 v6, 0x20

    if-ne v4, v6, :cond_1

    .line 853
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    const/16 v4, 0x19

    .line 854
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 855
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    .line 856
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 857
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 858
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 859
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    .line 860
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    .line 862
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    .line 863
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    .line 874
    :cond_1
    new-instance v0, Lantlr/NoViableAltException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v0

    .line 843
    :cond_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v0

    .line 844
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v0}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 845
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2, v0}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 846
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 847
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    .line 848
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    .line 868
    :cond_3
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->indirectTemplate()V

    .line 869
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 878
    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v0, v0, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v0, :cond_5

    .line 879
    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 880
    :try_start_1
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    new-instance v3, Lantlr/collections/impl/ASTArray;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lantlr/collections/impl/ASTArray;-><init>(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const-string v5, "include"

    const/4 v6, 0x7

    invoke-virtual {v4, v6, v5}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {v3, v4}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v3, v0}, Lantlr/collections/impl/ASTArray;->add(Lantlr/collections/AST;)Lantlr/collections/impl/ASTArray;

    move-result-object v3

    invoke-virtual {v1, v3}, Lantlr/ASTFactory;->make(Lantlr/collections/impl/ASTArray;)Lantlr/collections/AST;

    move-result-object v1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 881
    :try_start_2
    iput-object v1, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v1, :cond_4

    .line 882
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0

    goto :goto_1

    :cond_4
    move-object v0, v1

    :goto_1
    iput-object v0, v2, Lantlr/ASTPair;->child:Lantlr/collections/AST;

    .line 884
    invoke-virtual {v2}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_3

    .line 886
    :cond_5
    :goto_2
    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 889
    :goto_3
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_6

    .line 890
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 891
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v0, v1

    .line 896
    :goto_4
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 893
    :cond_6
    throw v0
.end method

.method public final templatesExpr()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 193
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 194
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    .line 201
    :try_start_0
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v6

    invoke-virtual {v2, v6}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 202
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->mark()I

    move-result v2

    .line 204
    iget-object v6, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v7, v6, Lantlr/ParserSharedInputState;->guessing:I

    add-int/2addr v7, v3

    iput v7, v6, Lantlr/ParserSharedInputState;->guessing:I
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 207
    :try_start_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->parallelArrayTemplateApplication()V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    move v5, v3

    .line 213
    :catch_0
    :try_start_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->rewind(I)V

    .line 214
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v6, v2, Lantlr/ParserSharedInputState;->guessing:I

    sub-int/2addr v6, v3

    iput v6, v2, Lantlr/ParserSharedInputState;->guessing:I

    :cond_0
    if-eqz v5, :cond_1

    .line 217
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->parallelArrayTemplateApplication()V

    .line 218
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 219
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_1

    .line 221
    :cond_1
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v5

    invoke-virtual {v2, v5}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 222
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    .line 223
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 227
    :cond_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v2

    const/16 v4, 0x16

    if-ne v2, v4, :cond_4

    .line 228
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    .line 229
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v5, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 230
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v5, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 231
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 232
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_3

    const/4 v4, 0x4

    .line 233
    invoke-virtual {v2, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    .line 235
    :cond_3
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->template()V

    .line 236
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    .line 240
    :goto_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v2

    const/16 v4, 0x13

    if-ne v2, v4, :cond_2

    .line 241
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 242
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->template()V

    .line 243
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    .line 258
    :cond_4
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :goto_1
    move-object v0, v1

    goto :goto_2

    .line 261
    :cond_5
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v1

    .line 266
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_6

    .line 267
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 268
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 273
    :goto_2
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 270
    :cond_6
    throw v1
.end method

.method public final valueExpr()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 962
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    .line 963
    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    .line 969
    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    .line 970
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 971
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v3, 0x10

    .line 972
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 973
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    .line 974
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v3, 0x11

    .line 975
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    .line 976
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_0

    const/16 v3, 0x9

    .line 977
    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    const-string v3, "value"

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    .line 979
    :cond_0
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 982
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    .line 983
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    .line 984
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    .line 989
    :goto_0
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    .line 986
    :cond_1
    throw v1
.end method
