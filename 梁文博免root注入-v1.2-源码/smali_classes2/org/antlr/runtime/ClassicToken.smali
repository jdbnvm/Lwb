.class public Lorg/antlr/runtime/ClassicToken;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/antlr/runtime/Token;


# instance fields
.field protected channel:I

.field protected charPositionInLine:I

.field protected index:I

.field protected line:I

.field protected text:Ljava/lang/String;

.field protected type:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->type:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->type:I

    iput-object p2, p0, Lorg/antlr/runtime/ClassicToken;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->type:I

    iput-object p2, p0, Lorg/antlr/runtime/ClassicToken;->text:Ljava/lang/String;

    iput p3, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/Token;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/ClassicToken;->text:Ljava/lang/String;

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getType()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/ClassicToken;->type:I

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/ClassicToken;->line:I

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/ClassicToken;->charPositionInLine:I

    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getChannel()I

    move-result p1

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    return-void
.end method


# virtual methods
.method public getChannel()I
    .locals 0

    iget p0, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    return p0
.end method

.method public getCharPositionInLine()I
    .locals 0

    iget p0, p0, Lorg/antlr/runtime/ClassicToken;->charPositionInLine:I

    return p0
.end method

.method public getInputStream()Lorg/antlr/runtime/CharStream;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLine()I
    .locals 0

    iget p0, p0, Lorg/antlr/runtime/ClassicToken;->line:I

    return p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/antlr/runtime/ClassicToken;->text:Ljava/lang/String;

    return-object p0
.end method

.method public getTokenIndex()I
    .locals 0

    iget p0, p0, Lorg/antlr/runtime/ClassicToken;->index:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lorg/antlr/runtime/ClassicToken;->type:I

    return p0
.end method

.method public setChannel(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    return-void
.end method

.method public setCharPositionInLine(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->charPositionInLine:I

    return-void
.end method

.method public setInputStream(Lorg/antlr/runtime/CharStream;)V
    .locals 0

    return-void
.end method

.method public setLine(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->line:I

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/antlr/runtime/ClassicToken;->text:Ljava/lang/String;

    return-void
.end method

.method public setTokenIndex(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->index:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    iput p1, p0, Lorg/antlr/runtime/ClassicToken;->type:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ",channel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/antlr/runtime/ClassicToken;->channel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-virtual {p0}, Lorg/antlr/runtime/ClassicToken;->getText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "\n"

    const-string v3, "\\\\n"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\r"

    const-string v3, "\\\\r"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\t"

    const-string v3, "\\\\t"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, "<no text>"

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[@"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/ClassicToken;->getTokenIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\',<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/antlr/runtime/ClassicToken;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/antlr/runtime/ClassicToken;->line:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/runtime/ClassicToken;->getCharPositionInLine()I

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
