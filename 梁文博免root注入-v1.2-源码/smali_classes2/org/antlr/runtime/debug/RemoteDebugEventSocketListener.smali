.class public Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;
.super Ljava/lang/Object;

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

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    const/4 v0, -0x1

    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->tokenIndexesInvalid:Z

    iput-object p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    iput-object p2, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->machine:Ljava/lang/String;

    iput p3, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->port:I

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->openConnection()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/net/ConnectException;

    invoke-direct {p0}, Ljava/net/ConnectException;-><init>()V

    throw p0
.end method


# virtual methods
.method protected ack()V
    .locals 2

    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    const-string v1, "ack"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method protected closeConnection()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    :cond_1
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    if-eqz p0, :cond_4

    goto :goto_2

    :catch_1
    move-exception v0

    :try_start_2
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    if-eqz v0, :cond_2

    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_2
    :goto_1
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    :cond_3
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    if-eqz p0, :cond_4

    :goto_2
    :try_start_4
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_3

    :catch_3
    move-exception p0

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_4
    :goto_3
    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    if-eqz v1, :cond_5

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_4

    :catch_4
    move-exception v1

    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_5
    :goto_4
    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    :cond_6
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    if-eqz p0, :cond_7

    :try_start_6
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_5

    :catch_5
    move-exception p0

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :cond_7
    :goto_5
    throw v0
.end method

.method protected deserializeNode([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;
    .locals 8

    aget-object v0, p1, p2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v0, p2, 0x1

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v0, p2, 0x2

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v0, p2, 0x3

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v0, p2, 0x4

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 p2, p2, 0x5

    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct/range {v1 .. v7}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(IIIIILjava/lang/String;)V

    return-object v1
.end method

.method protected deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;
    .locals 12

    aget-object v0, p1, p2

    add-int/lit8 v1, p2, 0x1

    aget-object v1, p1, v1

    add-int/lit8 v2, p2, 0x2

    aget-object v2, p1, v2

    add-int/lit8 v3, p2, 0x3

    aget-object v3, p1, v3

    add-int/lit8 v4, p2, 0x4

    aget-object v4, p1, v4

    add-int/lit8 p2, p2, 0x5

    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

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

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->getEventElements(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const-string v1, "unknown debug event: "

    if-eqz v0, :cond_21

    const/4 v2, 0x0

    aget-object v3, v0, v2

    if-eqz v3, :cond_21

    const-string v4, "enterRule"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    aget-object v0, v0, v4

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->enterRule(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    aget-object v3, v0, v2

    const-string v6, "exitRule"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    aget-object v0, v0, v4

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->exitRule(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    aget-object v3, v0, v2

    const-string v6, "enterAlt"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->enterAlt(I)V

    return-void

    :cond_2
    aget-object v3, v0, v2

    const-string v6, "enterSubRule"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->enterSubRule(I)V

    return-void

    :cond_3
    aget-object v3, v0, v2

    const-string v6, "exitSubRule"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->exitSubRule(I)V

    return-void

    :cond_4
    aget-object v3, v0, v2

    const-string v6, "enterDecision"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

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

    :cond_5
    aget-object v3, v0, v2

    const-string v6, "exitDecision"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->exitDecision(I)V

    return-void

    :cond_6
    aget-object v3, v0, v2

    const-string v6, "location"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->location(II)V

    return-void

    :cond_7
    aget-object v3, v0, v2

    const-string v6, "consumeToken"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {p0, v0, v5}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    move-result-object p1

    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iget v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    if-ne v0, v1, :cond_8

    iput-boolean v5, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->tokenIndexesInvalid:Z

    :cond_8
    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeToken(Lorg/antlr/runtime/Token;)V

    return-void

    :cond_9
    aget-object v3, v0, v2

    const-string v6, "consumeHiddenToken"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {p0, v0, v5}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    move-result-object p1

    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iget v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    if-ne v0, v1, :cond_a

    iput-boolean v5, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->tokenIndexesInvalid:Z

    :cond_a
    invoke-virtual {p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;->getTokenIndex()I

    move-result v0

    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->previousTokenIndex:I

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeHiddenToken(Lorg/antlr/runtime/Token;)V

    return-void

    :cond_b
    aget-object v3, v0, v2

    const-string v6, "LT"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {p0, v0, v4}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeToken([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    move-result-object p1

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object v0, v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p0, v0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILorg/antlr/runtime/Token;)V

    return-void

    :cond_c
    aget-object v3, v0, v2

    const-string v6, "mark"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->mark(I)V

    return-void

    :cond_d
    aget-object v3, v0, v2

    const-string v6, "rewind"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    aget-object p1, v0, v5

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    if-eqz p1, :cond_e

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind(I)V

    return-void

    :cond_e
    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->rewind()V

    return-void

    :cond_f
    aget-object v3, v0, v2

    const-string v6, "beginBacktrack"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->beginBacktrack(I)V

    return-void

    :cond_10
    aget-object v3, v0, v2

    const-string v6, "endBacktrack"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    if-ne v0, v5, :cond_11

    move v2, v5

    :cond_11
    invoke-interface {p0, p1, v2}, Lorg/antlr/runtime/debug/DebugEventListener;->endBacktrack(IZ)V

    return-void

    :cond_12
    aget-object v3, v0, v2

    const-string v6, "exception"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x3

    if-eqz v3, :cond_13

    aget-object p1, v0, v5

    aget-object v1, v0, v4

    aget-object v2, v0, v6

    const/4 v3, 0x4

    aget-object v0, v0, v3

    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v3, Lorg/antlr/runtime/RecognitionException;

    invoke-virtual {p1, v3}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/antlr/runtime/RecognitionException;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p1, Lorg/antlr/runtime/RecognitionException;->index:I

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p1, Lorg/antlr/runtime/RecognitionException;->line:I

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p1, Lorg/antlr/runtime/RecognitionException;->charPositionInLine:I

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

    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t access class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/lang/IllegalAccessException;->printStackTrace(Ljava/io/PrintStream;)V

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p0, v0

    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t instantiate class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/lang/InstantiationException;->printStackTrace(Ljava/io/PrintStream;)V

    goto :goto_0

    :catch_2
    move-exception v0

    move-object p0, v0

    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t find class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/lang/ClassNotFoundException;->printStackTrace(Ljava/io/PrintStream;)V

    :goto_0
    return-void

    :cond_13
    aget-object v3, v0, v2

    const-string v7, "beginResync"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->beginResync()V

    return-void

    :cond_14
    aget-object v3, v0, v2

    const-string v7, "endResync"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->endResync()V

    return-void

    :cond_15
    aget-object v3, v0, v2

    const-string v7, "terminate"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->terminate()V

    return-void

    :cond_16
    aget-object v3, v0, v2

    const-string v7, "semanticPredicate"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    aget-object v0, v0, v4

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->semanticPredicate(ZLjava/lang/String;)V

    return-void

    :cond_17
    aget-object v3, v0, v2

    const-string v7, "consumeNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-virtual {p0, v0, v5}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeNode([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    move-result-object p1

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->consumeNode(Ljava/lang/Object;)V

    return-void

    :cond_18
    aget-object v3, v0, v2

    const-string v7, "LN"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, v0, v4}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->deserializeNode([Ljava/lang/String;I)Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->LT(ILjava/lang/Object;)V

    return-void

    :cond_19
    aget-object v3, v0, v2

    const-string v7, "createNodeFromTokenElements"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object p1, v0, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    aget-object p1, v0, v6

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v7, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v10, -0x1

    invoke-direct/range {v7 .. v13}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(IIIIILjava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v7}, Lorg/antlr/runtime/debug/DebugEventListener;->createNode(Ljava/lang/Object;)V

    return-void

    :cond_1a
    aget-object v3, v0, v2

    const-string v7, "createNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    new-instance p1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;

    invoke-direct {p1, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyToken;-><init>(I)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->createNode(Ljava/lang/Object;Lorg/antlr/runtime/Token;)V

    return-void

    :cond_1b
    aget-object v3, v0, v2

    const-string v7, "nilNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    new-instance v0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->nilNode(Ljava/lang/Object;)V

    return-void

    :cond_1c
    aget-object v3, v0, v2

    const-string v7, "errorNode"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object p1, v0, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    aget-object p1, v0, v6

    invoke-virtual {p0, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->unEscapeNewlines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v7, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v10, -0x1

    invoke-direct/range {v7 .. v13}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(IIIIILjava/lang/String;)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v7}, Lorg/antlr/runtime/debug/DebugEventListener;->errorNode(Ljava/lang/Object;)V

    return-void

    :cond_1d
    aget-object v3, v0, v2

    const-string v7, "becomeRoot"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    new-instance p1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {p1, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->becomeRoot(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_1e
    aget-object v3, v0, v2

    const-string v7, "addChild"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    new-instance p1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {p1, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0, v1, p1}, Lorg/antlr/runtime/debug/DebugEventListener;->addChild(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_1f
    aget-object v2, v0, v2

    const-string v3, "setTokenBoundaries"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    aget-object p1, v0, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    new-instance v1, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;

    invoke-direct {v1, p1}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;-><init>(I)V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    aget-object p1, v0, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v0, v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p0, v1, p1, v0}, Lorg/antlr/runtime/debug/DebugEventListener;->setTokenBoundaries(Ljava/lang/Object;II)V

    return-void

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

    :try_start_0
    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->handshake()V

    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->event:Ljava/lang/String;

    :goto_0
    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->event:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->dispatch(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->ack()V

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

    :try_start_1
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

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

    new-array v1, v0, [Ljava/lang/String;

    const/16 v2, 0x22

    :try_start_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_1

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    move-object v5, p1

    move-object p1, p0

    move-object p0, v5

    :cond_1
    new-instance v2, Ljava/util/StringTokenizer;

    const-string v4, "\t"

    invoke-direct {v2, p1, v4, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_0
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_2

    if-ge v3, v0, :cond_3

    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz p0, :cond_3

    aput-object p0, v1, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-object v1

    :catch_0
    move-exception p0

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

    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->getEventElements(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->version:Ljava/lang/String;

    iget-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->getEventElements(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v1

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->grammarFileName:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->ack()V

    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->listener:Lorg/antlr/runtime/debug/DebugEventListener;

    invoke-interface {p0}, Lorg/antlr/runtime/debug/DebugEventListener;->commence()V

    return-void
.end method

.method protected openConnection()Z
    .locals 5

    const-string v0, "UTF8"

    :try_start_0
    new-instance v1, Ljava/net/Socket;

    iget-object v2, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->machine:Ljava/lang/String;

    iget v3, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->port:I

    invoke-direct {v1, v2, v3}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V

    iput-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-direct {v3, v1, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    new-instance v1, Ljava/io/PrintWriter;

    new-instance v4, Ljava/io/BufferedWriter;

    invoke-direct {v4, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {v1, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    iput-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->out:Ljava/io/PrintWriter;

    iget-object v1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->channel:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->in:Ljava/io/BufferedReader;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception p0

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public run()V
    .locals 0

    invoke-virtual {p0}, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;->eventHandler()V

    return-void
.end method

.method public start()V
    .locals 1

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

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

    const-string p0, "%0A"

    const-string v0, "\n"

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "%0D"

    const-string v0, "\r"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "%25"

    const-string v0, "%"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
