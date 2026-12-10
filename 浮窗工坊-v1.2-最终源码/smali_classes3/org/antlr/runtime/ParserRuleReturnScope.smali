.class public Lorg/antlr/runtime/ParserRuleReturnScope;
.super Lorg/antlr/runtime/RuleReturnScope;
.source "ParserRuleReturnScope.java"


# instance fields
.field public start:Lorg/antlr/runtime/Token;

.field public stop:Lorg/antlr/runtime/Token;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Lorg/antlr/runtime/RuleReturnScope;-><init>()V

    return-void
.end method


# virtual methods
.method public getStart()Ljava/lang/Object;
    .locals 0

    .line 51
    iget-object p0, p0, Lorg/antlr/runtime/ParserRuleReturnScope;->start:Lorg/antlr/runtime/Token;

    return-object p0
.end method

.method public getStop()Ljava/lang/Object;
    .locals 0

    .line 53
    iget-object p0, p0, Lorg/antlr/runtime/ParserRuleReturnScope;->stop:Lorg/antlr/runtime/Token;

    return-object p0
.end method

.method public getTree()Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
