.class public Lorg/jf/smali/smaliParser$DFA31;
.super Lorg/antlr/runtime/DFA;
.source "smaliParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "DFA31"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/smali/smaliParser;


# direct methods
.method public constructor <init>(Lorg/jf/smali/smaliParser;Lorg/antlr/runtime/BaseRecognizer;)V
    .locals 0

    .line 16463
    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->this$0:Lorg/jf/smali/smaliParser;

    invoke-direct {p0}, Lorg/antlr/runtime/DFA;-><init>()V

    .line 16464
    iput-object p2, p0, Lorg/jf/smali/smaliParser$DFA31;->recognizer:Lorg/antlr/runtime/BaseRecognizer;

    const/16 p1, 0x1f

    .line 16465
    iput p1, p0, Lorg/jf/smali/smaliParser$DFA31;->decisionNumber:I

    .line 16466
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA31_eot:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->eot:[S

    .line 16467
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA31_eof:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->eof:[S

    .line 16468
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA31_min:[C

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->min:[C

    .line 16469
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA31_max:[C

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->max:[C

    .line 16470
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA31_accept:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->accept:[S

    .line 16471
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA31_special:[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->special:[S

    .line 16472
    sget-object p1, Lorg/jf/smali/smaliParser;->DFA31_transition:[[S

    iput-object p1, p0, Lorg/jf/smali/smaliParser$DFA31;->transition:[[S

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 0

    .line 16476
    const-string p0, "725:7: ( member_name COLON nonvoid_type_descriptor -> ^( I_ENCODED_FIELD ( reference_type_descriptor )? member_name nonvoid_type_descriptor ) | member_name method_prototype -> ^( I_ENCODED_METHOD ( reference_type_descriptor )? member_name method_prototype ) )"

    return-object p0
.end method
