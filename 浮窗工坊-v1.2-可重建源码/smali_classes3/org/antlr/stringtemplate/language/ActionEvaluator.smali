.class public Lorg/antlr/stringtemplate/language/ActionEvaluator;
.super Lantlr/TreeParser;
.source "ActionEvaluator.java"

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

    .line 1018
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

    .line 1069
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-static {}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->mk_tokenSet_0()[J

    move-result-object v1

    invoke-direct {v0, v1}, Lantlr/collections/impl/BitSet;-><init>([J)V

    sput-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 71
    invoke-direct {p0}, Lantlr/TreeParser;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    .line 58
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->out:Lorg/antlr/stringtemplate/StringTemplateWriter;

    .line 59
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    .line 72
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_tokenNames:[Ljava/lang/String;

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->tokenNames:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplateWriter;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lantlr/TreeParser;-><init>()V

    .line 63
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    .line 64
    iput-object p2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    .line 65
    iput-object p3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->out:Lorg/antlr/stringtemplate/StringTemplateWriter;

    return-void
.end method

.method private static final mk_tokenSet_0()[J
    .locals 1

    const/4 v0, 0x2

    .line 1066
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

    .line 78
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 84
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 85
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 86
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

    .line 89
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 90
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 92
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

    .line 853
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    if-nez p3, :cond_1

    .line 857
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    :cond_1
    if-nez p1, :cond_2

    .line 862
    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 863
    :cond_2
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_4

    const/16 v1, 0xc

    if-ne v0, v1, :cond_3

    .line 890
    invoke-virtual {p0, p1, p2, p3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleTemplateArg(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)V

    .line 891
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_2

    .line 896
    :cond_3
    new-instance p2, Lantlr/NoViableAltException;

    invoke-direct {p2, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p2

    .line 867
    :cond_4
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 868
    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 869
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    :goto_0
    if-nez v0, :cond_5

    .line 873
    :try_start_1
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 874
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

    .line 885
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    .line 875
    :cond_6
    :try_start_3
    invoke-virtual {p0, v0, p2, p3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->argumentAssignment(Lantlr/collections/AST;Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/Map;)V

    .line 876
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

    .line 901
    :goto_1
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_7

    .line 902
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 904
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

    .line 912
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    if-nez p1, :cond_1

    .line 919
    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 920
    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_3

    const/16 p3, 0x26

    if-ne v0, p3, :cond_2

    .line 943
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 944
    invoke-virtual {p0, p1, p3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 945
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    const/4 p3, 0x1

    .line 946
    invoke-virtual {p2, p3}, Lorg/antlr/stringtemplate/StringTemplate;->setPassThroughAttributes(Z)V

    goto :goto_1

    .line 951
    :cond_2
    new-instance p2, Lantlr/NoViableAltException;

    invoke-direct {p2, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p2

    .line 924
    :cond_3
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 925
    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 926
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 927
    :try_start_1
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x14

    .line 928
    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 929
    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    .line 930
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 931
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 933
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    if-eqz v2, :cond_4

    .line 936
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

    .line 956
    :goto_0
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_4

    .line 957
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 959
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

    .line 296
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 309
    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 310
    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v1

    const/16 v2, 0x14

    if-eq v1, v2, :cond_7

    const/16 v3, 0x19

    if-eq v1, v3, :cond_2

    packed-switch v1, :pswitch_data_0

    .line 400
    new-instance v1, Lantlr/NoViableAltException;

    invoke-direct {v1, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v1

    .line 366
    :pswitch_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x23

    .line 367
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 368
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 369
    new-instance v2, Ljava/lang/Integer;

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/Integer;-><init>(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 374
    :pswitch_1
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x22

    .line 375
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 376
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 378
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_2

    .line 384
    :pswitch_2
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x21

    .line 385
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 386
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 388
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v0

    .line 389
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 390
    new-instance v2, Lorg/antlr/stringtemplate/StringTemplate;

    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lorg/antlr/stringtemplate/StringTemplate;-><init>(Lorg/antlr/stringtemplate/StringTemplateGroup;Ljava/lang/String;)V

    .line 391
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 392
    const-string v1, "<anonymous template argument>"

    invoke-virtual {v2, v1}, Lorg/antlr/stringtemplate/StringTemplate;->setName(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 314
    :cond_2
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 315
    invoke-virtual {p0, p1, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 316
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    .line 317
    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    .line 318
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    if-nez v1, :cond_3

    .line 320
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 321
    :cond_3
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v4

    const/16 v5, 0x9

    if-eq v4, v5, :cond_5

    if-ne v4, v2, :cond_4

    .line 324
    move-object v4, v1

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 325
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 326
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 327
    invoke-virtual {v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 345
    :cond_4
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    .line 333
    :cond_5
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 334
    invoke-virtual {p0, v1, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 335
    invoke-interface {v1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1

    .line 336
    :try_start_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v4

    .line 337
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_0

    .line 339
    :try_start_3
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1

    if-eqz v4, :cond_6

    move-object v1, v4

    goto :goto_0

    :cond_6
    move-object v1, v0

    .line 350
    :goto_0
    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 351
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

    .line 356
    :cond_7
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 357
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 358
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 360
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

    .line 405
    :goto_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_8

    .line 406
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    :cond_8
    move-object v2, v0

    .line 408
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

    .line 99
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 106
    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 107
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

    .line 181
    new-instance v1, Lantlr/NoViableAltException;

    invoke-direct {v1, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v1

    .line 111
    :cond_2
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 112
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 113
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 114
    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 115
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 116
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    .line 117
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 118
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v4, v2, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 120
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_1

    .line 136
    :cond_3
    :pswitch_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->attribute(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 137
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    .line 154
    :cond_4
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->list(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 155
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    .line 148
    :cond_5
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->function(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 149
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    .line 161
    :cond_6
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 162
    invoke-virtual {p0, p1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 163
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    .line 164
    :try_start_3
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 165
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_0

    .line 167
    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 169
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 170
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getStringTemplateWriter(Ljava/io/Writer;)Lorg/antlr/stringtemplate/StringTemplateWriter;

    move-result-object v3

    .line 172
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5, v2, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->writeAttribute(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result v2

    if-lez v2, :cond_9

    .line 174
    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v6, v1

    move-object v1, p1

    move-object p1, v6

    goto :goto_0

    .line 142
    :cond_7
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->templateInclude(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 143
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    goto :goto_1

    .line 126
    :cond_8
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->templateApplication(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 127
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 186
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_9

    .line 187
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 189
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

    .line 485
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    .line 492
    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xb

    .line 493
    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 494
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v1, :cond_1

    .line 496
    :try_start_1
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 497
    :cond_1
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 560
    new-instance p1, Lantlr/NoViableAltException;

    goto/16 :goto_1

    .line 550
    :pswitch_0
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1f

    .line 551
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 552
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 553
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 554
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 555
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->trunc(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto/16 :goto_0

    .line 540
    :pswitch_1
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1e

    .line 541
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 542
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 543
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 544
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 545
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->strip(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 530
    :pswitch_2
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1d

    .line 531
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 532
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 533
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 534
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 535
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->length(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 520
    :pswitch_3
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1c

    .line 521
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 522
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 523
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 524
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 525
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->last(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 510
    :pswitch_4
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1b

    .line 511
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 512
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 513
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 514
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 515
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->rest(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 500
    :pswitch_5
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v2, 0x1a

    .line 501
    invoke-virtual {p0, v1, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 502
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 503
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->singleFunctionArg(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 504
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 505
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v3, v2}, Lorg/antlr/stringtemplate/language/ASTExpr;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 565
    :goto_0
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    .line 560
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

    .line 568
    :goto_2
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz v1, :cond_2

    .line 569
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_3

    :cond_2
    move-object p1, v1

    .line 571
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

    .line 829
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 832
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 833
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

    .line 836
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_1

    .line 837
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 839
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

    .line 773
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    if-nez p1, :cond_1

    .line 779
    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 780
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

    .line 814
    new-instance v0, Lantlr/NoViableAltException;

    invoke-direct {v0, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v0

    .line 802
    :pswitch_0
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v0, 0x17

    .line 803
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 804
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 805
    :try_start_1
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ifAtom(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v1

    .line 806
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 808
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 809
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

    .line 794
    :cond_2
    :pswitch_1
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ifAtom(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 795
    iget-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 796
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->testAttributeTrue(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 819
    :goto_0
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 820
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 822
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

    .line 579
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 582
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 587
    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xd

    .line 588
    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 589
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v3, 0x0

    :goto_0
    if-nez v2, :cond_1

    .line 594
    :try_start_1
    sget-object v2, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 595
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

    .line 638
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 639
    new-instance v1, Lorg/antlr/stringtemplate/language/Cat;

    invoke-direct {v1, v0}, Lorg/antlr/stringtemplate/language/Cat;-><init>(Ljava/util/List;)V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    .line 631
    :cond_2
    :try_start_3
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v2}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    .line 620
    :cond_3
    move-object v4, v2

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 621
    invoke-virtual {p0, v2, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 622
    invoke-interface {v2}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v2

    .line 624
    new-instance v4, Lorg/antlr/stringtemplate/language/ActionEvaluator$1;

    invoke-direct {v4, p0}, Lorg/antlr/stringtemplate/language/ActionEvaluator$1;-><init>(Lorg/antlr/stringtemplate/language/ActionEvaluator;)V

    .line 625
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 609
    :cond_4
    :pswitch_0
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v4

    .line 610
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    if-eqz v4, :cond_5

    .line 613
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

    .line 642
    :goto_2
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    const/4 v1, 0x0

    if-eqz v2, :cond_6

    .line 643
    invoke-interface {v2}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_3

    :cond_6
    move-object p1, v2

    .line 645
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

    .line 69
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

    .line 750
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    .line 754
    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xc

    .line 755
    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 756
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 757
    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v0

    .line 758
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 760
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

    .line 763
    :goto_0
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_1

    .line 764
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 766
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

    .line 966
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v1, :cond_0

    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 973
    :cond_0
    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v1, 0xc

    .line 974
    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 975
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_1

    .line 976
    :try_start_1
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 977
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 979
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    if-eqz v2, :cond_3

    .line 985
    invoke-virtual {p2}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 987
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 988
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v5

    if-ne v5, v3, :cond_1

    .line 989
    invoke-interface {v1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    aget-object v1, v1, v3

    check-cast v1, Ljava/lang/String;

    move-object v4, v1

    .line 1005
    :cond_1
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v3, :cond_2

    .line 1000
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

    .line 1005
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

    .line 1011
    :goto_0
    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_3

    .line 1012
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 1014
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

    .line 653
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 665
    :cond_0
    :try_start_0
    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v0, 0xa

    .line 666
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 667
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v0
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v0, :cond_1

    .line 669
    :try_start_1
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 670
    :cond_1
    invoke-interface {v0}, Lantlr/collections/AST;->getType()I

    move-result v1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_5

    const/16 v2, 0x14

    if-eq v1, v2, :cond_3

    const/16 v2, 0x21

    if-ne v1, v2, :cond_2

    .line 692
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 693
    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 694
    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    .line 696
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    .line 699
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    .line 700
    invoke-virtual {p2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 733
    :cond_2
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v0}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    .line 673
    :cond_3
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 674
    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 675
    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    .line 676
    move-object v2, v0

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v0, :cond_4

    .line 678
    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v0

    .line 680
    invoke-virtual {v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    .line 681
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    .line 682
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v3, v4, v1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getEmbeddedInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 684
    invoke-virtual {v1, v2}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentsAST(Lorg/antlr/stringtemplate/language/StringTemplateAST;)V

    .line 685
    invoke-virtual {p2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 677
    :cond_4
    new-instance p1, Lantlr/MismatchedTokenException;

    invoke-direct {p1}, Lantlr/MismatchedTokenException;-><init>()V

    throw p1

    .line 707
    :cond_5
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 708
    invoke-virtual {p0, v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 709
    invoke-interface {v0}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1

    .line 710
    :try_start_2
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v2

    .line 711
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 712
    move-object v3, v1

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v1, :cond_8

    .line 714
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    if-eqz v2, :cond_6

    .line 718
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 719
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v4

    .line 720
    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5, v2}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getEmbeddedInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 722
    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;->setArgumentsAST(Lorg/antlr/stringtemplate/language/StringTemplateAST;)V

    .line 723
    invoke-virtual {p2, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_0

    .line 728
    :cond_6
    :try_start_3
    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1

    .line 738
    :cond_7
    :goto_0
    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    .line 713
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

    .line 741
    :goto_1
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz v0, :cond_9

    .line 742
    invoke-interface {v0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_2

    :cond_9
    move-object p1, v0

    .line 744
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

    .line 199
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 203
    :cond_0
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 204
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 208
    :try_start_0
    sget-object p1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 209
    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-eq v3, v5, :cond_6

    const/4 v5, 0x5

    if-ne v3, v5, :cond_5

    .line 242
    move-object v3, p1

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 243
    invoke-virtual {p0, p1, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 244
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v3
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    :goto_0
    if-nez v3, :cond_2

    .line 249
    :try_start_1
    sget-object v3, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 250
    :cond_2
    sget-object v5, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_tokenSet_0:Lantlr/collections/impl/BitSet;

    invoke-interface {v3}, Lantlr/collections/AST;->getType()I

    move-result v7

    invoke-virtual {v5, v7}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 251
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v5

    .line 252
    iget-object v3, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 253
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-lt v4, v6, :cond_4

    .line 262
    move-object v4, v3

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v4, 0x16

    .line 263
    invoke-virtual {p0, v3, v4}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 264
    invoke-interface {v3}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v3

    .line 265
    move-object v4, v3

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/16 v5, 0x21

    .line 266
    invoke-virtual {p0, v3, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 267
    invoke-interface {v3}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v3

    .line 269
    invoke-virtual {v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v5

    .line 270
    invoke-virtual {v0, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 271
    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v4

    invoke-virtual {v0, v5, v1, v4}, Lorg/antlr/stringtemplate/language/ASTExpr;->applyTemplateToListOfAttributes(Lorg/antlr/stringtemplate/StringTemplate;Ljava/util/List;Lorg/antlr/stringtemplate/StringTemplate;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 276
    :try_start_2
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    .line 256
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

    .line 281
    :cond_5
    :try_start_4
    new-instance v0, Lantlr/NoViableAltException;

    invoke-direct {v0, p1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw v0

    .line 213
    :cond_6
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 214
    invoke-virtual {p0, p1, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 215
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_2

    .line 216
    :try_start_5
    invoke-virtual {p0, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    .line 217
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    :goto_1
    if-nez v1, :cond_7

    .line 222
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 223
    :cond_7
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v5

    const/16 v7, 0xa

    if-ne v5, v7, :cond_8

    .line 224
    invoke-virtual {p0, v1, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->template(Lantlr/collections/AST;Ljava/util/Vector;)V

    .line 225
    iget-object v1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_8
    if-lt v4, v6, :cond_9

    .line 234
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v5, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v4, v5, v3, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->applyListOfAlternatingTemplates(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2
    :try_end_5
    .catch Lantlr/RecognitionException; {:try_start_5 .. :try_end_5} :catch_1

    .line 236
    :try_start_6
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1
    :try_end_6
    .catch Lantlr/RecognitionException; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_3

    .line 228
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

    .line 286
    :goto_2
    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz p1, :cond_a

    .line 287
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    .line 289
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

    .line 415
    sget-object v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    if-eq p1, v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    :cond_0
    const/4 v0, 0x0

    .line 427
    :try_start_0
    move-object v1, p1

    check-cast v1, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const/4 v1, 0x7

    .line 428
    invoke-virtual {p0, p1, v1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 429
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v1, :cond_1

    .line 431
    :try_start_1
    sget-object v1, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ASTNULL:Lantlr/ASTNULLType;

    .line 432
    :cond_1
    invoke-interface {v1}, Lantlr/collections/AST;->getType()I

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_4

    const/16 v3, 0x14

    if-ne v2, v3, :cond_3

    .line 435
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 436
    invoke-virtual {p0, v1, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 437
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 438
    move-object v3, v1

    check-cast v3, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v1, :cond_2

    .line 440
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    .line 441
    invoke-virtual {v2}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 439
    :cond_2
    new-instance p1, Lantlr/MismatchedTokenException;

    invoke-direct {p1}, Lantlr/MismatchedTokenException;-><init>()V

    throw p1

    .line 462
    :cond_3
    new-instance p1, Lantlr/NoViableAltException;

    invoke-direct {p1, v1}, Lantlr/NoViableAltException;-><init>(Lantlr/collections/AST;)V

    throw p1

    .line 447
    :cond_4
    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    .line 448
    invoke-virtual {p0, v1, v3}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->match(Lantlr/collections/AST;I)V

    .line 449
    invoke-interface {v1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_1

    .line 450
    :try_start_2
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->expr(Lantlr/collections/AST;)Ljava/lang/Object;

    move-result-object v3

    .line 451
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    .line 452
    move-object v4, v2

    check-cast v4, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    if-eqz v2, :cond_6

    .line 454
    invoke-interface {v2}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_0

    .line 456
    :try_start_3
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object v1

    if-eqz v3, :cond_5

    .line 457
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catch Lantlr/RecognitionException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :cond_5
    move-object v1, v0

    :goto_0
    move-object v3, v4

    .line 467
    :goto_1
    :try_start_4
    invoke-interface {p1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    if-eqz v1, :cond_8

    .line 470
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->chunk:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->self:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {v2, v4, v1, v3}, Lorg/antlr/stringtemplate/language/ASTExpr;->getTemplateInclude(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;Lorg/antlr/stringtemplate/language/StringTemplateAST;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v0
    :try_end_4
    .catch Lantlr/RecognitionException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    .line 453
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

    .line 475
    :goto_2
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->reportError(Lantlr/RecognitionException;)V

    if-eqz v1, :cond_7

    .line 476
    invoke-interface {v1}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p1

    goto :goto_3

    :cond_7
    move-object p1, v1

    .line 478
    :cond_8
    :goto_3
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ActionEvaluator;->_retTree:Lantlr/collections/AST;

    return-object v0
.end method
