.class public Lorg/antlr/runtime/debug/DebugEventSocketProxy;
.super Lorg/antlr/runtime/debug/BlankDebugEventListener;
.source "DebugEventSocketProxy.java"


# static fields
.field public static final DEFAULT_DEBUGGER_PORT:I = 0xbfcc


# instance fields
.field protected adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

.field protected grammarFileName:Ljava/lang/String;

.field protected in:Ljava/io/BufferedReader;

.field protected out:Ljava/io/PrintWriter;

.field protected port:I

.field protected recognizer:Lorg/antlr/runtime/BaseRecognizer;

.field protected serverSocket:Ljava/net/ServerSocket;

.field protected socket:Ljava/net/Socket;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/BaseRecognizer;ILorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 1

    .line 67
    invoke-direct {p0}, Lorg/antlr/runtime/debug/BlankDebugEventListener;-><init>()V

    const v0, 0xbfcc

    .line 47
    iput v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->port:I

    .line 68
    invoke-virtual {p1}, Lorg/antlr/runtime/BaseRecognizer;->getGrammarFileName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->grammarFileName:Ljava/lang/String;

    .line 69
    iput-object p3, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    .line 70
    iput p2, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->port:I

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/BaseRecognizer;Lorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 1

    const v0, 0xbfcc

    .line 64
    invoke-direct {p0, p1, v0, p2}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;-><init>(Lorg/antlr/runtime/BaseRecognizer;ILorg/antlr/runtime/tree/TreeAdaptor;)V

    return-void
.end method


# virtual methods
.method public LT(ILjava/lang/Object;)V
    .locals 2

    .line 252
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    .line 253
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    .line 254
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    .line 255
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 256
    const-string v1, "LN\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 257
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 258
    invoke-virtual {p0, v0, p2}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeNode(Ljava/lang/StringBuffer;Ljava/lang/Object;)V

    .line 259
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public LT(ILorg/antlr/runtime/Token;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LT\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, p2}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeToken(Lorg/antlr/runtime/Token;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected ack()V
    .locals 1

    .line 110
    :try_start_0
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->in:Ljava/io/BufferedReader;

    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 113
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, v0}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    return-void
.end method

.method public addChild(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 339
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result p1

    .line 340
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result p2

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addChild\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public becomeRoot(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 332
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result p1

    .line 333
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result p2

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "becomeRoot\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public beginBacktrack(I)V
    .locals 2

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "beginBacktrack\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public beginResync()V
    .locals 1

    .line 223
    const-string v0, "beginResync"

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public commence()V
    .locals 0

    return-void
.end method

.method public consumeHiddenToken(Lorg/antlr/runtime/Token;)V
    .locals 2

    .line 166
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeToken(Lorg/antlr/runtime/Token;)Ljava/lang/String;

    move-result-object p1

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "consumeHiddenToken\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public consumeNode(Ljava/lang/Object;)V
    .locals 2

    .line 244
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 245
    const-string v1, "consumeNode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 246
    invoke-virtual {p0, v0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeNode(Ljava/lang/StringBuffer;Ljava/lang/Object;)V

    .line 247
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public consumeToken(Lorg/antlr/runtime/Token;)V
    .locals 2

    .line 160
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeToken(Lorg/antlr/runtime/Token;)Ljava/lang/String;

    move-result-object p1

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "consumeToken\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public createNode(Ljava/lang/Object;)V
    .locals 4

    .line 311
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result v0

    .line 312
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 313
    iget-object v2, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result p1

    .line 314
    new-instance v2, Ljava/lang/StringBuffer;

    const/16 v3, 0x32

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 315
    const-string v3, "createNodeFromTokenElements\t"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 316
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 317
    const-string v0, "\t"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 318
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 319
    invoke-virtual {p0, v2, v1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeText(Ljava/lang/StringBuffer;Ljava/lang/String;)V

    .line 320
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public createNode(Ljava/lang/Object;Lorg/antlr/runtime/Token;)V
    .locals 2

    .line 325
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result p1

    .line 326
    invoke-interface {p2}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result p2

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createNode\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public endBacktrack(IZ)V
    .locals 2

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "endBacktrack\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public endResync()V
    .locals 1

    .line 228
    const-string v0, "endResync"

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public enterAlt(I)V
    .locals 2

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enterAlt\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public enterDecision(IZ)V
    .locals 2

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enterDecision\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public enterRule(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enterRule\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public enterSubRule(I)V
    .locals 2

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enterSubRule\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public errorNode(Ljava/lang/Object;)V
    .locals 3

    .line 298
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result v0

    .line 299
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 300
    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0x32

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 301
    const-string v2, "errorNode\t"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 302
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 303
    const-string v0, "\t0"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 305
    invoke-virtual {p0, v1, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeText(Ljava/lang/StringBuffer;Ljava/lang/String;)V

    .line 306
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method protected escapeNewlines(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 379
    const-string p0, "%"

    const-string v0, "%25"

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 380
    const-string p1, "\n"

    const-string v0, "%0A"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 381
    const-string p1, "\r"

    const-string v0, "%0D"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public exitDecision(I)V
    .locals 2

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exitDecision\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public exitRule(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exitRule\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public exitSubRule(I)V
    .locals 2

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "exitSubRule\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public getTreeAdaptor()Lorg/antlr/runtime/tree/TreeAdaptor;
    .locals 0

    .line 354
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-object p0
.end method

.method public handshake()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serverSocket:Ljava/net/ServerSocket;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Ljava/net/ServerSocket;

    iget v1, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->port:I

    invoke-direct {v0, v1}, Ljava/net/ServerSocket;-><init>(I)V

    iput-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serverSocket:Ljava/net/ServerSocket;

    .line 76
    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->socket:Ljava/net/Socket;

    const/4 v1, 0x1

    .line 77
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 78
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 79
    new-instance v1, Ljava/io/OutputStreamWriter;

    const-string v2, "UTF8"

    invoke-direct {v1, v0, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 80
    new-instance v0, Ljava/io/PrintWriter;

    new-instance v3, Ljava/io/BufferedWriter;

    invoke-direct {v3, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {v0, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->out:Ljava/io/PrintWriter;

    .line 81
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 82
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 83
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->in:Ljava/io/BufferedReader;

    .line 84
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->out:Ljava/io/PrintWriter;

    const-string v1, "ANTLR 2"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->out:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "grammar \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->grammarFileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->out:Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 87
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->ack()V

    :cond_0
    return-void
.end method

.method public location(II)V
    .locals 2

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "location\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public mark(I)V
    .locals 2

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mark\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public nilNode(Ljava/lang/Object;)V
    .locals 2

    .line 292
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result p1

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "nilNode\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public recognitionException(Lorg/antlr/runtime/RecognitionException;)V
    .locals 3

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 209
    const-string v1, "exception\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    const-string v1, "\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    iget v2, p1, Lorg/antlr/runtime/RecognitionException;->index:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    iget v2, p1, Lorg/antlr/runtime/RecognitionException;->line:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 216
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    iget p1, p1, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 218
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public rewind()V
    .locals 1

    .line 188
    const-string v0, "rewind"

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public rewind(I)V
    .locals 2

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rewind\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public semanticPredicate(ZLjava/lang/String;)V
    .locals 2

    .line 233
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 234
    const-string v1, "semanticPredicate\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 235
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    .line 236
    invoke-virtual {p0, v0, p2}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeText(Ljava/lang/StringBuffer;Ljava/lang/String;)V

    .line 237
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method protected serializeNode(Ljava/lang/StringBuffer;Ljava/lang/Object;)V
    .locals 4

    .line 263
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result v0

    .line 264
    iget-object v1, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v1, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 265
    iget-object v2, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v2, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getType(Ljava/lang/Object;)I

    move-result v2

    .line 266
    const-string v3, "\t"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 267
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 268
    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 269
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 270
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getToken(Ljava/lang/Object;)Lorg/antlr/runtime/Token;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 274
    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v2

    .line 275
    invoke-interface {v0}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    move v0, v2

    .line 277
    :goto_0
    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 278
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 279
    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 280
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 281
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p2}, Lorg/antlr/runtime/tree/TreeAdaptor;->getTokenStartIndex(Ljava/lang/Object;)I

    move-result p2

    .line 282
    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 283
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 284
    invoke-virtual {p0, p1, v1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeText(Ljava/lang/StringBuffer;Ljava/lang/String;)V

    return-void
.end method

.method protected serializeText(Ljava/lang/StringBuffer;Ljava/lang/String;)V
    .locals 1

    .line 368
    const-string v0, "\t\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-nez p2, :cond_0

    .line 370
    const-string p2, ""

    .line 374
    :cond_0
    invoke-virtual {p0, p2}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->escapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 375
    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method protected serializeToken(Lorg/antlr/runtime/Token;)Ljava/lang/String;
    .locals 3

    .line 357
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 358
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getTokenIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 359
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getType()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 360
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getChannel()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 361
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getLine()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 362
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getCharPositionInLine()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 363
    invoke-interface {p1}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->serializeText(Ljava/lang/StringBuffer;Ljava/lang/String;)V

    .line 364
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public setTokenBoundaries(Ljava/lang/Object;II)V
    .locals 2

    .line 346
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    invoke-interface {v0, p1}, Lorg/antlr/runtime/tree/TreeAdaptor;->getUniqueID(Ljava/lang/Object;)I

    move-result p1

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setTokenBoundaries\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    return-void
.end method

.method public setTreeAdaptor(Lorg/antlr/runtime/tree/TreeAdaptor;)V
    .locals 0

    .line 353
    iput-object p1, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->adaptor:Lorg/antlr/runtime/tree/TreeAdaptor;

    return-void
.end method

.method public terminate()V
    .locals 1

    .line 98
    const-string v0, "terminate"

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->transmit(Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->out:Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    .line 101
    :try_start_0
    iget-object p0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->socket:Ljava/net/Socket;

    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 104
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, v0}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    return-void
.end method

.method protected transmit(Ljava/lang/String;)V
    .locals 1

    .line 118
    iget-object v0, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->out:Ljava/io/PrintWriter;

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 119
    iget-object p1, p0, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->out:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 120
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/DebugEventSocketProxy;->ack()V

    return-void
.end method
