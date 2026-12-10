.class public Lorg/jf/dexlib2/builder/debug/BuilderRestartLocal;
.super Lorg/jf/dexlib2/builder/BuilderDebugItem;
.source "BuilderRestartLocal.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/debug/RestartLocal;


# instance fields
.field private final register:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lorg/jf/dexlib2/builder/BuilderDebugItem;-><init>()V

    .line 44
    iput p1, p0, Lorg/jf/dexlib2/builder/debug/BuilderRestartLocal;->register:I

    return-void
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/4 p0, 0x6

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getRegister()I
    .locals 0

    .line 48
    iget p0, p0, Lorg/jf/dexlib2/builder/debug/BuilderRestartLocal;->register:I

    return p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
