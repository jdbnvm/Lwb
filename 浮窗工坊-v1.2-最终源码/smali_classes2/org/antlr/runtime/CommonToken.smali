.class public Lorg/antlr/runtime/CommonToken;
.super Ljava/lang/Object;
.source "CommonToken.java"

# interfaces
.implements Lorg/antlr/runtime/Token;
.implements Ljava/io/Serializable;


# instance fields
.field protected channel:I

.field protected charPositionInLine:I

.field protected index:I

.field protected transient input:Lorg/antlr/runtime/CharStream;

.field protected line:I

.field protected start:I

.field protected stop:I

.field protected text:Ljava/lang/String;

.field protected type:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    const/4 v1, 0x0

    .line 36
    iput v1, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    .line 46
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->index:I

    .line 55
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->type:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    .line 46
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->index:I

    .line 67
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->type:I

    const/4 p1, 0x0

    .line 68
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    .line 69
    iput-object p2, p0, Lorg/antlr/runtime/CommonToken;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/CharStream;IIII)V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    .line 46
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->index:I

    .line 59
    iput-object p1, p0, Lorg/antlr/runtime/CommonToken;->input:Lorg/antlr/runtime/CharStream;

    .line 60
    iput p2, p0, Lorg/antlr/runtime/CommonToken;->type:I

    .line 61
    iput p3, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    .line 62
    iput p4, p0, Lorg/antlr/runtime/CommonToken;->start:I

    .line 63
    iput p5, p0, Lorg/antlr/runtime/CommonToken;->stop:I

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/Token;)V
    .locals 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    const/4 v1, 0x0

    .line 36
    iput v1, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    .line 46
    iput v0, p0, Lorg/antlr/runtime/CommonToken;->index:I

    .line 73
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/CommonToken;->text:Ljava/lang/String;

    .line 74
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getType()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/CommonToken;->type:I

    .line 75
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/CommonToken;->line:I

    .line 76
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/CommonToken;->index:I

    .line 77
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    .line 78
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getChannel()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    .line 79
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getInputStream()Lorg/antlr/runtime/CharStream;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/CommonToken;->input:Lorg/antlr/runtime/CharStream;

    .line 80
    instance-of v0, p1, Lorg/antlr/runtime/CommonToken;

    if-eqz v0, :cond_0

    .line 81
    check-cast p1, Lorg/antlr/runtime/CommonToken;

    iget v0, p1, Lorg/antlr/runtime/CommonToken;->start:I

    iput v0, p0, Lorg/antlr/runtime/CommonToken;->start:I

    .line 82
    iget p1, p1, Lorg/antlr/runtime/CommonToken;->stop:I

    iput p1, p0, Lorg/antlr/runtime/CommonToken;->stop:I

    :cond_0
    return-void
.end method


# virtual methods
.method public getChannel()I
    .locals 0

    .line 140
    iget p0, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    return p0
.end method

.method public getCharPositionInLine()I
    .locals 0

    .line 130
    iget p0, p0, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    return p0
.end method

.method public getInputStream()Lorg/antlr/runtime/CharStream;
    .locals 0

    .line 181
    iget-object p0, p0, Lorg/antlr/runtime/CommonToken;->input:Lorg/antlr/runtime/CharStream;

    return-object p0
.end method

.method public getLine()I
    .locals 0

    .line 125
    iget p0, p0, Lorg/antlr/runtime/CommonToken;->line:I

    return p0
.end method

.method public getStartIndex()I
    .locals 0

    .line 154
    iget p0, p0, Lorg/antlr/runtime/CommonToken;->start:I

    return p0
.end method

.method public getStopIndex()I
    .locals 0

    .line 162
    iget p0, p0, Lorg/antlr/runtime/CommonToken;->stop:I

    return p0
.end method

.method public getText()Ljava/lang/String;
    .locals 3

    .line 98
    iget-object v0, p0, Lorg/antlr/runtime/CommonToken;->text:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 101
    :cond_0
    iget-object v0, p0, Lorg/antlr/runtime/CommonToken;->input:Lorg/antlr/runtime/CharStream;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 104
    :cond_1
    invoke-interface {v0}, Lorg/antlr/runtime/CharStream;->size()I

    move-result v0

    .line 105
    iget v1, p0, Lorg/antlr/runtime/CommonToken;->start:I

    if-ge v1, v0, :cond_2

    iget v2, p0, Lorg/antlr/runtime/CommonToken;->stop:I

    if-ge v2, v0, :cond_2

    .line 106
    iget-object p0, p0, Lorg/antlr/runtime/CommonToken;->input:Lorg/antlr/runtime/CharStream;

    invoke-interface {p0, v1, v2}, Lorg/antlr/runtime/CharStream;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 109
    :cond_2
    const-string p0, "<EOF>"

    return-object p0
.end method

.method public getTokenIndex()I
    .locals 0

    .line 171
    iget p0, p0, Lorg/antlr/runtime/CommonToken;->index:I

    return p0
.end method

.method public getType()I
    .locals 0

    .line 88
    iget p0, p0, Lorg/antlr/runtime/CommonToken;->type:I

    return p0
.end method

.method public setChannel(I)V
    .locals 0

    .line 145
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    return-void
.end method

.method public setCharPositionInLine(I)V
    .locals 0

    .line 135
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->charPositionInLine:I

    return-void
.end method

.method public setInputStream(Lorg/antlr/runtime/CharStream;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lorg/antlr/runtime/CommonToken;->input:Lorg/antlr/runtime/CharStream;

    return-void
.end method

.method public setLine(I)V
    .locals 0

    .line 93
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->line:I

    return-void
.end method

.method public setStartIndex(I)V
    .locals 0

    .line 158
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->start:I

    return-void
.end method

.method public setStopIndex(I)V
    .locals 0

    .line 166
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->stop:I

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lorg/antlr/runtime/CommonToken;->text:Ljava/lang/String;

    return-void
.end method

.method public setTokenIndex(I)V
    .locals 0

    .line 176
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->index:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 150
    iput p1, p0, Lorg/antlr/runtime/CommonToken;->type:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 192
    iget v0, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    if-lez v0, :cond_0

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ",channel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/antlr/runtime/CommonToken;->channel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 192
    :cond_0
    const-string v0, ""

    .line 195
    :goto_0
    invoke-virtual {p0}, Lorg/antlr/runtime/CommonToken;->getText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 197
    const-string v2, "\n"

    const-string v3, "\\\\n"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 198
    const-string v2, "\r"

    const-string v3, "\\\\r"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 199
    const-string v2, "\t"

    const-string v3, "\\\\t"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 202
    :cond_1
    const-string v1, "<no text>"

    .line 204
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[@"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/CommonToken;->getTokenIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lorg/antlr/runtime/CommonToken;->start:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ":"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p0, Lorg/antlr/runtime/CommonToken;->stop:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "=\'"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\',<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/antlr/runtime/CommonToken;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/antlr/runtime/CommonToken;->line:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/runtime/CommonToken;->getCharPositionInLine()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
