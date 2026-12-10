.class public Lorg/jf/smali/smaliTreeWalker$field_reference_return;
.super Lorg/antlr/runtime/tree/TreeRuleReturnScope;
.source "smaliTreeWalker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliTreeWalker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "field_reference_return"
.end annotation


# instance fields
.field public fieldReference:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3044
    invoke-direct {p0}, Lorg/antlr/runtime/tree/TreeRuleReturnScope;-><init>()V

    return-void
.end method
