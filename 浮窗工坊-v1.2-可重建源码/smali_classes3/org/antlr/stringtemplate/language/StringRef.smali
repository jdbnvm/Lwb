.class public Lorg/antlr/stringtemplate/language/StringRef;
.super Lorg/antlr/stringtemplate/language/Expr;
.source "StringRef.java"


# instance fields
.field str:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplate;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lorg/antlr/stringtemplate/language/Expr;-><init>(Lorg/antlr/stringtemplate/StringTemplate;)V

    .line 41
    iput-object p2, p0, Lorg/antlr/stringtemplate/language/StringRef;->str:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 58
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/StringRef;->str:Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    .line 61
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public write(Lorg/antlr/stringtemplate/StringTemplate;Lorg/antlr/stringtemplate/StringTemplateWriter;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/StringRef;->str:Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 51
    invoke-interface {p2, p0}, Lorg/antlr/stringtemplate/StringTemplateWriter;->write(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
