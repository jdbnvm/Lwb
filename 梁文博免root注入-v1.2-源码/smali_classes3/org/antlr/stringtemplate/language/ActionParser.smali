.class public Lorg/antlr/stringtemplate/language/ActionParser;
.super Lantlr/LLkParser;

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

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_2()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_2:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_3()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_3:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_4()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_5()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_6()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_7()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_8()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_9()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_9:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_10()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_10:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_11()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_12()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionParser;->mk_tokenSet_13()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_13:Lantlr/collections/impl/BitSet;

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

    invoke-direct {p0, p1, v0}, Lantlr/LLkParser;-><init>(Lantlr/ParserSharedInputState;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    sget-object p1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->tokenNames:[Ljava/lang/String;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->buildTokenTypeASTClassMap()V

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

    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionParser;-><init>(Lantlr/TokenBuffer;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenBuffer;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenBuffer;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    sget-object p1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->tokenNames:[Ljava/lang/String;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->buildTokenTypeASTClassMap()V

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

    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionParser;-><init>(Lantlr/TokenStream;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenStream;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenStream;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    sget-object p1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->tokenNames:[Ljava/lang/String;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->buildTokenTypeASTClassMap()V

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

    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionParser;-><init>(Lantlr/TokenStream;I)V

    iput-object p2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 1

    const/4 v0, 0x2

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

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

    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :cond_0
    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifCondition()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_1

    :cond_1
    :pswitch_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-eq v3, v2, :cond_3

    const/16 v4, 0xf

    if-ne v3, v4, :cond_2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->optionList()Ljava/util/Map;

    move-result-object v2
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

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

    :cond_4
    :try_start_4
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifCondition()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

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

    :goto_2
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_5

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_3
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-object v2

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v4, 0x21

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    new-instance v4, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-direct {v4}, Lorg/antlr/stringtemplate/StringTemplate;-><init>()V

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v5}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/antlr/stringtemplate/StringTemplate;->setTemplate(Ljava/lang/String;)V

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateToken;

    iget-object v2, v2, Lorg/antlr/stringtemplate/language/StringTemplateToken;->args:Ljava/util/List;

    invoke-virtual {v4, v2}, Lorg/antlr/stringtemplate/StringTemplate;->defineFormalArguments(Ljava/util/List;)V

    invoke-virtual {v3, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setStringTemplate(Lorg/antlr/stringtemplate/StringTemplate;)V

    :cond_0
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_0
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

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

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_9

    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_2

    :try_start_2
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v0, v5, v4}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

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

    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto/16 :goto_6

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

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->mark()I

    move-result v3

    iget-object v10, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v11, v10, Lantlr/ParserSharedInputState;->guessing:I

    add-int/2addr v11, v2

    iput v11, v10, Lantlr/ParserSharedInputState;->guessing:I
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_2

    :try_start_4
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->singleArg()V
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_0

    move v9, v2

    :catch_0
    :try_start_5
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->rewind(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v10, v3, Lantlr/ParserSharedInputState;->guessing:I

    sub-int/2addr v10, v2

    iput v10, v3, Lantlr/ParserSharedInputState;->guessing:I

    :cond_2
    if-eqz v9, :cond_3

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->singleArg()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_4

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

    :cond_4
    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argumentAssignment()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v8, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v8}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v8, 0x13

    if-ne v3, v8, :cond_5

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argumentAssignment()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v8, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v8}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_1

    :cond_5
    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_7

    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_5
    .catch Lantlr/RecognitionException; {:try_start_5 .. :try_end_5} :catch_2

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

    :try_start_7
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_6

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

    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_3

    :catch_1
    move-exception v1

    move-object v0, v2

    goto :goto_5

    :cond_7
    :goto_3
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :goto_4
    move-object v0, v1

    goto :goto_6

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

    :goto_5
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_a

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :cond_9
    :goto_6
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x14

    if-eq v3, v4, :cond_1

    const/16 v4, 0x26

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    :cond_0
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v5

    invoke-virtual {v3, v5}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v5, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x15

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_14:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x14

    if-eq v3, v4, :cond_0

    packed-switch v3, :pswitch_data_0

    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :pswitch_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x23

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    :pswitch_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x22

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    :pswitch_2
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x21

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->primaryExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x18

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->primaryExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_0
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    new-instance v1, Lantlr/NoViableAltException;

    goto/16 :goto_3

    :pswitch_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1f

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    :pswitch_1
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1e

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    :pswitch_2
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1d

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    :pswitch_3
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1c

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    :pswitch_4
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1b

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    :pswitch_5
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x1a

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    :goto_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->singleArg()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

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

    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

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

    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_4

    :cond_1
    :goto_2
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_5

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

    :goto_4
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    :goto_5
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_0

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_0
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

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

    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :cond_0
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifAtom()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    :cond_1
    :pswitch_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->ifAtom()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_5:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    :try_start_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v4

    invoke-virtual {v2, v4}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x10

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v3, 0x11

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_1

    iget-object v4, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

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

    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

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

    :goto_1
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :cond_1
    :goto_2
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v3}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v4, 0x24

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    const/16 v4, 0xd

    invoke-virtual {v3, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    const-string v4, "value"

    invoke-virtual {v3, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->listElement()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x13

    if-ne v3, v4, :cond_1

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->listElement()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_1
    const/16 v2, 0x25

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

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

    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :cond_0
    :pswitch_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    const-string v3, "NOTHING"

    const/16 v4, 0xe

    invoke-virtual {v0, v4, v3}, Lantlr/ASTFactory;->create(ILjava/lang/String;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_1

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

    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_1

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_2

    :cond_2
    :goto_1
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_3

    :cond_3
    :pswitch_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception v1

    :goto_2
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_13:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    :goto_3
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v2, Lantlr/ASTPair;

    invoke-direct {v2}, Lantlr/ASTPair;-><init>()V

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    const/16 v5, 0x10

    if-eq v4, v5, :cond_3

    const/16 v5, 0x14

    if-eq v4, v5, :cond_2

    const/16 v6, 0x20

    if-ne v4, v6, :cond_1

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    const/16 v4, 0x19

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    :cond_1
    new-instance v0, Lantlr/NoViableAltException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    invoke-virtual {v0, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2, v0}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->indirectTemplate()V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x16

    if-ne v3, v4, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_0

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->template()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_1
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_7:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v4, 0x14

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    if-eq v4, v2, :cond_1

    const/16 v5, 0x13

    if-eq v4, v5, :cond_1

    const/16 v5, 0x15

    if-ne v4, v5, :cond_0

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v4, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v4, v1, v5}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_2

    goto :goto_0

    :cond_0
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    const-string v2, "empty expr option"

    goto :goto_0

    :cond_2
    move-object v2, v0

    :goto_0
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_3

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object p1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast p1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_1

    :catch_0
    move-exception p1

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v1, v1, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v1, :cond_4

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v1, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_6:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_1
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v2, Lantlr/ASTPair;

    invoke-direct {v2}, Lantlr/ASTPair;-><init>()V

    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->option(Ljava/util/Map;)V

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x13

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->option(Ljava/util/Map;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v3, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v2, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :cond_0
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-object v0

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    const/16 v5, 0x13

    if-ne v4, v5, :cond_0

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    if-lt v2, v3, :cond_3

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x16

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->anonymousTemplate()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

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

    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_1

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

    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_3

    :cond_2
    :goto_2
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_4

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

    :goto_3
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    :goto_4
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    const/16 v4, 0x24

    if-eq v3, v4, :cond_b

    const/16 v4, 0x19

    const/16 v5, 0x10

    const/16 v6, 0x14

    packed-switch v3, :pswitch_data_0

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

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->mark()I

    move-result v3

    iget-object v9, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v10, v9, Lantlr/ParserSharedInputState;->guessing:I

    add-int/2addr v10, v2

    iput v10, v9, Lantlr/ParserSharedInputState;->guessing:I
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templateInclude()V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    move v7, v2

    :catch_0
    :try_start_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->rewind(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v9, v3, Lantlr/ParserSharedInputState;->guessing:I

    sub-int/2addr v9, v2

    iput v9, v3, Lantlr/ParserSharedInputState;->guessing:I

    :cond_1
    if-eqz v7, :cond_2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templateInclude()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_2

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

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->atom()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-ne v3, v4, :cond_5

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-eq v3, v5, :cond_4

    if-ne v3, v6, :cond_3

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_0

    :cond_3
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->valueExpr()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_5
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_2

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

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->valueExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto/16 :goto_2

    :cond_7
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->function()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_1
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-ne v3, v4, :cond_a

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v3

    if-eq v3, v5, :cond_9

    if-ne v3, v6, :cond_8

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v7, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    goto :goto_1

    :cond_8
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->valueExpr()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v7, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v7}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_1

    :cond_a
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_2

    :cond_b
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->list()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :goto_2
    move-object v0, v1

    goto :goto_3

    :catch_1
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_c

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_3
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    sget-object v1, Lorg/antlr/stringtemplate/StringTemplate;->defaultGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    if-ne v0, v1, :cond_0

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/16 v2, 0x10

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->nonAlternatingTemplateExpr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v2, 0x11

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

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

    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_0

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

    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_1

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_2

    :cond_1
    :goto_1
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception v1

    :goto_2
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    :goto_3
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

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

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->anonymousTemplate()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->namedTemplate()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_3

    iget-object v2, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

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

    :try_start_2
    iput-object v0, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v0, :cond_2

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

    invoke-virtual {v1}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_3

    :cond_3
    :goto_2
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v1

    :goto_3
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_4

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_8:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v1, v0

    :goto_4
    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v1, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v2, Lantlr/ASTPair;

    invoke-direct {v2}, Lantlr/ASTPair;-><init>()V

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v4

    const/16 v5, 0x10

    if-eq v4, v5, :cond_3

    const/16 v5, 0x14

    if-eq v4, v5, :cond_2

    const/16 v6, 0x20

    if-ne v4, v6, :cond_1

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    const/16 v4, 0x19

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v3}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v4, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_1
    new-instance v0, Lantlr/NoViableAltException;

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->getFilename()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v0

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v0}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v0

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2, v0}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->argList()V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->indirectTemplate()V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v0, v2, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v0, v0, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v0, :cond_5

    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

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

    :try_start_2
    iput-object v1, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    if-eqz v1, :cond_4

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

    invoke-virtual {v2}, Lantlr/ASTPair;->advanceChildToEnd()V

    goto :goto_2

    :catch_0
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_3

    :cond_5
    :goto_2
    iget-object v0, v2, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    :goto_3
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_6

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_12:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    move-object v0, v1

    :goto_4
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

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

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->mark()I

    move-result v2

    iget-object v6, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v7, v6, Lantlr/ParserSharedInputState;->guessing:I

    add-int/2addr v7, v3

    iput v7, v6, Lantlr/ParserSharedInputState;->guessing:I
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->parallelArrayTemplateApplication()V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    move v5, v3

    :catch_0
    :try_start_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->rewind(I)V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v6, v2, Lantlr/ParserSharedInputState;->guessing:I

    sub-int/2addr v6, v3

    iput v6, v2, Lantlr/ParserSharedInputState;->guessing:I

    :cond_0
    if-eqz v5, :cond_1

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->parallelArrayTemplateApplication()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v3}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    goto :goto_1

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

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->expr()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :cond_2
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v2

    const/16 v4, 0x16

    if-ne v2, v4, :cond_4

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v5, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v5, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v4, v4, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v4, :cond_3

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    :cond_3
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->template()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    :goto_0
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->LA(I)I

    move-result v2

    const/16 v4, 0x13

    if-ne v2, v4, :cond_2

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->template()V

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v2, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    goto :goto_0

    :cond_4
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :goto_1
    move-object v0, v1

    goto :goto_2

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

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_6

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_4:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_2
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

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

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    new-instance v1, Lantlr/ASTPair;

    invoke-direct {v1}, Lantlr/ASTPair;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->LT(I)Lantlr/Token;

    move-result-object v2

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v2}, Lantlr/ASTFactory;->create(Lantlr/Token;)Lantlr/collections/AST;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    invoke-virtual {v3, v1, v2}, Lantlr/ASTFactory;->makeASTRoot(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v3, 0x10

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ActionParser;->templatesExpr()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->astFactory:Lantlr/ASTFactory;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    invoke-virtual {v3, v1, v4}, Lantlr/ASTFactory;->addASTChild(Lantlr/ASTPair;Lantlr/collections/AST;)V

    const/16 v3, 0x11

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionParser;->match(I)V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v3, v3, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v3, :cond_0

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    const-string v3, "value"

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    :cond_0
    iget-object v1, v1, Lantlr/ASTPair;->root:Lantlr/collections/AST;

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionParser;->inputState:Lantlr/ParserSharedInputState;

    iget v2, v2, Lantlr/ParserSharedInputState;->guessing:I

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v2, Lorg/antlr/stringtemplate/language/ActionParser;->_tokenSet_11:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    :goto_0
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionParser;->returnAST:Lantlr/collections/AST;

    return-void

    :cond_1
    throw v1
.end method
