.class public Lorg/antlr/stringtemplate/language/ActionEvaluator;
.super Lantlr/TreeParser;

# interfaces
.implements Lorg/antlr/stringtemplate/language/ActionEvaluatorTokenTypes;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/stringtemplate/language/ActionEvaluator$NameValuePair;
    }
.end annotation


# static fields
.field public static final _tokenNames:[Ljava/lang/String;

.field public static final _tokenSet_0:Lantlr/collections/impl/BitSet;


# instance fields
.field protected chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

.field protected out:Lorg/antlr/stringtemplate/StringTemplateWriter;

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

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_tokenNames:[Ljava/lang/String;

    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lantlr/TreeParser;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->out:Lorg/antlr/stringtemplate/StringTemplateWriter;

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_tokenNames:[Ljava/lang/String;

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplateWriter;)V
    .locals 0

    invoke-direct {p0}, Lantlr/TreeParser;-><init>()V

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    iput-object p2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iput-object p3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->out:Lorg/antlr/stringtemplate/StringTemplateWriter;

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
        0xe03102ab0L
        0x0
    .end array-data
.end method


# virtual methods
.method public final action(Lantlr/collections/AST;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->out:Lorg/antlr/stringtemplate/StringTemplateWriter;

    invoke-virtual {v1, v2, v0, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->writeAttribute(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return v0
.end method

.method public final argList(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    if-nez p3, :cond_1

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    :cond_1
    if-nez p1, :cond_2

    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_2
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_4

    const/16 v1, 0xc

    if-ne v0, v1, :cond_3

    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleTemplateArg(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)V

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_2

    :cond_3
    new-instance p2, Lantlr/NoViableAltException;

    invoke-direct {p2, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p2

    :cond_4
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :goto_0
    if-nez v0, :cond_5

    :try_start_1
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_5
    invoke-interface {v0}, Lantlr/collections/AST;->getType()I

    move-result v1

    const/16 v2, 0x15

    if-eq v1, v2, :cond_6

    invoke-interface {v0}, Lantlr/collections/AST;->getType()I

    move-result v1
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v2, 0x26

    if-eq v1, v2, :cond_6

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :cond_6
    :try_start_3
    invoke-virtual {p0, v0, p2, p3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->argumentAssignment(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    move-object p1, v0

    goto :goto_1

    :catch_1
    move-exception p2

    :goto_1
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_7

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_7
    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object p3
.end method

.method public final argumentAssignment(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    if-nez p1, :cond_1

    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_3

    const/16 p3, 0x26

    if-ne v0, p3, :cond_2

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, p3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Lorg/antlr/stringtemplate/StringTemplate;->setPassThroughAttributes(Z)V

    goto :goto_1

    :cond_2
    new-instance p2, Lantlr/NoViableAltException;

    invoke-direct {p2, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p2

    :cond_3
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x14

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    if-eqz v2, :cond_4

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p2, p3, v1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->rawSetArgumentAttribute(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_0
    move-exception p2

    move-object p1, v0

    goto :goto_0

    :catch_1
    move-exception p2

    :goto_0
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_4
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-void
.end method

.method public final attribute(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v1

    const/16 v2, 0x14

    if-eq v1, v2, :cond_7

    const/16 v3, 0x19

    if-eq v1, v3, :cond_2

    packed-switch v1, :pswitch_data_0

    new-instance v1, Lantlr/NoViableAltException;

    invoke-direct {v1, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v1

    :pswitch_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x23

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    new-instance v2, Ljava/lang/Integer;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/Integer;-><init>(Ljava/lang/String;)V

    goto/16 :goto_2

    :pswitch_1
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x22

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_2

    :pswitch_2
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x21

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    new-instance v2, Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    const-string v1, "<anonymous template argument>"

    invoke-virtual {v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_2
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    if-nez v1, :cond_3

    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_3
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v4

    const/16 v5, 0x9

    if-eq v4, v5, :cond_5

    if-ne v4, v2, :cond_4

    move-object v4, v1

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_4
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    :cond_5
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v1, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v4

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1

    if-eqz v4, :cond_6

    move-object v1, v4

    goto :goto_0

    :cond_6
    move-object v1, v0

    :goto_0
    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2, v4, v3, v1}, Lorg/antlr/stringtemplate/language/ASTExpr;->getObjectProperty(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_2

    :catch_0
    move-exception v1

    move-object p1, v2

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v6, v1

    move-object v1, p1

    move-object p1, v6

    goto :goto_1

    :cond_7
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->getAttribute(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception v1

    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_8

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_8
    move-object v2, v0

    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v2

    :pswitch_data_0
    .packed-switch 0x21
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final expr(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_8

    const/4 v2, 0x5

    if-eq v1, v2, :cond_8

    const/4 v2, 0x7

    if-eq v1, v2, :cond_7

    const/16 v2, 0x9

    if-eq v1, v2, :cond_6

    const/16 v2, 0xb

    if-eq v1, v2, :cond_5

    const/16 v2, 0xd

    if-eq v1, v2, :cond_4

    const/16 v2, 0x14

    if-eq v1, v2, :cond_3

    const/16 v2, 0x18

    if-eq v1, v2, :cond_2

    const/16 v2, 0x19

    if-eq v1, v2, :cond_3

    packed-switch v1, :pswitch_data_0

    new-instance v1, Lantlr/NoViableAltException;

    invoke-direct {v1, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v1

    :cond_2
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v4, v2, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_1

    :cond_3
    :pswitch_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->attribute(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->list(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    :cond_5
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->function(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    :cond_6
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5, v2, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->writeAttribute(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v2

    if-lez v2, :cond_9

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v6, v1

    move-object v1, p1

    move-object p1, v6

    goto :goto_0

    :cond_7
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->templateInclude(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    :cond_8
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->templateApplication(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_9

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_9
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x21
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final function(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xb

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v1, :cond_1

    :try_start_1
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    new-instance p1, Lantlr/NoViableAltException;

    goto/16 :goto_1

    :pswitch_0
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1f

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->trunc(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto/16 :goto_0

    :pswitch_1
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1e

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->strip(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :pswitch_2
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1d

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->length(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :pswitch_3
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1c

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->last(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :pswitch_4
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1b

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->rest(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :pswitch_5
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1a

    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :goto_1
    :try_start_3
    invoke-direct {p1, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception v1

    move-object v4, v1

    move-object v1, p1

    move-object p1, v4

    :goto_2
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_3

    :cond_2
    move-object p1, v1

    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v0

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

.method public final ifAtom(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_1
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v0
.end method

.method public final ifCondition(Lantlr/collections/AST;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    if-nez p1, :cond_1

    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_2

    const/16 v1, 0x9

    if-eq v0, v1, :cond_2

    const/16 v1, 0xb

    if-eq v0, v1, :cond_2

    const/16 v1, 0xd

    if-eq v0, v1, :cond_2

    const/16 v1, 0x14

    if-eq v0, v1, :cond_2

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    new-instance v0, Lantlr/NoViableAltException;

    invoke-direct {v0, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v0

    :pswitch_0
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v0, 0x17

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ifAtom(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v1

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v0, v1}, Lorg/antlr/stringtemplate/language/ASTExpr;->testAttributeTrue(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v2, v0

    move-object v0, p1

    move-object p1, v2

    goto :goto_0

    :cond_2
    :pswitch_1
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ifAtom(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->testAttributeTrue(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_3
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x21
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public final list(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xd

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v3, 0x0

    :goto_0
    if-nez v2, :cond_1

    :try_start_1
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {v2}, Lantlr/collections/AST;->getType()I

    move-result v4
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v5, 0x4

    if-eq v4, v5, :cond_4

    const/4 v5, 0x5

    if-eq v4, v5, :cond_4

    const/4 v5, 0x7

    if-eq v4, v5, :cond_4

    const/16 v5, 0x9

    if-eq v4, v5, :cond_4

    const/16 v5, 0xb

    if-eq v4, v5, :cond_4

    const/16 v5, 0x14

    if-eq v4, v5, :cond_4

    if-eq v4, v1, :cond_4

    const/16 v5, 0xe

    if-eq v4, v5, :cond_3

    const/16 v5, 0x18

    if-eq v4, v5, :cond_4

    const/16 v5, 0x19

    if-eq v4, v5, :cond_4

    packed-switch v4, :pswitch_data_0

    const/4 v1, 0x1

    if-lt v3, v1, :cond_2

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    new-instance v1, Lorg/antlr/stringtemplate/language/Cat;

    invoke-direct {v1, v0}, Lorg/antlr/stringtemplate/language/Cat;-><init>(Ljava/util/List;)V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :cond_2
    :try_start_3
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v2}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    :cond_3
    move-object v4, v2

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v2, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v2}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v2

    new-instance v4, Lorg/antlr/stringtemplate/language/ActionEvaluator$1;

    invoke-direct {v4, p0}, Lorg/antlr/stringtemplate/language/ActionEvaluator$1;-><init>(Lorg/antlr/stringtemplate/language/ActionEvaluator;)V

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    :pswitch_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v4

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    if-eqz v4, :cond_5

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0

    :cond_5
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v2, p1

    move-object p1, v0

    :goto_2
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    const/4 v1, 0x0

    if-eqz v2, :cond_6

    invoke-interface {v2}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_3

    :cond_6
    move-object p1, v2

    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x21
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public reportError(Lantlr/RecognitionException;)V
    .locals 1

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    const-string v0, "eval tree parse error"

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xc

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v2, v1

    move-object v1, p1

    move-object p1, v2

    goto :goto_0

    :catch_1
    move-exception v1

    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_1
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v0
.end method

.method public final singleTemplateArg(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    const-string v0, "template "

    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v1, :cond_0

    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xc

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    if-eqz v2, :cond_3

    invoke-virtual {p2}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v5

    if-ne v5, v3, :cond_1

    invoke-interface {v1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    aget-object v1, v1, v3

    check-cast v1, Ljava/lang/String;

    move-object v4, v1

    :cond_1
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v3, :cond_2

    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string p3, " must have exactly one formal arg in template context "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    iget-object p3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p3}, Lorg/antlr/stringtemplate/StringTemplate;->getEnclosingInstanceStackString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v1, p2, p3, v4, v2}, Lorg/antlr/stringtemplate/StringTemplate;->rawSetArgumentAttribute(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_0
    move-exception p2

    move-object p1, v1

    goto :goto_0

    :catch_1
    move-exception p2

    :goto_0
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_3
    :goto_1
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-void
.end method

.method public final template(Lantlr/collections/AST;Ljava/util/Vector;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    :try_start_0
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v0, 0xa

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v0, :cond_1

    :try_start_1
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {v0}, Lantlr/collections/AST;->getType()I

    move-result v1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_5

    const/16 v2, 0x14

    if-eq v1, v2, :cond_3

    const/16 v2, 0x21

    if-ne v1, v2, :cond_2

    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {p2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v0}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    :cond_3
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3, v4, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getEmbeddedInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentsAST(Lorg/antlr/stringtemplate/language/StringTemplateAST;)V

    invoke-virtual {p2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    new-instance p1, Lantlr/MismatchedTokenException;

    invoke-direct {p1}, Lantlr/MismatchedTokenException;-><init>()V

    throw p1

    :cond_5
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v0}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    move-object v3, v1

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v1, :cond_8

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v4

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getEmbeddedInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentsAST(Lorg/antlr/stringtemplate/language/StringTemplateAST;)V

    invoke-virtual {p2, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_6
    :try_start_3
    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1

    :cond_7
    :goto_0
    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :cond_8
    :try_start_5
    new-instance p1, Lantlr/MismatchedTokenException;

    invoke-direct {p1}, Lantlr/MismatchedTokenException;-><init>()V

    throw p1
    :try_end_5
    .catch Lantlr/RecognitionException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p2

    move-object v0, p1

    move-object p1, p2

    :goto_1
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_2

    :cond_9
    move-object p1, v0

    :goto_2
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-void
.end method

.method public final templateApplication(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    if-nez p1, :cond_1

    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-eq v3, v5, :cond_6

    const/4 v5, 0x5

    if-ne v3, v5, :cond_5

    move-object v3, p1

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v3
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    :goto_0
    if-nez v3, :cond_2

    :try_start_1
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_2
    sget-object v5, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-interface {v3}, Lantlr/collections/AST;->getType()I

    move-result v7

    invoke-virtual {v5, v7}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v5

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-lt v4, v6, :cond_4

    move-object v4, v3

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v4, 0x16

    invoke-virtual {p0, v3, v4}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v3}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v5, 0x21

    invoke-virtual {p0, v3, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v3}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v3

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v4

    invoke-virtual {v0, v5, v1, v4}, Lorg/antlr/stringtemplate/language/ASTExpr;->applyTemplateToListOfAttributes(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/List;Lorg/antlr/stringtemplate/StringTemplate;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :cond_4
    :try_start_3
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v3}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v0

    move-object p1, v3

    goto :goto_2

    :cond_5
    :try_start_4
    new-instance v0, Lantlr/NoViableAltException;

    invoke-direct {v0, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v0

    :cond_6
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, p1, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_2

    :try_start_5
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    :goto_1
    if-nez v1, :cond_7

    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_7
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v5

    const/16 v7, 0xa

    if-ne v5, v7, :cond_8

    invoke-virtual {p0, v1, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->template(Lantlr/collections/AST;Ljava/util/Vector;)V

    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_8
    if-lt v4, v6, :cond_9

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5, v3, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->applyListOfAlternatingTemplates(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2
    :try_end_5
    .catch Lantlr/RecognitionException; {:try_start_5 .. :try_end_5} :catch_1

    :try_start_6
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_6
    .catch Lantlr/RecognitionException; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_3

    :cond_9
    :try_start_7
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1
    :try_end_7
    .catch Lantlr/RecognitionException; {:try_start_7 .. :try_end_7} :catch_1

    :catch_1
    move-exception v0

    move-object p1, v1

    goto :goto_2

    :catch_2
    move-exception v0

    :goto_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_a

    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_a
    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v2
.end method

.method public final templateInclude(Lantlr/collections/AST;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lantlr/RecognitionException;
        }
    .end annotation

    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/4 v1, 0x7

    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v1, :cond_1

    :try_start_1
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    :cond_1
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_4

    const/16 v3, 0x14

    if-ne v2, v3, :cond_3

    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v1, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    new-instance p1, Lantlr/MismatchedTokenException;

    invoke-direct {p1}, Lantlr/MismatchedTokenException;-><init>()V

    throw p1

    :cond_3
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    :cond_4
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    invoke-virtual {p0, v1, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    invoke-interface {v1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    move-object v4, v2

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v2, :cond_6

    invoke-interface {v2}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :cond_5
    move-object v1, v0

    :goto_0
    move-object v3, v4

    :goto_1
    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    if-eqz v1, :cond_8

    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2, v4, v1, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->getTemplateInclude(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Lorg/antlr/stringtemplate/language/StringTemplateAST;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :cond_6
    :try_start_5
    new-instance p1, Lantlr/MismatchedTokenException;

    invoke-direct {p1}, Lantlr/MismatchedTokenException;-><init>()V

    throw p1
    :try_end_5
    .catch Lantlr/RecognitionException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    move-object v1, v2

    goto :goto_2

    :catch_1
    move-exception p1

    goto :goto_2

    :catch_2
    move-exception v1

    move-object v5, v1

    move-object v1, p1

    move-object p1, v5

    :goto_2
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz v1, :cond_7

    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_3

    :cond_7
    move-object p1, v1

    :cond_8
    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v0
.end method
