.class public Lorg/jf/smali/smaliTreeWalker$method_name_and_prototype_return;
.super Lorg/antlr/runtime/tree/TreeRuleReturnScope;
.source "smaliTreeWalker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliTreeWalker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "method_name_and_prototype_return"
.end annotation


# instance fields
.field public name:Ljava/lang/String;

.field public parameters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/smali/SmaliMethodParameter;",
            ">;"
        }
    .end annotation
.end field

.field public returnType:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2484
    invoke-direct {p0}, Lorg/antlr/runtime/tree/TreeRuleReturnScope;-><init>()V

    return-void
.end method
