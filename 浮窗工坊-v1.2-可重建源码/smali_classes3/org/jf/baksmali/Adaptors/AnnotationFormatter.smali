.class public Lorg/jf/baksmali/Adaptors/AnnotationFormatter;
.super Ljava/lang/Object;
.source "AnnotationFormatter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/Annotation;

    if-nez v0, :cond_0

    const/16 v0, 0xa

    .line 47
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 51
    :cond_0
    invoke-static {p0, v1}, Lorg/jf/baksmali/Adaptors/AnnotationFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Annotation;)V

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Annotation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    const-string v0, ".annotation "

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 58
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Annotation;->getVisibility()I

    move-result v0

    invoke-static {v0}, Lorg/jf/dexlib2/AnnotationVisibility;->getVisibility(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/16 v0, 0x20

    .line 59
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 60
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/16 v0, 0xa

    .line 61
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 63
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Annotation;->getElements()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeAnnotationElements(Ljava/util/Collection;)V

    .line 65
    const-string p1, ".end annotation\n"

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    return-void
.end method
