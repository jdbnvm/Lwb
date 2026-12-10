.class Lorg/jf/dexlib2/OpcodeVersion$2;
.super Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
.source "OpcodeVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/OpcodeVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method


# virtual methods
.method public contains(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setMax(Ljava/lang/Integer;)V
    .locals 0

    return-void
.end method

.method public setMin(Ljava/lang/Integer;)V
    .locals 0

    return-void
.end method
