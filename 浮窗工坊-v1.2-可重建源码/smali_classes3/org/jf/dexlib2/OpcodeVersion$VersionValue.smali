.class public Lorg/jf/dexlib2/OpcodeVersion$VersionValue;
.super Ljava/lang/Object;
.source "OpcodeVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/OpcodeVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VersionValue"
.end annotation


# instance fields
.field public value:S

.field public final versionRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/OpcodeVersion$VersionRange;S)V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionValue;->versionRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    .line 169
    iput-short p2, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionValue;->value:S

    return-void
.end method


# virtual methods
.method public contains(I)Z
    .locals 0

    .line 172
    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionValue;->versionRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->contains(I)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionValue;->versionRange:Lorg/jf/dexlib2/OpcodeVersion$VersionRange;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionValue;->value:S

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
