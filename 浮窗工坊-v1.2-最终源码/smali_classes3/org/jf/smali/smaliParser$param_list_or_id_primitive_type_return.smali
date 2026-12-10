.class public Lorg/jf/smali/smaliParser$param_list_or_id_primitive_type_return;
.super Lorg/antlr/runtime/ParserRuleReturnScope;
.source "smaliParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "param_list_or_id_primitive_type_return"
.end annotation


# instance fields
.field tree:Lorg/antlr/runtime/tree/CommonTree;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4357
    invoke-direct {p0}, Lorg/antlr/runtime/ParserRuleReturnScope;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getTree()Ljava/lang/Object;
    .locals 0

    .line 4357
    invoke-virtual {p0}, Lorg/jf/smali/smaliParser$param_list_or_id_primitive_type_return;->getTree()Lorg/antlr/runtime/tree/CommonTree;

    move-result-object p0

    return-object p0
.end method

.method public getTree()Lorg/antlr/runtime/tree/CommonTree;
    .locals 0

    .line 4360
    iget-object p0, p0, Lorg/jf/smali/smaliParser$param_list_or_id_primitive_type_return;->tree:Lorg/antlr/runtime/tree/CommonTree;

    return-object p0
.end method
