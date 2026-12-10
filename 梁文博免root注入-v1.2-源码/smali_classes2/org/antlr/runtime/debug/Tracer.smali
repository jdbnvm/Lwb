.class public Lorg/antlr/runtime/debug/Tracer;
.super Lorg/antlr/runtime/debug/BlankDebugEventListener;


# instance fields
.field public input:Lorg/antlr/runtime/IntStream;

.field protected level:I


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/IntStream;)V
    .locals 1

    invoke-direct {p0}, Lorg/antlr/runtime/debug/BlankDebugEventListener;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/antlr/runtime/debug/Tracer;->level:I

    iput-object p1, p0, Lorg/antlr/runtime/debug/Tracer;->input:Lorg/antlr/runtime/IntStream;

    return-void
.end method


# virtual methods
.method public enterRule(Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    iget v2, p0, Lorg/antlr/runtime/debug/Tracer;->level:I

    if-gt v1, v2, :cond_0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "> "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " lookahead(1)="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, v0}, Lorg/antlr/runtime/debug/Tracer;->getInputSymbol(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget p1, p0, Lorg/antlr/runtime/debug/Tracer;->level:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/antlr/runtime/debug/Tracer;->level:I

    return-void
.end method

.method public exitRule(Ljava/lang/String;)V
    .locals 4

    iget v0, p0, Lorg/antlr/runtime/debug/Tracer;->level:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/antlr/runtime/debug/Tracer;->level:I

    move v0, v1

    :goto_0
    iget v2, p0, Lorg/antlr/runtime/debug/Tracer;->level:I

    if-gt v0, v2, :cond_0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "< "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " lookahead(1)="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, v1}, Lorg/antlr/runtime/debug/Tracer;->getInputSymbol(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public getInputSymbol(I)Ljava/lang/Object;
    .locals 1

    iget-object p0, p0, Lorg/antlr/runtime/debug/Tracer;->input:Lorg/antlr/runtime/IntStream;

    instance-of v0, p0, Lorg/antlr/runtime/TokenStream;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/antlr/runtime/TokenStream;

    invoke-interface {p0, p1}, Lorg/antlr/runtime/TokenStream;->LT(I)Lorg/antlr/runtime/Token;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-interface {p0, p1}, Lorg/antlr/runtime/IntStream;->LA(I)I

    move-result p0

    int-to-char p0, p0

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    return-object p0
.end method
