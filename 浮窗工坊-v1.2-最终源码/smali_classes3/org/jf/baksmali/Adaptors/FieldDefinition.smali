.class public Lorg/jf/baksmali/Adaptors/FieldDefinition;
.super Ljava/lang/Object;
.source "FieldDefinition.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static writeAccessFlagsAndRestrictions(Lorg/jf/baksmali/formatter/BaksmaliWriter;ILjava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "I",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-static {p1}, Lorg/jf/dexlib2/AccessFlags;->getAccessFlagsForField(I)[Lorg/jf/dexlib2/AccessFlags;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-ge v1, v0, :cond_0

    aget-object v3, p1, v1

    .line 119
    invoke-virtual {v3}, Lorg/jf/dexlib2/AccessFlags;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 122
    :cond_0
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/dexlib2/HiddenApiRestriction;

    .line 123
    invoke-virtual {p2}, Lorg/jf/dexlib2/HiddenApiRestriction;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p0, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static writeResourceIdCommentIfRequired(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/value/EncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 99
    check-cast p1, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 101
    check-cast p1, Lorg/jf/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    long-to-int p1, v0

    .line 105
    :goto_0
    invoke-virtual {p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->getOptions()Lorg/jf/baksmali/BaksmaliOptions;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Lorg/jf/baksmali/BaksmaliOptions;->getCommentProvider()Lorg/jf/baksmali/CommentProvider;

    move-result-object v0

    .line 107
    invoke-virtual {v0, p1}, Lorg/jf/baksmali/CommentProvider;->getComment(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 111
    const-string v0, " # "

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Field;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 52
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getAccessFlags()I

    move-result v1

    if-eqz v0, :cond_2

    .line 55
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    .line 56
    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->FINAL:Lorg/jf/dexlib2/AccessFlags;

    .line 57
    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz p2, :cond_1

    .line 59
    invoke-static {v0}, Lorg/jf/dexlib2/util/EncodedValueUtils;->isDefaultValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 60
    const-string p2, "# The value of this static final field might be set in the static constructor\n"

    invoke-virtual {p0, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    move-object v0, p2

    .line 67
    :cond_1
    :goto_0
    sget-object p2, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {p2, v1}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result p2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    .line 70
    :goto_1
    const-string v1, ".field "

    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 71
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getAccessFlags()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lorg/jf/baksmali/Adaptors/FieldDefinition;->writeAccessFlagsAndRestrictions(Lorg/jf/baksmali/formatter/BaksmaliWriter;ILjava/util/Set;)V

    .line 72
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    const/16 v1, 0x3a

    .line 73
    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 74
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_3

    .line 77
    const-string v1, " = "

    invoke-virtual {p0, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    if-eqz p2, :cond_3

    .line 80
    invoke-static {p0, v0}, Lorg/jf/baksmali/Adaptors/FieldDefinition;->writeResourceIdCommentIfRequired(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/value/EncodedValue;)V

    :cond_3
    const/16 p2, 0xa

    .line 84
    invoke-virtual {p0, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 86
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getAnnotations()Ljava/util/Set;

    move-result-object p1

    .line 87
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p2

    if-lez p2, :cond_4

    const/4 p2, 0x4

    .line 88
    invoke-virtual {p0, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indent(I)V

    .line 90
    invoke-static {p0, p1}, Lorg/jf/baksmali/Adaptors/AnnotationFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Collection;)V

    .line 91
    invoke-virtual {p0, p2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->deindent(I)V

    .line 92
    const-string p1, ".end field\n"

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_4
    return-void
.end method
