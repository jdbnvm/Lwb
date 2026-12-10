.class public Lorg/jf/baksmali/Adaptors/RegisterFormatter;
.super Ljava/lang/Object;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public final options:Lorg/jf/baksmali/BaksmaliOptions;

.field public final parameterRegisterCount:I

.field public final registerCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lorg/jf/baksmali/BaksmaliOptions;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iput p2, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->registerCount:I

    iput p3, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->parameterRegisterCount:I

    return-void
.end method


# virtual methods
.method public writeRegisterRange(Lorg/jf/baksmali/formatter/BaksmaliWriter;II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->parameterRegisters:Z

    const/16 v1, 0x7d

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->registerCount:I

    iget v2, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->parameterRegisterCount:I

    sub-int/2addr v0, v2

    if-lt p2, v0, :cond_0

    const-string v0, "{p"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget v0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->registerCount:I

    iget v2, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->parameterRegisterCount:I

    sub-int/2addr v0, v2

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    const-string p2, " .. p"

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    iget p2, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->registerCount:I

    iget p0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->parameterRegisterCount:I

    sub-int/2addr p2, p0

    sub-int/2addr p3, p2

    invoke-virtual {p1, p3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    return-void

    :cond_0
    const-string p0, "{v"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    const-string p0, " .. v"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    return-void
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->options:Lorg/jf/baksmali/BaksmaliOptions;

    iget-boolean v0, v0, Lorg/jf/baksmali/BaksmaliOptions;->parameterRegisters:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->registerCount:I

    iget v1, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->parameterRegisterCount:I

    sub-int/2addr v0, v1

    if-lt p2, v0, :cond_0

    const/16 v0, 0x70

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    iget v0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->registerCount:I

    iget p0, p0, Lorg/jf/baksmali/Adaptors/RegisterFormatter;->parameterRegisterCount:I

    sub-int/2addr v0, p0

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    return-void

    :cond_0
    const/16 p0, 0x76

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    invoke-virtual {p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    return-void
.end method
