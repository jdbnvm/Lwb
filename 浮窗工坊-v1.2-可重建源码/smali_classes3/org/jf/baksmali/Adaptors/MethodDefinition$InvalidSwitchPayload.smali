.class public Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;
.super Lorg/jf/util/ExceptionWithContext;
.source "MethodDefinition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/MethodDefinition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InvalidSwitchPayload"
.end annotation


# instance fields
.field private final payloadOffset:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    .line 690
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "No switch payload at offset: %d"

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 691
    iput p1, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;->payloadOffset:I

    return-void
.end method


# virtual methods
.method public getPayloadOffset()I
    .locals 0

    .line 695
    iget p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$InvalidSwitchPayload;->payloadOffset:I

    return p0
.end method
