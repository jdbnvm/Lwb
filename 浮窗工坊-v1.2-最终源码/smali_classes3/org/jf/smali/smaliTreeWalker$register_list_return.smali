.class public Lorg/jf/smali/smaliTreeWalker$register_list_return;
.super Lorg/antlr/runtime/tree/TreeRuleReturnScope;
.source "smaliTreeWalker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliTreeWalker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "register_list_return"
.end annotation


# instance fields
.field public registerCount:B

.field public registers:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4215
    invoke-direct {p0}, Lorg/antlr/runtime/tree/TreeRuleReturnScope;-><init>()V

    return-void
.end method
