.class Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;
.super Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;
.source "JTreeStringTemplateModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ExprWrapper"
.end annotation


# instance fields
.field expr:Lorg/antlr/stringtemplate/language/Expr;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 120
    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;-><init>()V

    const/4 v0, 0x0

    .line 119
    iput-object v0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    .line 121
    check-cast p1, Lorg/antlr/stringtemplate/language/Expr;

    iput-object p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    return-void
.end method


# virtual methods
.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 2

    .line 130
    check-cast p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->getExpr()Lorg/antlr/stringtemplate/language/Expr;

    move-result-object p0

    .line 131
    instance-of p1, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    if-eqz p1, :cond_0

    .line 133
    new-instance p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;

    check-cast p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ConditionalExpr;->getSubtemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;-><init>(Ljava/lang/Object;)V

    return-object p1

    .line 137
    :cond_0
    instance-of p1, p0, Lorg/antlr/stringtemplate/language/ASTExpr;

    if-eqz p1, :cond_2

    .line 138
    move-object p1, p0

    check-cast p1, Lorg/antlr/stringtemplate/language/ASTExpr;

    .line 139
    invoke-virtual {p1}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object p1

    .line 140
    invoke-interface {p1}, Lantlr/collections/AST;->getType()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_2

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 147
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object p1

    invoke-interface {p1}, Lantlr/collections/AST;->getText()Ljava/lang/String;

    move-result-object p1

    .line 148
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/Expr;->getEnclosingTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    .line 149
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getGroup()Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p2

    .line 150
    invoke-virtual {p2, p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getEmbeddedInstanceOf(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    .line 153
    new-instance p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;

    invoke-direct {p1, p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;-><init>(Ljava/lang/Object;)V

    return-object p1

    .line 145
    :cond_1
    invoke-interface {p1}, Lantlr/collections/AST;->getFirstChild()Lantlr/collections/AST;

    move-result-object p0

    invoke-interface {p0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p0

    invoke-interface {p0}, Lantlr/collections/AST;->toStringList()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 157
    :cond_2
    const-string p0, "<invalid>"

    return-object p0
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 0

    .line 160
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    instance-of p1, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 163
    :cond_0
    check-cast p0, Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object p0

    .line 164
    invoke-interface {p0}, Lantlr/collections/AST;->getType()I

    move-result p0

    const/4 p1, 0x7

    if-ne p0, p1, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getExpr()Lorg/antlr/stringtemplate/language/Expr;
    .locals 0

    .line 124
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    return-object p0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 171
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    instance-of p0, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getWrappedObject()Ljava/lang/Object;
    .locals 0

    .line 127
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    return-object p0
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 1

    .line 177
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    instance-of p1, p0, Lorg/antlr/stringtemplate/language/ConditionalExpr;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    .line 180
    :cond_0
    instance-of p1, p0, Lorg/antlr/stringtemplate/language/ASTExpr;

    if-eqz p1, :cond_1

    .line 181
    check-cast p0, Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object p0

    .line 182
    invoke-interface {p0}, Lantlr/collections/AST;->getType()I

    move-result p0

    const/4 p1, 0x7

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 190
    iget-object v0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    instance-of v1, v0, Lorg/antlr/stringtemplate/language/ASTExpr;

    if-eqz v1, :cond_1

    .line 191
    check-cast v0, Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {v0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object v0

    .line 192
    invoke-interface {v0}, Lantlr/collections/AST;->getType()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    .line 193
    const-string p0, "$include$"

    return-object p0

    .line 195
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "$"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;->expr:Lorg/antlr/stringtemplate/language/Expr;

    check-cast p0, Lorg/antlr/stringtemplate/language/ASTExpr;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/language/ASTExpr;->getAST()Lantlr/collections/AST;

    move-result-object p0

    invoke-interface {p0}, Lantlr/collections/AST;->toStringList()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 197
    :cond_1
    instance-of p0, v0, Lorg/antlr/stringtemplate/language/StringRef;

    if-eqz p0, :cond_2

    .line 198
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 200
    :cond_2
    const-string p0, "<invalid node type>"

    return-object p0
.end method
