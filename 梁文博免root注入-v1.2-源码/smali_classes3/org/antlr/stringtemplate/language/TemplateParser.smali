.class public Lorg/antlr/stringtemplate/language/TemplateParser;
.super Lantlr/LLkParser;

# interfaces
.implements Lorg/antlr/stringtemplate/language/TemplateParserTokenTypes;


# static fields
.field public static final _tokenNames:[Ljava/lang/String;

.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;

.field public static final _tokenSet_1:Lantlr/collections/impl/BitSet;


# instance fields
.field protected self:Lorg/antlr/stringtemplate/StringTemplate;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x18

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

    const-string v2, "LITERAL"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "NEWLINE"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "ACTION"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "IF"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "ELSEIF"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "ELSE"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "ENDIF"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "REGION_REF"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "REGION_DEF"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "EXPR"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "TEMPLATE"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "IF_EXPR"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "ESC_CHAR"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "ESC"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "HEX"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "SUBTEMPLATE"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "NESTED_PARENS"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "INDENT"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "COMMENT"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "LINE_BREAK"

    aput-object v2, v0, v1

    sput-object v0, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenNames:[Ljava/lang/String;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/TemplateParser;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/TemplateParser;->mk_tokenSet_1()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>(Lantlr/ParserSharedInputState;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lantlr/LLkParser;-><init>(Lantlr/ParserSharedInputState;I)V

    sget-object p1, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenBuffer;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;-><init>(Lantlr/TokenBuffer;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenBuffer;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenBuffer;I)V

    sget-object p1, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lantlr/TokenStream;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;-><init>(Lantlr/TokenStream;I)V

    return-void
.end method

.method protected constructor <init>(Lantlr/TokenStream;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lantlr/LLkParser;-><init>(Lantlr/TokenStream;I)V

    sget-object p1, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenNames:[Ljava/lang/String;

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->tokenNames:[Ljava/lang/String;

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
        0x700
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
        0x1ff0
        0x0
    .end array-data
.end method


# virtual methods
.method public final action(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    const-string v0, "_subtemplate"

    const-string v1, "super."

    const-string v2, "template "

    const-string v3, "reference to region within undefined template: "

    const/4 v4, 0x1

    :try_start_0
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LA(I)I

    move-result v5
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, 0x6

    if-eq v5, v6, :cond_c

    const/4 v6, 0x7

    const/4 v7, 0x0

    if-eq v5, v6, :cond_7

    const-string v0, "()"

    const/4 v6, 0x0

    const/16 v8, 0xb

    if-eq v5, v8, :cond_2

    const/16 v1, 0xc

    if-ne v5, v1, :cond_1

    :try_start_1
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v2

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    invoke-virtual {v2}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    const-string v3, "::="

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-lt v3, v4, :cond_0

    invoke-virtual {v1, v6, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v3, v3, 0x3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    const/4 v5, 0x2

    invoke-virtual {v3, p1, v4, v1, v5}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Ljava/lang/String;I)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    check-cast v2, Lorg/antlr/stringtemplate/language/ChunkToken;

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/language/ChunkToken;->getIndentation()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->parseAction(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/ASTExpr;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->setIndentation(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->addChunk(Lorg/antlr/stringtemplate/language/Expr;)V

    return-void

    :cond_0
    const-string v0, "embedded region definition screwed up"

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/TemplateParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v5

    invoke-virtual {p0, v8}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    invoke-virtual {v5}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v9

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getUnMangledTemplateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v10

    invoke-virtual {v10, v9}, Lorg/antlr/stringtemplate/StringTemplateGroup;->lookupTemplate(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v10

    if-nez v10, :cond_3

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v6

    new-instance v11, Ljava/lang/StringBuffer;

    invoke-direct {v11, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    move v6, v4

    :cond_3
    invoke-virtual {v10, v8}, Lorg/antlr/stringtemplate/StringTemplate;->containsRegionName(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, " has no region called "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->error(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v2

    invoke-virtual {v2, v9, v8}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getMangledRegionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    move v4, v6

    :goto_0
    move v6, v4

    goto :goto_1

    :cond_5
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1, p1, v8}, Lorg/antlr/stringtemplate/StringTemplateGroup;->defineImplicitRegionTemplate(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object v7

    :goto_1
    if-nez v6, :cond_6

    check-cast v5, Lorg/antlr/stringtemplate/language/ChunkToken;

    invoke-virtual {v5}, Lorg/antlr/stringtemplate/language/ChunkToken;->getIndentation()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->parseAction(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/ASTExpr;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/antlr/stringtemplate/language/ASTExpr;->setIndentation(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->addChunk(Lorg/antlr/stringtemplate/language/Expr;)V

    :cond_6
    return-void

    :cond_7
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->parseAction(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/ASTExpr;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    new-instance v3, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v5

    invoke-direct {v3, v5, v7}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->addChunk(Lorg/antlr/stringtemplate/language/Expr;)V

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/TemplateParser;->template(Lorg/antlr/stringtemplate/StringTemplate;)V

    if-eqz v2, :cond_8

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/language/ConditionalExpr;->setSubtemplate(Lorg/antlr/stringtemplate/StringTemplate;)V

    :cond_8
    :goto_2
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LA(I)I

    move-result v1

    const/16 v3, 0x8

    if-ne v1, v3, :cond_9

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/antlr/stringtemplate/StringTemplate;->parseAction(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/ASTExpr;

    move-result-object v3

    new-instance v5, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v6

    invoke-direct {v5, v6, v7}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/language/TemplateParser;->template(Lorg/antlr/stringtemplate/StringTemplate;)V

    if-eqz v2, :cond_8

    invoke-virtual {v2, v3, v5}, Lorg/antlr/stringtemplate/language/ConditionalExpr;->addElseIfSubtemplate(Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplate;)V

    goto :goto_2

    :cond_9
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LA(I)I

    move-result v0

    const/16 v1, 0xa

    const/16 v3, 0x9

    if-eq v0, v3, :cond_a

    if-eq v0, v1, :cond_b

    new-instance p1, Lantlr/NoViableAltException;

    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/TemplateParser;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/Token;Ljava/lang/String;)V

    throw p1

    :cond_a
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    new-instance v0, Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    invoke-direct {v0, v3, v7}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    const-string p1, "else_subtemplate"

    invoke-virtual {v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->template(Lorg/antlr/stringtemplate/StringTemplate;)V

    if-eqz v2, :cond_b

    invoke-virtual {v2, v0}, Lorg/antlr/stringtemplate/language/ConditionalExpr;->setElseSubtemplate(Lorg/antlr/stringtemplate/StringTemplate;)V

    :cond_b
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    return-void

    :cond_c
    invoke-virtual {p0, v4}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0, v6}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/ChunkToken;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/ChunkToken;->getIndentation()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->parseAction(Ljava/lang/String;)Lorg/antlr/stringtemplate/language/ASTExpr;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/antlr/stringtemplate/language/ASTExpr;->setIndentation(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->addChunk(Lorg/antlr/stringtemplate/language/Expr;)V
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/TemplateParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v0, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenSet_1:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 3

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v0

    sget-object v1, Lorg/antlr/stringtemplate/StringTemplate;->defaultGroup:Lorg/antlr/stringtemplate/StringTemplateGroup;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    if-ne v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "template parse error; template context is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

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

    const-string v1, "template parse error in group "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, " line "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroupFileLine()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "; template context is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final template(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;,
            Lantlr/TokenStreamException;
        }
    .end annotation

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/TemplateParser;->self:Lorg/antlr/stringtemplate/StringTemplate;

    :cond_0
    :goto_0
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->LA(I)I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_3

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    const/4 v0, 0x6

    if-eq v1, v0, :cond_1

    const/4 v0, 0x7

    if-eq v1, v0, :cond_1

    const/16 v0, 0xb

    if-eq v1, v0, :cond_1

    const/16 v0, 0xc

    if-eq v1, v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/TemplateParser;->action(Lorg/antlr/stringtemplate/StringTemplate;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v1

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->LA(I)I

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->LA(I)I

    move-result v0

    const/16 v2, 0xa

    if-eq v0, v2, :cond_0

    new-instance v0, Lorg/antlr/stringtemplate/language/NewlineRef;

    invoke-virtual {v1}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/antlr/stringtemplate/language/NewlineRef;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/antlr/stringtemplate/StringTemplate;->addChunk(Lorg/antlr/stringtemplate/language/Expr;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->LT(I)Lantlr/Token;

    move-result-object v0

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/TemplateParser;->match(I)V

    new-instance v1, Lorg/antlr/stringtemplate/language/StringRef;

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p1, v0}, Lorg/antlr/stringtemplate/language/StringRef;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lorg/antlr/stringtemplate/StringTemplate;->addChunk(Lorg/antlr/stringtemplate/language/Expr;)V
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/TemplateParser;->reportError(Lantlr/RecognitionException;)V

    sget-object v0, Lorg/antlr/stringtemplate/language/TemplateParser;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/TemplateParser;->recover(Lantlr/RecognitionException;Lantlr/collections/impl/BitSet;)V

    return-void
.end method
