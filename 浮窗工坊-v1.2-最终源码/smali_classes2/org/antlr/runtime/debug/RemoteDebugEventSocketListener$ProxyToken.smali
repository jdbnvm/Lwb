.class public Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;
.super Ljava/lang/Object;
.source "RemoteDebugEventSocketListener.java"

# interfaces
.implements Lorg/antlr/runtime/Token;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProxyToken"
.end annotation


# instance fields
.field channel:I

.field charPos:I

.field index:I

.field line:I

.field text:Ljava/lang/String;

.field type:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->index:I

    return-void
.end method

.method public constructor <init>(IIIIILjava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->index:I

    .line 71
    iput p2, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->type:I

    .line 72
    iput p3, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->channel:I

    .line 73
    iput p4, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->line:I

    .line 74
    iput p5, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->charPos:I

    .line 75
    iput-object p6, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getChannel()I
    .locals 0

    .line 120
    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->channel:I

    return p0
.end method

.method public getCharPositionInLine()I
    .locals 0

    .line 110
    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->charPos:I

    return p0
.end method

.method public getInputStream()Lorg/antlr/runtime/CharStream;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLine()I
    .locals 0

    .line 100
    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->line:I

    return p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->text:Ljava/lang/String;

    return-object p0
.end method

.method public getTokenIndex()I
    .locals 0

    .line 130
    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->index:I

    return p0
.end method

.method public getType()I
    .locals 0

    .line 90
    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->type:I

    return p0
.end method

.method public setChannel(I)V
    .locals 0

    .line 125
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->channel:I

    return-void
.end method

.method public setCharPositionInLine(I)V
    .locals 0

    .line 115
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->charPos:I

    return-void
.end method

.method public setInputStream(Lorg/antlr/runtime/CharStream;)V
    .locals 0

    return-void
.end method

.method public setLine(I)V
    .locals 0

    .line 105
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->line:I

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->text:Ljava/lang/String;

    return-void
.end method

.method public setTokenIndex(I)V
    .locals 0

    .line 135
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->index:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 95
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->type:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 150
    iget v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->channel:I

    if-eqz v0, :cond_0

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ",channel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->channel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 150
    :cond_0
    const-string v0, ""

    .line 153
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->type:I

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

    iget v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->line:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getCharPositionInLine()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->index:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
