.class public Lorg/jf/smali/smaliParser$DFA41;
.super Lorg/antlr/runtime/DFA;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "DFA41"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/smali/smaliParser;


# direct methods
.method public constructor <init>(Lorg/jf/smali/smaliParser;Lorg/antlr/runtime/BaseRecognizer;)V
    .locals 0

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->this$0:Lorg/jf/smali/smaliParser;

    invoke-direct {p0}, Lorg/antlr/runtime/DFA;-><init>()V

    iput-object p2, p0, Lorg/jf/smali/smaliParser$DFA41;->recognizer:Lorg/antlr/runtime/BaseRecognizer;

    const/16 p1, 0x29

    iput p1, p0, Lorg/jf/smali/smaliParser$DFA41;->decisionNumber:I

    sget-object p1, Lorg/jf/smali/smaliParser;->DFA41_eot:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->eot:[S

    sget-object p1, Lorg/jf/smali/smaliParser;->DFA41_eof:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->eof:[S

    sget-object p1, Lorg/jf/smali/smaliParser;->DFA41_min:[C

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->min:[C

    sget-object p1, Lorg/jf/smali/smaliParser;->DFA41_max:[C

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->max:[C

    sget-object p1, Lorg/jf/smali/smaliParser;->DFA41_accept:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->accept:[S

    sget-object p1, Lorg/jf/smali/smaliParser;->DFA41_special:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->special:[S

    sget-object p1, Lorg/jf/smali/smaliParser;->DFA41_transition:[[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA41;->transition:[[S

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 0

    const-string p0, "767:1: verification_error_reference : ( CLASS_DESCRIPTOR | field_reference | method_reference );"

    return-object p0
.end method
