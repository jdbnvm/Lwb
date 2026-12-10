.class public Lorg/jf/smali/smaliParser$parsed_integer_literal_return;
.super Lorg/antlr/runtime/ParserRuleReturnScope;
.source "smaliParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "parsed_integer_literal_return"
.end annotation


# instance fields
.field tree:Lorg/antlr/runtime/tree/CommonTree;

.field public value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5849
    invoke-direct {p0}, Lorg/antlr/runtime/ParserRuleReturnScope;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getTree()Ljava/lang/Object;
    .locals 0

    .line 5849
    invoke-virtual {p0}, Lorg/jf/smali/smaliParser$parsed_integer_literal_return;->getTree()Lorg/antlr/runtime/tree/CommonTree;

    move-result-object p0

    return-object p0
.end method

.method public getTree()Lorg/antlr/runtime/tree/CommonTree;
    .locals 0

    .line 5853
    iget-object p0, p0, Lorg/jf/smali/smaliParser$parsed_integer_literal_return;->tree:Lorg/antlr/runtime/tree/CommonTree;

    return-object p0
.end method
