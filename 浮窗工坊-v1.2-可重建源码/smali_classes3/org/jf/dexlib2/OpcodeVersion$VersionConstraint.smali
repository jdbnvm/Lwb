.class public Lorg/jf/dexlib2/OpcodeVersion$VersionConstraint;
.super Ljava/lang/Object;
.source "OpcodeVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/OpcodeVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VersionConstraint"
.end annotation


# instance fields
.field public final apiRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

.field public final artVersionRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

.field public final opcodeValue:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/OpcodeVersion$VersionRange;Lorg/jf/dexlib2/OpcodeVersion$VersionRange;I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionConstraint;->apiRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    .line 14
    iput-object p2, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionConstraint;->artVersionRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    .line 15
    iput p3, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionConstraint;->opcodeValue:I

    return-void
.end method
