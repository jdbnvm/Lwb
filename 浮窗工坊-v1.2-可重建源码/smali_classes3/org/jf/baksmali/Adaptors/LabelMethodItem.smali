.class public Lorg/jf/baksmali/Adaptors/LabelMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;
.source "LabelMethodItem.java"


# instance fields
.field private final labelPrefix:Ljava/lang/String;

.field private labelSequence:I

.field private final options:Lorg/jf/baksmali/BaksmaliOptions;


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/BaksmaliOptions;ILjava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0, p2}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    .line 44
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->options:Lorg/jf/baksmali/BaksmaliOptions;

    .line 45
    iput-object p3, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelPrefix:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 37
    check-cast p1, Lorg/jf/baksmali/Adaptors/MethodItem;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->compareTo(Lorg/jf/baksmali/Adaptors/MethodItem;)I

    move-result p0

    return p0
.end method

.method public compareTo(Lorg/jf/baksmali/Adaptors/MethodItem;)I
    .locals 2

    .line 53
    invoke-super {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodItem;->compareTo(Lorg/jf/baksmali/Adaptors/MethodItem;)I

    move-result v0

    if-nez v0, :cond_0

    .line 56
    instance-of v1, p1, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    if-eqz v1, :cond_0

    .line 57
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelPrefix:Ljava/lang/String;

    check-cast p1, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    iget-object p1, p1, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelPrefix:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 69
    instance-of v0, p1, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 72
    :cond_0
    check-cast p1, Lorg/jf/baksmali/Adaptors/MethodItem;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->compareTo(Lorg/jf/baksmali/Adaptors/MethodItem;)I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public getLabelAddress()I
    .locals 0

    .line 92
    invoke-virtual {p0}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->getCodeAddress()I

    move-result p0

    return p0
.end method

.method public getLabelPrefix()Ljava/lang/String;
    .locals 0

    .line 88
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelPrefix:Ljava/lang/String;

    return-object p0
.end method

.method public getLabelSequence()I
    .locals 0

    .line 96
    iget p0, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelSequence:I

    return p0
.end method

.method public getSortOrder()D
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public hashCode()I
    .locals 0

    .line 65
    invoke-virtual {p0}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->getCodeAddress()I

    move-result p0

    return p0
.end method

.method public setLabelSequence(I)V
    .locals 0

    .line 100
    iput p1, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelSequence:I

    return-void
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3a

    .line 77
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 78
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelPrefix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 79
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->sequentialLabels:Z

    if-eqz v0, :cond_0

    .line 80
    iget p0, p0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->labelSequence:I

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    goto :goto_0

    .line 82
    :cond_0
    invoke-virtual {p0}, Lorg/jf/baksmali/Adaptors/LabelMethodItem;->getLabelAddress()I

    move-result p0

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method
