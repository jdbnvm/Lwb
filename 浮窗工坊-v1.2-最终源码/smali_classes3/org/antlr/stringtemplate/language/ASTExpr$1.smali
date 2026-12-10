.class final Lorg/antlr/stringtemplate/language/ASTExpr$1;
.super Ljava/util/HashMap;
.source "ASTExpr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/language/ASTExpr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 3

    .line 64
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 66
    new-instance v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const-string v1, "true"

    const/16 v2, 0x22

    invoke-direct {v0, v2, v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;-><init>(ILjava/lang/String;)V

    const-string v1, "anchor"

    invoke-virtual {p0, v1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    new-instance v0, Lorg/antlr/stringtemplate/language/StringTemplateAST;

    const-string v1, "\n"

    invoke-direct {v0, v2, v1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;-><init>(ILjava/lang/String;)V

    const-string v1, "wrap"

    invoke-virtual {p0, v1, v0}, Lorg/antlr/stringtemplate/language/ASTExpr$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
