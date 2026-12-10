.class public Lorg/jf/dexlib2/OpcodeVersion$VersionRange;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/OpcodeVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VersionRange"
.end annotation


# instance fields
.field private max:Ljava/lang/Integer;

.field private min:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->min:Ljava/lang/Integer;

    iput-object p2, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public contains(I)Z
    .locals 2

    iget-object v0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->min:Ljava/lang/Integer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge p1, v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-le p1, p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public getMax()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    return-object p0
.end method

.method public getMin()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->min:Ljava/lang/Integer;

    return-object p0
.end method

.method public isAll()Z
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->min:Ljava/lang/Integer;

    if-nez v0, :cond_0

    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 4

    iget-object v0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->min:Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v2, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    if-nez v2, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v3, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-le v0, p0, :cond_1

    return v2

    :cond_1
    return v1

    :cond_2
    if-nez v0, :cond_3

    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-gtz p0, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public setMax(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    return-void
.end method

.method public setMin(Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->min:Ljava/lang/Integer;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->min:Ljava/lang/Integer;

    if-nez v1, :cond_0

    const-string v1, "-\u221e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_0
    const-string v1, " .. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lorg/jf/dexlib2/OpcodeVersion$VersionRange;->max:Ljava/lang/Integer;

    if-nez p0, :cond_1

    const-string p0, "+\u221e"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_1
    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
