.class public Lorg/antlr/stringtemplate/language/ConditionalExpr;
.super Lorg/antlr/stringtemplate/language/ASTExpr;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/stringtemplate/language/ConditionalExpr$ElseIfClauseData;
    }
.end annotation


# instance fields
.field elseIfSubtemplates:Ljava/util/List;

.field elseSubtemplate:Lorg/antlr/stringtemplate/StringTemplate;

.field subtemplate:Lorg/antlr/stringtemplate/StringTemplate;


# direct methods
.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;Lantlr/collections/AST;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/antlr/stringtemplate/language/ASTExpr;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Lantlr/collections/AST;Ljava/util/Map;)V

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->subtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseIfSubtemplates:Ljava/util/List;

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseSubtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method


# virtual methods
.method public addElseIfSubtemplate(Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 1

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseIfSubtemplates:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseIfSubtemplates:Ljava/util/List;

    :cond_0
    new-instance v0, Lorg/antlr/stringtemplate/language/ConditionalExpr$1;

    invoke-direct {v0, p0, p1, p2}, Lorg/antlr/stringtemplate/language/ConditionalExpr$1;-><init>(Lorg/antlr/stringtemplate/language/ConditionalExpr;Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplate;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseIfSubtemplates:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getElseSubtemplate()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseSubtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    return-object p0
.end method

.method public getSubtemplate()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->subtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    return-object p0
.end method

.method public setElseSubtemplate(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseSubtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method public setSubtemplate(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->subtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method public write(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->exprTree:Lantlr/collections/AST;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    if-eqz p1, :cond_5

    if-eqz p2, :cond_5

    new-instance v0, Lorg/antlr/stringtemplate/language/ActionEvaluator;

    invoke-direct {v0, p1, p0, p2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;-><init>(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/language/ASTExpr;Lorg/antlr/stringtemplate/StringTemplateWriter;)V

    :try_start_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->exprTree:Lantlr/collections/AST;

    invoke-interface {v2}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ifCondition(Lantlr/collections/AST;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-object v0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->subtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0, p1, p2, v0}, Lorg/antlr/stringtemplate/language/ConditionalExpr;->writeSubTemplate(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;Lorg/antlr/stringtemplate/StringTemplate;)I

    move-result v0

    :goto_0
    move v1, v3

    goto :goto_2

    :cond_0
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseIfSubtemplates:Ljava/util/List;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    move v2, v1

    :goto_1
    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseIfSubtemplates:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_2

    iget-object v4, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseIfSubtemplates:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/antlr/stringtemplate/language/ConditionalExpr$ElseIfClauseData;

    iget-object v5, v4, Lorg/antlr/stringtemplate/language/ConditionalExpr$ElseIfClauseData;->expr:Lorg/antlr/stringtemplate/language/ASTExpr;

    iget-object v5, v5, Lorg/antlr/stringtemplate/language/ASTExpr;->exprTree:Lantlr/collections/AST;

    invoke-virtual {v0, v5}, Lorg/antlr/stringtemplate/language/ActionEvaluator;->ifCondition(Lantlr/collections/AST;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v0, v4, Lorg/antlr/stringtemplate/language/ConditionalExpr$ElseIfClauseData;->st:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0, p1, p2, v0}, Lorg/antlr/stringtemplate/language/ConditionalExpr;->writeSubTemplate(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;Lorg/antlr/stringtemplate/StringTemplate;)I
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_2

    move v0, v1

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_2
    if-nez v1, :cond_3

    :try_start_1
    iget-object v2, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseSubtemplate:Lorg/antlr/stringtemplate/StringTemplate;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/antlr/stringtemplate/StringTemplate;->setNativeGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {v2, p2}, Lorg/antlr/stringtemplate/StringTemplate;->write(Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result p2
    :try_end_1
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception p2

    move v1, v0

    goto :goto_4

    :cond_3
    move p2, v0

    :goto_3
    if-nez v1, :cond_4

    :try_start_2
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->elseSubtemplate:Lorg/antlr/stringtemplate/StringTemplate;
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_1

    if-nez p0, :cond_4

    const/4 p0, -0x1

    return p0

    :catch_1
    move-exception v0

    move v1, p2

    move-object p2, v0

    goto :goto_4

    :cond_4
    return p2

    :catch_2
    move-exception p2

    :goto_4
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v2, "can\'t evaluate tree: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;->exprTree:Lantlr/collections/AST;

    invoke-interface {p0}, Lantlr/collections/AST;->toStringList()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return v1
.end method

.method protected writeSubTemplate(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;Lorg/antlr/stringtemplate/StringTemplate;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p3}, Lorg/antlr/stringtemplate/StringTemplate;->getInstanceOf()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setEnclosingInstance(Lorg/antlr/stringtemplate/StringTemplate;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p3

    invoke-virtual {p0, p3}, Lorg/antlr/stringtemplate/StringTemplate;->setGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/StringTemplate;->getNativeGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplate;->setNativeGroup(Lorg/antlr/stringtemplate/StringTemplateGroup;)V

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/StringTemplate;->write(Lorg/antlr/stringtemplate/StringTemplateWriter;)I

    move-result p0

    return p0
.end method
