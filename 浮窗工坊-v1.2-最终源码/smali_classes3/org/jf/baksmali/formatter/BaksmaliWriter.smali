.class public Lorg/jf/baksmali/formatter/BaksmaliWriter;
.super Lorg/jf/dexlib2/formatter/DexFormattedWriter;
.source "BaksmaliWriter.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected final buffer:[C

.field private final classContext:Ljava/lang/String;

.field private options:Lorg/jf/baksmali/BaksmaliOptions;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;Ljava/lang/String;)V
    .locals 1

    .line 87
    instance-of v0, p1, Lorg/jf/util/IndentingWriter;

    if-nez v0, :cond_0

    new-instance v0, Lorg/jf/util/IndentingWriter;

    invoke-direct {v0, p1}, Lorg/jf/util/IndentingWriter;-><init>(Ljava/io/Writer;)V

    move-object p1, v0

    :cond_0
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;-><init>(Ljava/io/Writer;)V

    const/16 p1, 0x18

    .line 64
    new-array p1, p1, [C

    iput-object p1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->buffer:[C

    .line 88
    iput-object p2, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->classContext:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public deindent(I)V
    .locals 0

    .line 473
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    check-cast p0, Lorg/jf/util/IndentingWriter;

    invoke-virtual {p0, p1}, Lorg/jf/util/IndentingWriter;->deindent(I)V

    return-void
.end method

.method public getLineNumber()I
    .locals 0

    .line 469
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    check-cast p0, Lorg/jf/util/IndentingWriter;

    invoke-virtual {p0}, Lorg/jf/util/IndentingWriter;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getOptions()Lorg/jf/baksmali/BaksmaliOptions;
    .locals 0

    .line 73
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->options:Lorg/jf/baksmali/BaksmaliOptions;

    return-object p0
.end method

.method public indent(I)V
    .locals 0

    .line 466
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    check-cast p0, Lorg/jf/util/IndentingWriter;

    invoke-virtual {p0, p1}, Lorg/jf/util/IndentingWriter;->indent(I)V

    return-void
.end method

.method public indentingWriter()Lorg/jf/util/IndentingWriter;
    .locals 0

    .line 382
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    check-cast p0, Lorg/jf/util/IndentingWriter;

    return-object p0
.end method

.method public setOptions(Lorg/jf/baksmali/BaksmaliOptions;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->options:Lorg/jf/baksmali/BaksmaliOptions;

    return-void
.end method

.method protected writeAnnotation(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string v1, ".subannotation "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 314
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 315
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 317
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeAnnotationElements(Ljava/util/Collection;)V

    .line 319
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string p1, ".end subannotation"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeAnnotationElements(Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lorg/jf/dexlib2/iface/AnnotationElement;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 324
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    .line 325
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/AnnotationElement;

    .line 326
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 327
    iget-object v2, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string v3, " = "

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 328
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/AnnotationElement;->getValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    .line 329
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(I)V

    goto :goto_0

    .line 331
    :cond_0
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    return-void
.end method

.method protected writeArray(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 338
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 339
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    .line 340
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    .line 345
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    if-nez v0, :cond_0

    const/16 p0, 0x7d

    .line 341
    invoke-virtual {v1, p0}, Ljava/io/Writer;->write(I)V

    return-void

    :cond_0
    const/16 v0, 0xa

    .line 345
    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(I)V

    const/4 v0, 0x4

    .line 346
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    .line 348
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/value/EncodedValue;

    if-nez v1, :cond_1

    .line 350
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string v3, ",\n"

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 354
    :cond_1
    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    const/4 v1, 0x0

    goto :goto_0

    .line 356
    :cond_2
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    .line 357
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string p1, "\n}"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method protected writeBooleanEncodedValue(Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 244
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 363
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 364
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    .line 365
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 366
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)V

    .line 368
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

    .line 369
    iget-object v3, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 370
    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    goto :goto_0

    .line 373
    :cond_0
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string v1, ")@"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 374
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v0

    .line 375
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 378
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 376
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The linker method handle for a call site must be of type invoke-static"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected writeCharEncodedValue(Lorg/jf/dexlib2/iface/value/CharEncodedValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 263
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p1

    const/16 v0, 0x20

    const/16 v1, 0x7f

    const/16 v2, 0x27

    if-lt p1, v0, :cond_2

    if-ge p1, v1, :cond_2

    .line 265
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(I)V

    const/16 v0, 0x5c

    if-eq p1, v2, :cond_0

    const/16 v1, 0x22

    if-eq p1, v1, :cond_0

    if-ne p1, v0, :cond_1

    .line 267
    :cond_0
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(I)V

    .line 269
    :cond_1
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    .line 270
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(I)V

    return-void

    :cond_2
    if-gt p1, v1, :cond_5

    const/16 v0, 0x9

    if-eq p1, v0, :cond_4

    const/16 v0, 0xa

    if-eq p1, v0, :cond_3

    const/16 v0, 0xd

    if-ne p1, v0, :cond_5

    .line 278
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string p1, "\'\\r\'"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 275
    :cond_3
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string p1, "\'\\n\'"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 281
    :cond_4
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string p1, "\'\\t\'"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 286
    :cond_5
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(I)V

    .line 287
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string v1, "\\u"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 288
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v1, p1, 0xc

    const/16 v3, 0x10

    invoke-static {v1, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 289
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v1, p1, 0x8

    and-int/lit8 v1, v1, 0xf

    invoke-static {v1, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 290
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v1, p1, 0x4

    and-int/lit8 v1, v1, 0xf

    invoke-static {v1, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 291
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    and-int/lit8 p1, p1, 0xf

    invoke-static {p1, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V

    .line 292
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method protected writeClass(Ljava/lang/CharSequence;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(I)V

    const/4 v0, 0x1

    move v2, v0

    move v3, v2

    move v4, v1

    .line 118
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/16 v6, 0x3b

    const-string v7, "Invalid type string: %s"

    if-ge v2, v5, :cond_5

    .line 119
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    .line 121
    invoke-static {v5}, Ljava/lang/Character;->getType(C)I

    move-result v8

    const/16 v9, 0xc

    if-ne v8, v9, :cond_0

    move v4, v0

    goto :goto_1

    :cond_0
    const/16 v8, 0x2f

    if-ne v5, v8, :cond_2

    if-eq v2, v3, :cond_1

    .line 129
    invoke-interface {p1, v3, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {p0, v3, v4}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSimpleName(Ljava/lang/CharSequence;Z)V

    .line 130
    iget-object v3, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v3, v2, 0x1

    move v4, v1

    goto :goto_1

    .line 125
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 126
    invoke-static {v7, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    if-ne v5, v6, :cond_4

    if-eq v2, v3, :cond_3

    .line 139
    invoke-interface {p1, v3, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p0, v1, v4}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSimpleName(Ljava/lang/CharSequence;Z)V

    .line 140
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    goto :goto_2

    .line 135
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 136
    invoke-static {v7, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 145
    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p0

    sub-int/2addr p0, v0

    if-ne v2, p0, :cond_6

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    if-ne p0, v6, :cond_6

    return-void

    .line 146
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 147
    invoke-static {v7, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected writeDoubleEncodedValue(Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    if-eqz v0, :cond_6

    const/4 v1, 0x6

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/16 v1, 0x10

    if-eq v0, v1, :cond_1

    const/16 v1, 0x11

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    .line 239
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown encoded value type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 185
    :pswitch_0
    check-cast p1, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeBooleanEncodedValue(Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;)V

    return-void

    .line 236
    :pswitch_1
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string p1, "null"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 209
    :pswitch_2
    check-cast p1, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeAnnotation(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)V

    return-void

    .line 212
    :pswitch_3
    check-cast p1, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeArray(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)V

    return-void

    .line 221
    :pswitch_4
    check-cast p1, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeEnum(Lorg/jf/dexlib2/iface/value/EnumEncodedValue;)V

    return-void

    .line 224
    :pswitch_5
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 218
    :pswitch_6
    check-cast p1, Lorg/jf/dexlib2/iface/value/FieldEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/FieldEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 227
    :pswitch_7
    check-cast p1, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void

    .line 215
    :pswitch_8
    check-cast p1, Lorg/jf/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    return-void

    .line 233
    :pswitch_9
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 230
    :pswitch_a
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)V

    return-void

    .line 206
    :cond_0
    check-cast p1, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeDoubleEncodedValue(Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;)V

    return-void

    .line 203
    :cond_1
    check-cast p1, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeFloatEncodedValue(Lorg/jf/dexlib2/iface/value/FloatEncodedValue;)V

    return-void

    .line 197
    :cond_2
    check-cast p1, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    int-to-long v0, p1

    const/4 p1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeIntegralValue(JLjava/lang/Character;)V

    return-void

    .line 191
    :cond_3
    check-cast p1, Lorg/jf/dexlib2/iface/value/CharEncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeCharEncodedValue(Lorg/jf/dexlib2/iface/value/CharEncodedValue;)V

    return-void

    .line 194
    :cond_4
    check-cast p1, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p1

    int-to-long v0, p1

    const/16 p1, 0x73

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeIntegralValue(JLjava/lang/Character;)V

    return-void

    .line 200
    :cond_5
    check-cast p1, Lorg/jf/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    const/16 p1, 0x4c

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeIntegralValue(JLjava/lang/Character;)V

    return-void

    .line 188
    :cond_6
    check-cast p1, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;->getValue()B

    move-result p1

    int-to-long v0, p1

    const/16 p1, 0x74

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeIntegralValue(JLjava/lang/Character;)V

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

.method protected writeEnum(Lorg/jf/dexlib2/iface/value/EnumEncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 305
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const-string v1, ".enum "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 306
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void
.end method

.method public writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->classContext:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeShortFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 105
    :cond_0
    invoke-super {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void
.end method

.method protected writeFloatEncodedValue(Lorg/jf/dexlib2/iface/value/FloatEncodedValue;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 297
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const/16 p1, 0x66

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method protected writeIntegralValue(JLjava/lang/Character;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    .line 252
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    if-gez v0, :cond_0

    .line 249
    const-string v0, "-0x"

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    neg-long p1, p1

    .line 250
    invoke-virtual {p0, p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    goto :goto_0

    .line 252
    :cond_0
    const-string v0, "0x"

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 253
    invoke-virtual {p0, p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    :goto_0
    if-eqz p3, :cond_1

    .line 256
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p3}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    :cond_1
    return-void
.end method

.method public writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->classContext:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeShortMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 96
    :cond_0
    invoke-super {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void
.end method

.method public writeSignedIntAsDec(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gez p1, :cond_0

    const/16 v0, 0x2d

    .line 426
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_0
    const/16 v0, 0xf

    .line 430
    :goto_0
    rem-int/lit8 v1, p1, 0xa

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 431
    iget-object v2, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->buffer:[C

    add-int/lit8 v3, v0, -0x1

    add-int/lit8 v1, v1, 0x30

    int-to-char v1, v1

    aput-char v1, v2, v0

    .line 433
    div-int/lit8 p1, p1, 0xa

    if-nez p1, :cond_1

    rsub-int/lit8 p1, v0, 0x10

    .line 438
    invoke-virtual {p0, v2, v0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write([CII)V

    return-void

    :cond_1
    move v0, v3

    goto :goto_0
.end method

.method public writeSignedIntOrLongTo(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    .line 457
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    const/16 v2, 0x4c

    if-gez v0, :cond_0

    .line 451
    const-string v0, "-0x"

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    neg-long v0, p1

    .line 452
    invoke-virtual {p0, v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    const-wide/32 v0, -0x80000000

    cmp-long p1, p1, v0

    if-gez p1, :cond_1

    .line 454
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(I)V

    return-void

    .line 457
    :cond_0
    const-string v0, "0x"

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 458
    invoke-virtual {p0, p1, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeUnsignedLongAsHex(J)V

    const-wide/32 v0, 0x7fffffff

    cmp-long p1, p1, v0

    if-lez p1, :cond_1

    .line 460
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(I)V

    :cond_1
    return-void
.end method

.method public writeSignedLongAsDec(J)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const/16 v2, 0x2d

    .line 407
    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_0
    const/16 v2, 0x17

    :goto_0
    const-wide/16 v3, 0xa

    .line 411
    rem-long v5, p1, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    .line 412
    iget-object v7, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->buffer:[C

    add-int/lit8 v8, v2, -0x1

    const-wide/16 v9, 0x30

    add-long/2addr v5, v9

    long-to-int v5, v5

    int-to-char v5, v5

    aput-char v5, v7, v2

    .line 414
    div-long/2addr p1, v3

    cmp-long v3, p1, v0

    if-nez v3, :cond_1

    rsub-int/lit8 p1, v2, 0x18

    .line 419
    invoke-virtual {p0, v7, v2, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write([CII)V

    return-void

    :cond_1
    move v2, v8

    goto :goto_0
.end method

.method public writeSimpleName(Ljava/lang/CharSequence;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 154
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 155
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->getType(C)I

    move-result v2

    const/16 v3, 0xc

    if-ne v2, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 160
    :cond_1
    :goto_1
    invoke-virtual {p0, p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSimpleName(Ljava/lang/CharSequence;Z)V

    return-void
.end method

.method public writeSimpleName(Ljava/lang/CharSequence;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x60

    if-eqz p2, :cond_0

    .line 174
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(I)V

    .line 176
    :cond_0
    iget-object v1, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v1, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    if-eqz p2, :cond_1

    .line 178
    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(I)V

    :cond_1
    return-void
.end method

.method public writeUnsignedIntAsDec(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gez p1, :cond_0

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 443
    invoke-virtual {p0, v0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedLongAsDec(J)V

    return-void

    .line 445
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSignedIntAsDec(I)V

    return-void
.end method

.method public writeUnsignedLongAsHex(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x17

    :cond_0
    const-wide/16 v1, 0xf

    and-long/2addr v1, p1

    long-to-int v1, v1

    .line 392
    iget-object v2, p0, Lorg/jf/baksmali/formatter/BaksmaliWriter;->buffer:[C

    const/16 v3, 0xa

    if-ge v1, v3, :cond_1

    add-int/lit8 v3, v0, -0x1

    add-int/lit8 v1, v1, 0x30

    int-to-char v1, v1

    .line 390
    aput-char v1, v2, v0

    goto :goto_0

    :cond_1
    add-int/lit8 v3, v0, -0x1

    add-int/lit8 v1, v1, 0x57

    int-to-char v1, v1

    .line 392
    aput-char v1, v2, v0

    :goto_0
    move v0, v3

    const/4 v1, 0x4

    ushr-long/2addr p1, v1

    const-wide/16 v3, 0x0

    cmp-long v1, p1, v3

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    rsub-int/lit8 p1, v0, 0x18

    .line 400
    invoke-virtual {p0, v2, v0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write([CII)V

    return-void
.end method
