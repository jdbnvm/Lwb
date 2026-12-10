.class public Lorg/jf/dexlib2/OpcodeVersion$VersionRangeMap;
.super Ljava/lang/Object;
.source "OpcodeVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/OpcodeVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VersionRangeMap"
.end annotation


# instance fields
.field private final versionValues:[Lorg/jf/dexlib2/OpcodeVersion$VersionValue;


# direct methods
.method public constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/jf/dexlib2/OpcodeVersion$VersionValue;",
            ">;)V"
        }
    .end annotation

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 145
    new-array v0, v0, [Lorg/jf/dexlib2/OpcodeVersion$VersionValue;

    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/jf/dexlib2/OpcodeVersion$VersionValue;

    iput-object p1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRangeMap;->versionValues:[Lorg/jf/dexlib2/OpcodeVersion$VersionValue;

    return-void
.end method

.method public constructor <init>([Lorg/jf/dexlib2/OpcodeVersion$VersionValue;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    iput-object p1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRangeMap;->versionValues:[Lorg/jf/dexlib2/OpcodeVersion$VersionValue;

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Short;
    .locals 0

    .line 148
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/OpcodeVersion$VersionRangeMap;->getVersionValue(I)Lorg/jf/dexlib2/OpcodeVersion$VersionValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 150
    iget-short p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionValue;->value:S

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getVersionValue(I)Lorg/jf/dexlib2/OpcodeVersion$VersionValue;
    .locals 4

    .line 155
    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRangeMap;->versionValues:[Lorg/jf/dexlib2/OpcodeVersion$VersionValue;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 156
    invoke-virtual {v2, p1}, Lorg/jf/dexlib2/OpcodeVersion$VersionValue;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
