.class public Lorg/antlr/runtime/SerializedGrammar$RuleRef;
.super Lorg/antlr/runtime/SerializedGrammar$Node;
.source "SerializedGrammar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/SerializedGrammar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RuleRef"
.end annotation


# instance fields
.field ruleIndex:I

.field final synthetic this$0:Lorg/antlr/runtime/SerializedGrammar;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/SerializedGrammar;I)V
    .locals 0

    .line 93
    iput-object p1, p0, Lorg/antlr/runtime/SerializedGrammar$RuleRef;->this$0:Lorg/antlr/runtime/SerializedGrammar;

    invoke-direct {p0, p1}, Lorg/antlr/runtime/SerializedGrammar$Node;-><init>(Lorg/antlr/runtime/SerializedGrammar;)V

    iput p2, p0, Lorg/antlr/runtime/SerializedGrammar$RuleRef;->ruleIndex:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 95
    iget p0, p0, Lorg/antlr/runtime/SerializedGrammar$RuleRef;->ruleIndex:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
