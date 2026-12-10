.class public Lorg/antlr/stringtemplate/language/ChunkToken;
.super Lantlr/CommonToken;
.source "ChunkToken.java"


# instance fields
.field protected indentation:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lantlr/CommonToken;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lantlr/CommonToken;-><init>(ILjava/lang/String;)V

    .line 46
    invoke-virtual {p0, p3}, Lorg/antlr/stringtemplate/language/ChunkToken;->setIndentation(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getIndentation()Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ChunkToken;->indentation:Ljava/lang/String;

    return-object p0
.end method

.method public setIndentation(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lorg/antlr/stringtemplate/language/ChunkToken;->indentation:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-super {p0}, Lantlr/CommonToken;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "<indent=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/stringtemplate/language/ChunkToken;->indentation:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, "\'>"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
