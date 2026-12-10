.class public Lorg/jf/dexlib2/OpcodeVersion;
.super Ljava/lang/Object;
.source "OpcodeVersion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/OpcodeVersion$VersionValue;,
        Lorg/jf/dexlib2/OpcodeVersion$VersionRangeMap;,
        Lorg/jf/dexlib2/OpcodeVersion$VersionRange;,
        Lorg/jf/dexlib2/OpcodeVersion$VersionConstraint;
    }
.end annotation


# static fields
.field public static final ALL:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

.field public static final NONE:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 37
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$1;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/jf/dexlib2/OpcodeVersion$1;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    sput-object v0, Lorg/jf/dexlib2/OpcodeVersion;->ALL:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    .line 56
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$2;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/jf/dexlib2/OpcodeVersion$2;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    sput-object v0, Lorg/jf/dexlib2/OpcodeVersion;->NONE:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static atLeast(I)Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
    .locals 2

    .line 35
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static atMost(I)Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
    .locals 2

    .line 20
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    const/4 v1, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static closed(II)Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
    .locals 1

    .line 29
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static closedOpen(II)Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
    .locals 1

    .line 26
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    add-int/lit8 p1, p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static open(II)Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
    .locals 1

    .line 32
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    add-int/lit8 p1, p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static openClosed(II)Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
    .locals 1

    .line 23
    new-instance v0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method
