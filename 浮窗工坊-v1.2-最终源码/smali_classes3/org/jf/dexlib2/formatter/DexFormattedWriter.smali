.class public Lorg/jf/dexlib2/formatter/DexFormattedWriter;
.super Ljava/io/Writer;
.source "DexFormattedWriter.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected final writer:Ljava/io/Writer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 52
    iput-object p1, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    return-void
.end method


# virtual methods
.method public append(C)Ljava/io/Writer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 433
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/io/Writer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->append(C)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1, p2, p3}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 453
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/io/Writer;->close()V

    return-void
.end method

.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 448
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method public write(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 423
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write([C)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 413
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write([C)V

    return-void
.end method

.method public write([CII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

.method protected writeAnnotation(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "Annotation["

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 351
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 353
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p1

    .line 354
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/AnnotationElement;

    .line 355
    iget-object v1, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 356
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 357
    iget-object v1, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(I)V

    .line 358
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/AnnotationElement;->getValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    goto :goto_0

    .line 361
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 p1, 0x5d

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method protected writeArray(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "Array["

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 371
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/value/EncodedValue;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    .line 375
    :cond_0
    iget-object v2, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 377
    :goto_1
    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    goto :goto_0

    .line 380
    :cond_1
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 p1, 0x5d

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method public writeCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 139
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 140
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 142
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)V

    .line 144
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/value/EncodedValue;

    .line 145
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0, v2}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    goto :goto_0

    .line 148
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, ")@"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 149
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v0

    .line 150
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 153
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 151
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The linker method handle for a call site must be of type invoke-static"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected writeClass(Ljava/lang/CharSequence;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    const/4 v0, 0x1

    move v1, v0

    move v2, v1

    .line 201
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/16 v4, 0x3b

    const-string v5, "Invalid type string: %s"

    if-ge v1, v3, :cond_4

    .line 202
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v6, 0x2f

    if-ne v3, v6, :cond_1

    if-eq v1, v2, :cond_0

    .line 210
    invoke-interface {p1, v2, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 211
    iget-object v2, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v2, v1, 0x1

    goto :goto_1

    .line 206
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 207
    invoke-static {v5, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    if-ne v3, v4, :cond_3

    if-eq v1, v2, :cond_2

    .line 219
    invoke-interface {p1, v2, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 220
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(I)V

    goto :goto_2

    .line 215
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 216
    invoke-static {v5, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 225
    :cond_4
    :goto_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p0

    sub-int/2addr p0, v0

    if-ne v1, p0, :cond_5

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    if-ne p0, v4, :cond_5

    return-void

    .line 226
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 227
    invoke-static {v5, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    const-string v1, "0x%x"

    if-eqz v0, :cond_6

    const/4 v2, 0x6

    if-eq v0, v2, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/16 v1, 0x10

    if-eq v0, v1, :cond_1

    const/16 v1, 0x11

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    .line 342
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown encoded value type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 283
    :pswitch_0
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 339
    :pswitch_1
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string p1, "null"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 312
    :pswitch_2
    check-cast p1, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeAnnotation(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)V

    return-void

    .line 315
    :pswitch_3
    check-cast p1, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeArray(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)V

    return-void

    .line 324
    :pswitch_4
    check-cast p1, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 327
    :pswitch_5
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 321
    :pswitch_6
    check-cast p1, Lorg/jf/dexlib2/iface/value/FieldEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/FieldEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 330
    :pswitch_7
    check-cast p1, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void

    .line 318
    :pswitch_8
    check-cast p1, Lorg/jf/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    return-void

    .line 336
    :pswitch_9
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 333
    :pswitch_a
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)V

    return-void

    .line 309
    :cond_0
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 306
    :cond_1
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 298
    :cond_2
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    .line 299
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 298
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 290
    :cond_3
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/CharEncodedValue;

    .line 291
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 290
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 294
    :cond_4
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;

    .line 295
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 294
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 302
    :cond_5
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/LongEncodedValue;

    .line 303
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 302
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 286
    :cond_6
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;

    .line 287
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;->getValue()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 286
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 103
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 105
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 60
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 61
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 63
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 64
    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 66
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 67
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v1

    invoke-static {v1}, Lorg/jf/dexlib2/MethodHandleType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 124
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 126
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    .line 127
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-eqz v0, :cond_0

    .line 128
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 130
    :cond_0
    check-cast p1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void
.end method

.method public writeMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 90
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 91
    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 94
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeQuotedString(Ljava/lang/CharSequence;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 249
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 250
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_6

    .line 251
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x20

    const/16 v4, 0x7f

    if-lt v2, v3, :cond_2

    if-ge v2, v4, :cond_2

    const/16 v3, 0x27

    const/16 v4, 0x5c

    if-eq v2, v3, :cond_0

    if-eq v2, v1, :cond_0

    if-ne v2, v4, :cond_1

    .line 255
    :cond_0
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 257
    :cond_1
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(I)V

    goto :goto_1

    :cond_2
    if-gt v2, v4, :cond_5

    const/16 v3, 0x9

    if-eq v2, v3, :cond_4

    const/16 v3, 0xa

    if-eq v2, v3, :cond_3

    const/16 v3, 0xd

    if-ne v2, v3, :cond_5

    .line 262
    iget-object v2, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, "\\r"

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 261
    :cond_3
    iget-object v2, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, "\\n"

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 263
    :cond_4
    iget-object v2, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, "\\t"

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 267
    :cond_5
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v4, "\\u"

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 268
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v4, v2, 0xc

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 269
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v4, v2, 0x8

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 270
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v4, v2, 0x4

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 271
    iget-object v3, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    and-int/lit8 v2, v2, 0xf

    invoke-static {v2, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v2

    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(I)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 274
    :cond_6
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method public writeReference(Lorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/StringReference;

    if-eqz v0, :cond_0

    .line 388
    check-cast p1, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    return-void

    .line 389
    :cond_0
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    if-eqz v0, :cond_1

    .line 390
    check-cast p1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void

    .line 391
    :cond_1
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    if-eqz v0, :cond_2

    .line 392
    check-cast p1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 393
    :cond_2
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-eqz v0, :cond_3

    .line 394
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 395
    :cond_3
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    if-eqz v0, :cond_4

    .line 396
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)V

    return-void

    .line 397
    :cond_4
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    if-eqz v0, :cond_5

    .line 398
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 399
    :cond_5
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    if-eqz v0, :cond_6

    .line 400
    check-cast p1, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)V

    return-void

    .line 402
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Not a known reference type: %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeShortFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 115
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 116
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeShortMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 77
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 78
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 79
    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 81
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 82
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected writeSimpleName(Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    return-void
.end method

.method public writeType(Ljava/lang/CharSequence;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 160
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-string v2, "Invalid type string: %s"

    if-ge v0, v1, :cond_4

    .line 161
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v3, 0x4c

    if-ne v1, v3, :cond_0

    .line 163
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-interface {p1, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeClass(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const/16 v3, 0x5b

    if-ne v1, v3, :cond_1

    .line 166
    iget-object v2, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v2, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/16 v3, 0x5a

    if-eq v1, v3, :cond_2

    const/16 v3, 0x42

    if-eq v1, v3, :cond_2

    const/16 v3, 0x53

    if-eq v1, v3, :cond_2

    const/16 v3, 0x43

    if-eq v1, v3, :cond_2

    const/16 v3, 0x49

    if-eq v1, v3, :cond_2

    const/16 v3, 0x4a

    if-eq v1, v3, :cond_2

    const/16 v3, 0x46

    if-eq v1, v3, :cond_2

    const/16 v3, 0x44

    if-eq v1, v3, :cond_2

    const/16 v3, 0x56

    if-eq v1, v3, :cond_2

    .line 184
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 185
    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 176
    :cond_2
    iget-object p0, p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    .line 178
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-ne v0, p0, :cond_3

    return-void

    .line 179
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 180
    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 190
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 191
    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
