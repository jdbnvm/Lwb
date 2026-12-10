.class public Lorg/jf/smali/smaliTreeWalker$method_scope;
.super Ljava/lang/Object;
.source "smaliTreeWalker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliTreeWalker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "method_scope"
.end annotation


# instance fields
.field isStatic:Z

.field methodBuilder:Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

.field methodParameterRegisters:I

.field totalMethodRegisters:I


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 2224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
