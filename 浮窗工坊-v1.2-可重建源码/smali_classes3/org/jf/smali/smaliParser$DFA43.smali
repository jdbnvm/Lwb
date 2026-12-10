.class public Lorg/jf/smali/smaliParser$DFA43;
.super Lorg/antlr/runtime/DFA;
.source "smaliParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "DFA43"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/smali/smaliParser;


# direct methods
.method public constructor <init>(Lorg/jf/smali/smaliParser;Lorg/antlr/runtime/BaseRecognizer;)V
    .locals 0

    .line 16708
    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->this$0:Lorg/jf/smali/smaliParser;

    invoke-direct {p0}, Lorg/antlr/runtime/DFA;-><init>()V

    .line 16709
    iput-object p2, p0, Lorg/jf/smali/smaliParser$DFA43;->recognizer:Lorg/antlr/runtime/BaseRecognizer;

    const/16 p1, 0x2b

    .line 16710
    iput p1, p0, Lorg/jf/smali/smaliParser$DFA43;->decisionNumber:I

    .line 16711
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA43_eot:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->eot:[S

    .line 16712
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA43_eof:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->eof:[S

    .line 16713
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA43_min:[C

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->min:[C

    .line 16714
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA43_max:[C

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->max:[C

    .line 16715
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA43_accept:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->accept:[S

    .line 16716
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA43_special:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->special:[S

    .line 16717
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA43_transition:[[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA43;->transition:[[S

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 0

    .line 16721
    const-string p0, "()* loopback of 785:5: ({...}? annotation )*"

    return-object p0
.end method

.method public specialStateTransition(ILorg/antlr/runtime/IntStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/NoViableAltException;
        }
    .end annotation

    .line 16725
    check-cast p2, Lorg/antlr/runtime/TokenStream;

    if-nez p1, :cond_1

    const/4 p0, 0x1

    .line 16729
    invoke-interface {p2, p0}, Lorg/antlr/runtime/TokenStream;->LA(I)I

    .line 16731
    invoke-interface {p2}, Lorg/antlr/runtime/TokenStream;->index()I

    move-result p1

    .line 16732
    invoke-interface {p2}, Lorg/antlr/runtime/TokenStream;->rewind()V

    .line 16734
    invoke-interface {p2, p0}, Lorg/antlr/runtime/TokenStream;->LA(I)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/16 p0, 0x47

    .line 16737
    :cond_0
    invoke-interface {p2, p1}, Lorg/antlr/runtime/TokenStream;->seek(I)V

    return p0

    .line 16741
    :cond_1
    new-instance v0, Lorg/antlr/runtime/NoViableAltException;

    .line 16742
    invoke-virtual {p0}, Lorg/jf/smali/smaliParser$DFA43;->getDescription()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2b

    invoke-direct {v0, v1, v2, p1, p2}, Lorg/antlr/runtime/NoViableAltException;-><init>(Ljava/lang/String;IILorg/antlr/runtime/IntStream;)V

    .line 16743
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliParser$DFA43;->error(Lorg/antlr/runtime/NoViableAltException;)V

    .line 16744
    throw v0
.end method
