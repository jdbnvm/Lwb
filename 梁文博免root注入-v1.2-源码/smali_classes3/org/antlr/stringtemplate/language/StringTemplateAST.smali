.class public Lorg/antlr/stringtemplate/language/StringTemplateAST;
.super Lantlr/CommonAST;


# instance fields
.field protected st:Lorg/antlr/stringtemplate/StringTemplate;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lantlr/CommonAST;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/StringTemplateAST;->st:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lantlr/CommonAST;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/stringtemplate/language/StringTemplateAST;->st:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setType(I)V

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/language/StringTemplateAST;->setText(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/StringTemplateAST;->st:Lorg/antlr/stringtemplate/StringTemplate;

    return-object p0
.end method

.method public setStringTemplate(Lorg/antlr/stringtemplate/StringTemplate;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/stringtemplate/language/StringTemplateAST;->st:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method
