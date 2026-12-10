.class public Lorg/jf/smali/smaliTreeWalker$registers_directive_return;
.super Lorg/antlr/runtime/tree/TreeRuleReturnScope;
.source "smaliTreeWalker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliTreeWalker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "registers_directive_return"
.end annotation


# instance fields
.field public isLocalsDirective:Z

.field public registers:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3112
    invoke-direct {p0}, Lorg/antlr/runtime/tree/TreeRuleReturnScope;-><init>()V

    return-void
.end method
