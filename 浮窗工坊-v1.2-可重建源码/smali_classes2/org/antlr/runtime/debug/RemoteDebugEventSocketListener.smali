.class public Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;
.super Ljava/lang/Object;
.source "RemoteDebugEventSocketListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;,
        Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;
    }
.end annotation


# static fields
.field static final MAX_EVENT_ELEMENTS:I = 0x8


# instance fields
.field channel:Ljava/net/Socket;

.field event:Ljava/lang/String;

.field public grammarFileName:Ljava/lang/String;

.field in:Ljava/io/BufferedReader;

.field listener:Lorg/antlr/runtime/debug/DebugEventListener;

.field machine:Ljava/lang/String;

.field out:Ljava/io/PrintWriter;

.field port:I

.field previousTokenIndex:I

.field tokenIndexesInvalid:Z

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/debug/DebugEventListener;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    const/4 v0, -0x1

    .line 56
    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->tokenIndexesInvalid:Z

    .line 192
    iput-object p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    .line 193
    iput-object p2, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->machine:Ljava/lang/String;

    .line 194
    iput p3, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->port:I

    .line 196
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->openConnection()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 197
    :cond_0
    new-instance p0, Ljava/net/ConnectException;

    invoke-direct {p0}, Ljava/net/ConnectException;-><init>()V

    throw p0
.end method


# virtual methods
.method protected ack()V
    .locals 2

    .line 278
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    const-string v1, "ack"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 279
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method protected closeConnection()V
    .locals 3

    .line 240
    :try_start_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    .line 241
    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    .line 242
    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 249
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    .line 250
    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 251
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 254
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    if-eqz v0, :cond_1

    .line 255
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    .line 257
    :cond_1
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    if-eqz p0, :cond_4

    goto :goto_2

    :catch_1
    move-exception v0

    .line 245
    :try_start_2
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 246
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 249
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    if-eqz v0, :cond_2

    .line 250
    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    .line 251
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 254
    :cond_2
    :goto_1
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    if-eqz v0, :cond_3

    .line 255
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    .line 257
    :cond_3
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    if-eqz p0, :cond_4

    .line 258
    :goto_2
    :try_start_4
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_3

    :catch_3
    move-exception p0

    .line 259
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_4
    :goto_3
    return-void

    :catchall_0
    move-exception v0

    .line 249
    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    if-eqz v1, :cond_5

    .line 250
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_4

    :catch_4
    move-exception v1

    .line 251
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 254
    :cond_5
    :goto_4
    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    if-eqz v1, :cond_6

    .line 255
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 257
    :cond_6
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    if-eqz p0, :cond_7

    .line 258
    :try_start_6
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_5

    :catch_5
    move-exception p0

    .line 259
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 260
    :cond_7
    :goto_5
    throw v0
.end method

.method protected deserializeNode([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;
    .locals 8

    .line 463
    aget-object v0, p1, p2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v0, p2, 0x1

    .line 464
    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v0, p2, 0x2

    .line 465
    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v0, p2, 0x3

    .line 466
    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v0, p2, 0x4

    .line 467
    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 p2, p2, 0x5

    .line 468
    aget-object p1, p1, p2

    .line 469
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 470
    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct/range {v1 .. v7}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(IIIIILjava/lang/String;)V

    return-object v1
.end method

.method protected deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;
    .locals 12

    .line 476
    aget-object v0, p1, p2

    add-int/lit8 v1, p2, 0x1

    .line 477
    aget-object v1, p1, v1

    add-int/lit8 v2, p2, 0x2

    .line 478
    aget-object v2, p1, v2

    add-int/lit8 v3, p2, 0x3

    .line 479
    aget-object v3, p1, v3

    add-int/lit8 v4, p2, 0x4

    .line 480
    aget-object v4, p1, v4

    add-int/lit8 p2, p2, 0x5

    .line 481
    aget-object p1, p1, p2

    .line 482
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 483
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 484
    new-instance v5, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-direct/range {v5 .. v11}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;-><init>(IIIIILjava/lang/String;)V

    return-object v5
.end method

.method protected dispatch(Ljava/lang/String;)V
    .locals 14

    .line 284
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->getEventElements(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 285
    const-string v1, "unknown debug event: "

    if-eqz v0, :cond_21

    const/4 v2, 0x0

    aget-object v3, v0, v2

    if-eqz v3, :cond_21

    .line 289
    const-string v4, "enterRule"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    .line 290
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    aget-object v0, v0, v4

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->enterRule(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 292
    :cond_0
    aget-object v3, v0, v2

    const-string v6, "exitRule"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 293
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    aget-object v0, v0, v4

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->exitRule(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 295
    :cond_1
    aget-object v3, v0, v2

    const-string v6, "enterAlt"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 296
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->enterAlt(I)V

    return-void

    .line 298
    :cond_2
    aget-object v3, v0, v2

    const-string v6, "enterSubRule"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 299
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->enterSubRule(I)V

    return-void

    .line 301
    :cond_3
    aget-object v3, v0, v2

    const-string v6, "exitSubRule"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 302
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->exitSubRule(I)V

    return-void

    .line 304
    :cond_4
    aget-object v3, v0, v2

    const-string v6, "enterDecision"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 305
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v4

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->enterDecision(IZ)V

    return-void

    .line 307
    :cond_5
    aget-object v3, v0, v2

    const-string v6, "exitDecision"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 308
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->exitDecision(I)V

    return-void

    .line 310
    :cond_6
    aget-object v3, v0, v2

    const-string v6, "location"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 311
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->location(II)V

    return-void

    .line 314
    :cond_7
    aget-object v3, v0, v2

    const-string v6, "consumeToken"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 315
    invoke-virtual {p0, v0, v5}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    move-result-object p1

    .line 316
    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iget v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    if-ne v0, v1, :cond_8

    .line 317
    iput-boolean v5, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->tokenIndexesInvalid:Z

    .line 319
    :cond_8
    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    .line 320
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeToken(Lorg/antlr/runtime/Token;)V

    return-void

    .line 322
    :cond_9
    aget-object v3, v0, v2

    const-string v6, "consumeHiddenToken"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 323
    invoke-virtual {p0, v0, v5}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    move-result-object p1

    .line 324
    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iget v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    if-ne v0, v1, :cond_a

    .line 325
    iput-boolean v5, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->tokenIndexesInvalid:Z

    .line 327
    :cond_a
    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    .line 328
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeHiddenToken(Lorg/antlr/runtime/Token;)V

    return-void

    .line 330
    :cond_b
    aget-object v3, v0, v2

    const-string v6, "LT"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 331
    invoke-virtual {p0, v0, v4}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    move-result-object p1

    .line 332
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object v0, v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p0, v0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILorg/antlr/runtime/Token;)V

    return-void

    .line 334
    :cond_c
    aget-object v3, v0, v2

    const-string v6, "mark"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 335
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->mark(I)V

    return-void

    .line 337
    :cond_d
    aget-object v3, v0, v2

    const-string v6, "rewind"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 338
    aget-object p1, v0, v5

    .line 342
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    if-eqz p1, :cond_e

    .line 339
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind(I)V

    return-void

    .line 342
    :cond_e
    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind()V

    return-void

    .line 345
    :cond_f
    aget-object v3, v0, v2

    const-string v6, "beginBacktrack"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 346
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->beginBacktrack(I)V

    return-void

    .line 348
    :cond_10
    aget-object v3, v0, v2

    const-string v6, "endBacktrack"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 349
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 350
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 351
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    if-ne v0, v5, :cond_11

    move v2, v5

    :cond_11
    invoke-interface {p0, p1, v2}, Lorg/antlr/runtime/debug/DebugEventListener;->endBacktrack(IZ)V

    return-void

    .line 353
    :cond_12
    aget-object v3, v0, v2

    const-string v6, "exception"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x3

    if-eqz v3, :cond_13

    .line 354
    aget-object p1, v0, v5

    .line 355
    aget-object v1, v0, v4

    .line 356
    aget-object v2, v0, v6

    const/4 v3, 0x4

    .line 357
    aget-object v0, v0, v3

    .line 360
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v3, Lorg/antlr/runtime/RecognitionException;

    invoke-virtual {p1, v3}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p1

    .line 361
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/antlr/runtime/RecognitionException;

    .line 362
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p1, Lorg/antlr/runtime/RecognitionException;->index:I

    .line 363
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p1, Lorg/antlr/runtime/RecognitionException;->line:I

    .line 364
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p1, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

    .line 365
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->recognitionException(Lorg/antlr/runtime/RecognitionException;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 376
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t access class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 377
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/lang/IllegalAccessException;->printStackTrace(Ljava/io/PrintStream;)V

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p0, v0

    .line 372
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t instantiate class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 373
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/lang/InstantiationException;->printStackTrace(Ljava/io/PrintStream;)V

    goto :goto_0

    :catch_2
    move-exception v0

    move-object p0, v0

    .line 368
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t find class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 369
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/lang/ClassNotFoundException;->printStackTrace(Ljava/io/PrintStream;)V

    :goto_0
    return-void

    .line 380
    :cond_13
    aget-object v3, v0, v2

    const-string v7, "beginResync"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 381
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->beginResync()V

    return-void

    .line 383
    :cond_14
    aget-object v3, v0, v2

    const-string v7, "endResync"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 384
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->endResync()V

    return-void

    .line 386
    :cond_15
    aget-object v3, v0, v2

    const-string v7, "terminate"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 387
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->terminate()V

    return-void

    .line 389
    :cond_16
    aget-object v3, v0, v2

    const-string v7, "semanticPredicate"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 390
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    .line 391
    aget-object v0, v0, v4

    .line 392
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->semanticPredicate(ZLjava/lang/String;)V

    return-void

    .line 396
    :cond_17
    aget-object v3, v0, v2

    const-string v7, "consumeNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 397
    invoke-virtual {p0, v0, v5}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeNode([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    move-result-object p1

    .line 398
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeNode(Ljava/lang/Object;)V

    return-void

    .line 400
    :cond_18
    aget-object v3, v0, v2

    const-string v7, "LN"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 401
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 402
    invoke-virtual {p0, v0, v4}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeNode([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    move-result-object v0

    .line 403
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILjava/lang/Object;)V

    return-void

    .line 405
    :cond_19
    aget-object v3, v0, v2

    const-string v7, "createNodeFromTokenElements"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 406
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 407
    aget-object p1, v0, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 408
    aget-object p1, v0, v6

    .line 409
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 410
    new-instance v7, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v10, -0x1

    invoke-direct/range {v7 .. v13}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(IIIIILjava/lang/String;)V

    .line 411
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v7}, Lorg/antlr/runtime/debug/DebugEventListener;->createNode(Ljava/lang/Object;)V

    return-void

    .line 413
    :cond_1a
    aget-object v3, v0, v2

    const-string v7, "createNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 414
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 415
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 417
    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    .line 418
    new-instance p1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    invoke-direct {p1, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;-><init>(I)V

    .line 419
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->createNode(Ljava/lang/Object;Lorg/antlr/runtime/Token;)V

    return-void

    .line 421
    :cond_1b
    aget-object v3, v0, v2

    const-string v7, "nilNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 422
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 423
    new-instance v0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    .line 424
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->nilNode(Ljava/lang/Object;)V

    return-void

    .line 426
    :cond_1c
    aget-object v3, v0, v2

    const-string v7, "errorNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 428
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 429
    aget-object p1, v0, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 430
    aget-object p1, v0, v6

    .line 431
    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 432
    new-instance v7, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v10, -0x1

    invoke-direct/range {v7 .. v13}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(IIIIILjava/lang/String;)V

    .line 433
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v7}, Lorg/antlr/runtime/debug/DebugEventListener;->errorNode(Ljava/lang/Object;)V

    return-void

    .line 435
    :cond_1d
    aget-object v3, v0, v2

    const-string v7, "becomeRoot"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 436
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 437
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 438
    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    .line 439
    new-instance p1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {p1, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    .line 440
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->becomeRoot(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 442
    :cond_1e
    aget-object v3, v0, v2

    const-string v7, "addChild"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 443
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 444
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 445
    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    .line 446
    new-instance p1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {p1, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    .line 447
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->addChild(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 449
    :cond_1f
    aget-object v2, v0, v2

    const-string v3, "setTokenBoundaries"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 450
    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 451
    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    .line 452
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p0, v1, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->setTokenBoundaries(Ljava/lang/Object;II)V

    return-void

    .line 458
    :cond_20
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    .line 286
    :cond_21
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected eventHandler()V
    .locals 2

    .line 203
    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->handshake()V

    .line 204
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->event:Ljava/lang/String;

    .line 205
    :goto_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->event:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->dispatch(Ljava/lang/String;)V

    .line 207
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->ack()V

    .line 208
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->event:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 212
    :try_start_1
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 213
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    :cond_0
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->closeConnection()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->closeConnection()V

    throw v0
.end method

.method public getEventElements(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    const/16 v0, 0x8

    .line 511
    new-array v1, v0, [Ljava/lang/String;

    const/16 v2, 0x22

    .line 514
    :try_start_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_1

    .line 519
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v2, v2, 0x1

    .line 520
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    move-object v5, p1

    move-object p1, p0

    move-object p0, v5

    .line 523
    :cond_1
    new-instance v2, Ljava/util/StringTokenizer;

    const-string v4, "\t"

    invoke-direct {v2, p1, v4, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 525
    :goto_0
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_2

    if-ge v3, v0, :cond_3

    .line 530
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz p0, :cond_3

    .line 534
    aput-object p0, v1, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-object v1

    :catch_0
    move-exception p0

    .line 538
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

    return-object v1
.end method

.method protected handshake()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 268
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->getEventElements(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 269
    aget-object v0, v0, v1

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->version:Ljava/lang/String;

    .line 270
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 271
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->getEventElements(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 272
    aget-object v0, v0, v1

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->grammarFileName:Ljava/lang/String;

    .line 273
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->ack()V

    .line 274
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->commence()V

    return-void
.end method

.method protected openConnection()Z
    .locals 5

    .line 221
    const-string v0, "UTF8"

    .line 223
    :try_start_0
    new-instance v1, Ljava/net/Socket;

    iget-object v2, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->machine:Ljava/lang/String;

    iget v3, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->port:I

    invoke-direct {v1, v2, v3}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V

    iput-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    const/4 v2, 0x1

    .line 224
    invoke-virtual {v1, v2}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 225
    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 226
    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-direct {v3, v1, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 227
    new-instance v1, Ljava/io/PrintWriter;

    new-instance v4, Ljava/io/BufferedWriter;

    invoke-direct {v4, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {v1, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    iput-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    .line 228
    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 229
    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 230
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception p0

    .line 233
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public run()V
    .locals 0

    .line 502
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->eventHandler()V

    return-void
.end method

.method public start()V
    .locals 1

    .line 496
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 497
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public tokenIndexesAreInvalid()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 545
    const-string p0, "%0A"

    const-string v0, "\n"

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 546
    const-string p1, "%0D"

    const-string v0, "\r"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 547
    const-string p1, "%25"

    const-string v0, "%"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
