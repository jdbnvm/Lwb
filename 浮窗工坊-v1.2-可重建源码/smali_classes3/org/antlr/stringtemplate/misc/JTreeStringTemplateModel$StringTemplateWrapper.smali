.class Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;
.super Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;
.source "JTreeStringTemplateModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "StringTemplateWrapper"
.end annotation


# instance fields
.field st:Lorg/antlr/stringtemplate/StringTemplate;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput-object v0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->st:Lorg/antlr/stringtemplate/StringTemplate;

    .line 73
    check-cast p1, Lorg/antlr/stringtemplate/StringTemplate;

    iput-object p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->st:Lorg/antlr/stringtemplate/StringTemplate;

    return-void
.end method


# virtual methods
.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    .line 82
    check-cast p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;

    invoke-virtual {p1}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    if-nez p2, :cond_0

    .line 86
    new-instance p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getAttributes()Ljava/util/Map;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;-><init>(Ljava/lang/Object;)V

    return-object p1

    .line 88
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getChunks()Ljava/util/List;

    move-result-object p0

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/antlr/stringtemplate/language/Expr;

    .line 91
    instance-of p1, p0, Lorg/antlr/stringtemplate/language/StringRef;

    if-eqz p1, :cond_1

    return-object p0

    .line 94
    :cond_1
    new-instance p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;

    invoke-direct {p1, p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ExprWrapper;-><init>(Ljava/lang/Object;)V

    return-object p1
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 0

    .line 97
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->st:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getChunks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 100
    instance-of p1, p2, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    if-eqz p1, :cond_0

    .line 101
    check-cast p2, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getWrappedObject()Ljava/lang/Object;

    move-result-object p2

    .line 103
    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->st:Lorg/antlr/stringtemplate/StringTemplate;

    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getChunks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;
    .locals 0

    .line 79
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->st:Lorg/antlr/stringtemplate/StringTemplate;

    return-object p0
.end method

.method public getWrappedObject()Ljava/lang/Object;
    .locals 0

    .line 76
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->getStringTemplate()Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object p0

    return-object p0
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 111
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$StringTemplateWrapper;->st:Lorg/antlr/stringtemplate/StringTemplate;

    if-nez p0, :cond_0

    .line 112
    const-string p0, "<invalid template>"

    return-object p0

    .line 114
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplate;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
