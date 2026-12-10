.class public Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;
.super Ljava/lang/Object;
.source "ImmutableEncodedValueFactory.java"


# static fields
.field private static final CONVERTER:Lorg/jf/util/ImmutableConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/util/ImmutableConverter<",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 129
    new-instance v0, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;

    invoke-direct {v0}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static defaultValueForType(Ljava/lang/String;)Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 3

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x46

    if-eq v1, v2, :cond_5

    const/16 v2, 0x4c

    if-eq v1, v2, :cond_4

    const/16 v2, 0x53

    if-eq v1, v2, :cond_3

    const/16 v2, 0x49

    if-eq v1, v2, :cond_2

    const/16 v2, 0x4a

    if-eq v1, v2, :cond_1

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_0

    const/16 v2, 0x5b

    if-eq v1, v2, :cond_4

    packed-switch v1, :pswitch_data_0

    .line 111
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    const-string v1, "Unrecognized type: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 106
    :pswitch_0
    new-instance p0, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;-><init>(D)V

    return-object p0

    .line 98
    :pswitch_1
    new-instance p0, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;-><init>(C)V

    return-object p0

    .line 94
    :pswitch_2
    new-instance p0, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;-><init>(B)V

    return-object p0

    .line 92
    :cond_0
    sget-object p0, Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->FALSE_VALUE:Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    return-object p0

    .line 102
    :cond_1
    new-instance p0, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;-><init>(J)V

    return-object p0

    .line 100
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;-><init>(I)V

    return-object p0

    .line 96
    :cond_3
    new-instance p0, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;-><init>(S)V

    return-object p0

    .line 109
    :cond_4
    sget-object p0, Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;

    return-object p0

    .line 104
    :cond_5
    new-instance p0, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;-><init>(F)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
            ">;"
        }
    .end annotation

    .line 126
    sget-object v0, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    invoke-virtual {v0, p0}, Lorg/jf/util/ImmutableConverter;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;
    .locals 2

    .line 46
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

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

    const/4 p0, 0x0

    return-object p0

    .line 78
    :pswitch_0
    check-cast p0, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->of(Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    move-result-object p0

    return-object p0

    .line 76
    :pswitch_1
    sget-object p0, Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lorg/jf/dexlib2/immutable/value/ImmutableNullEncodedValue;

    return-object p0

    .line 74
    :pswitch_2
    check-cast p0, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;->of(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableAnnotationEncodedValue;

    move-result-object p0

    return-object p0

    .line 72
    :pswitch_3
    check-cast p0, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;->of(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableArrayEncodedValue;

    move-result-object p0

    return-object p0

    .line 70
    :pswitch_4
    check-cast p0, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;->of(Lorg/jf/dexlib2/iface/value/EnumEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;

    move-result-object p0

    return-object p0

    .line 68
    :pswitch_5
    check-cast p0, Lorg/jf/dexlib2/iface/value/MethodEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;->of(Lorg/jf/dexlib2/iface/value/MethodEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableMethodEncodedValue;

    move-result-object p0

    return-object p0

    .line 66
    :pswitch_6
    check-cast p0, Lorg/jf/dexlib2/iface/value/FieldEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;->of(Lorg/jf/dexlib2/iface/value/FieldEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableFieldEncodedValue;

    move-result-object p0

    return-object p0

    .line 64
    :pswitch_7
    check-cast p0, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;->of(Lorg/jf/dexlib2/iface/value/TypeEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableTypeEncodedValue;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_8
    check-cast p0, Lorg/jf/dexlib2/iface/value/StringEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;->of(Lorg/jf/dexlib2/iface/value/StringEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;

    move-result-object p0

    return-object p0

    .line 80
    :pswitch_9
    check-cast p0, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;->of(Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableMethodHandleEncodedValue;

    move-result-object p0

    return-object p0

    .line 82
    :pswitch_a
    check-cast p0, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;->of(Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;

    move-result-object p0

    return-object p0

    .line 60
    :cond_0
    check-cast p0, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;->of(Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableDoubleEncodedValue;

    move-result-object p0

    return-object p0

    .line 58
    :cond_1
    check-cast p0, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;->of(Lorg/jf/dexlib2/iface/value/FloatEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableFloatEncodedValue;

    move-result-object p0

    return-object p0

    .line 54
    :cond_2
    check-cast p0, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;->of(Lorg/jf/dexlib2/iface/value/IntEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableIntEncodedValue;

    move-result-object p0

    return-object p0

    .line 52
    :cond_3
    check-cast p0, Lorg/jf/dexlib2/iface/value/CharEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;->of(Lorg/jf/dexlib2/iface/value/CharEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableCharEncodedValue;

    move-result-object p0

    return-object p0

    .line 50
    :cond_4
    check-cast p0, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;->of(Lorg/jf/dexlib2/iface/value/ShortEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableShortEncodedValue;

    move-result-object p0

    return-object p0

    .line 56
    :cond_5
    check-cast p0, Lorg/jf/dexlib2/iface/value/LongEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;->of(Lorg/jf/dexlib2/iface/value/LongEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableLongEncodedValue;

    move-result-object p0

    return-object p0

    .line 48
    :cond_6
    check-cast p0, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;->of(Lorg/jf/dexlib2/iface/value/ByteEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableByteEncodedValue;

    move-result-object p0

    return-object p0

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

.method public static ofNullable(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 120
    :cond_0
    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->of(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object p0

    return-object p0
.end method
