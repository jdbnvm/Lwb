.class public abstract Lorg/antlr/stringtemplate/language/Expr;
.super Ljava/lang/Object;
.source "Expr.java"


# instance fields
.field protected enclosingTemplate:Lorg/antlr/stringtemplate/StringTemplate;

.field protected indentation:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lorg/antlr/stringtemplate/language/Expr;->indentation:Ljava/lang/String;

    .line 60
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/Expr;->enclosingTemplate:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method


# virtual methods
.method public getEnclosingTemplate()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    .line 68
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/Expr;->enclosingTemplate:Lorg/antlr/stringtemplate/StringTemplate;

    return-object p0
.end method

.method public getIndentation()Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/Expr;->indentation:Ljava/lang/String;

    return-object p0
.end method

.method public setIndentation(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/Expr;->indentation:Ljava/lang/String;

    return-void
.end method

.method public abstract write(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
