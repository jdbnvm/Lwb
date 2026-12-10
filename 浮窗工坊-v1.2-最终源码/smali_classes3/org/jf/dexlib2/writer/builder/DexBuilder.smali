.class public Lorg/jf/dexlib2/writer/builder/DexBuilder;
.super Lorg/jf/dexlib2/writer/DexWriter;
.source "DexBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/writer/builder/DexBuilder$DexBuilderSectionProvider;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/writer/DexWriter<",
        "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
        "Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;",
        "Lorg/jf/dexlib2/writer/builder/BuilderAnnotation;",
        "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
        "Lorg/jf/dexlib2/writer/builder/BuilderField;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
        "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
        "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
        "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;",
        "Lorg/jf/dexlib2/writer/builder/BuilderStringPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypePool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderProtoPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderClassPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderCallSitePool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;",
        "Lorg/jf/dexlib2/writer/builder/BuilderEncodedArrayPool;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/Opcodes;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DexWriter;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    return-void
.end method

.method static synthetic access$000(Lorg/jf/dexlib2/writer/builder/DexBuilder;Lorg/jf/dexlib2/iface/MethodParameter;)Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodParameter(Lorg/jf/dexlib2/iface/MethodParameter;)Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lorg/jf/dexlib2/writer/builder/DexBuilder;Lorg/jf/dexlib2/iface/AnnotationElement;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internAnnotationElement(Lorg/jf/dexlib2/iface/AnnotationElement;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;

    move-result-object p0

    return-object p0
.end method

.method private internAnnotationElement(Lorg/jf/dexlib2/iface/AnnotationElement;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;
    .locals 3

    .line 353
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast v1, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v1

    .line 354
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/AnnotationElement;->getValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;)V

    return-object v0
.end method

.method private internAnnotationEncodedValue(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;
    .locals 3

    .line 410
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast v1, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    .line 411
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v1

    .line 412
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internAnnotationElements(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;Ljava/util/Set;)V

    return-object v0
.end method

.method private internArrayEncodedValue(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;
    .locals 2

    .line 417
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    .line 419
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    new-instance v1, Lorg/jf/dexlib2/writer/builder/DexBuilder$3;

    invoke-direct {v1, p0}, Lorg/jf/dexlib2/writer/builder/DexBuilder$3;-><init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    invoke-static {p1, v1}, Lorg/jf/util/collection/Iterables;->transform(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 418
    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private internEnumEncodedValue(Lorg/jf/dexlib2/iface/value/EnumEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;
    .locals 1

    .line 431
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;->internField(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;)V

    return-object v0
.end method

.method private internFieldEncodedValue(Lorg/jf/dexlib2/iface/value/FieldEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;
    .locals 1

    .line 436
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/FieldEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;->internField(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;)V

    return-object v0
.end method

.method private internMethodEncodedValue(Lorg/jf/dexlib2/iface/value/MethodEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;
    .locals 1

    .line 441
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;->internMethod(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;)V

    return-object v0
.end method

.method private internMethodHandleEncodedValue(Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;
    .locals 1

    .line 463
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;)V

    return-object v0
.end method

.method private internMethodParameter(Lorg/jf/dexlib2/iface/MethodParameter;)Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;
    .locals 4

    .line 268
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast v1, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    .line 269
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v1

    iget-object v2, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast v2, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;

    .line 270
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/MethodParameter;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internNullableString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v2

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;

    .line 271
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/MethodParameter;->getAnnotations()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;Lorg/jf/dexlib2/writer/builder/BuilderStringReference;Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;)V

    return-object v0
.end method

.method private internMethodParameters(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 254
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p0

    return-object p0

    .line 256
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lorg/jf/dexlib2/writer/builder/DexBuilder$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/DexBuilder$1;-><init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    invoke-static {p1, v0}, Lorg/jf/util/collection/Iterables;->transform(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private internMethodTypeEncodedValue(Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;
    .locals 1

    .line 457
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderProtoPool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderProtoPool;->internMethodProto(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;)V

    return-object v0
.end method

.method private internStringEncodedValue(Lorg/jf/dexlib2/iface/value/StringEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;
    .locals 1

    .line 446
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;)V

    return-object v0
.end method

.method private internTypeEncodedValue(Lorg/jf/dexlib2/iface/value/TypeEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;
    .locals 1

    .line 451
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)V

    return-object v0
.end method


# virtual methods
.method public addMarker(Lorg/jf/dexlib2/extra/DexMarker;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 82
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;

    invoke-virtual {p1}, Lorg/jf/dexlib2/extra/DexMarker;->getMarker()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    :cond_0
    return-void
.end method

.method public addMarkers(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lorg/jf/dexlib2/extra/DexMarker;",
            ">;)V"
        }
    .end annotation

    .line 76
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/extra/DexMarker;

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->addMarker(Lorg/jf/dexlib2/extra/DexMarker;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected getSectionProvider()Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/writer/DexWriter<",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            "Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotation;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypePool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderProtoPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderCallSitePool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedArrayPool;",
            ">.SectionProvider;"
        }
    .end annotation

    .line 89
    new-instance v0, Lorg/jf/dexlib2/writer/builder/DexBuilder$DexBuilderSectionProvider;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/DexBuilder$DexBuilderSectionProvider;-><init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    return-object v0
.end method

.method internAnnotationElements(Ljava/util/Set;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/AnnotationElement;",
            ">;)",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;",
            ">;"
        }
    .end annotation

    .line 342
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lorg/jf/dexlib2/writer/builder/DexBuilder$2;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/builder/DexBuilder$2;-><init>(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    invoke-static {p1, v0}, Lorg/jf/util/collection/Iterables;->transform(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 341
    invoke-static {p0}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/util/Iterator;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method public internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;
    .locals 0

    .line 178
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSitePool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderCallSitePool;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object p0

    return-object p0
.end method

.method public internClassDef(Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/lang/Iterable;Ljava/lang/Iterable;)Lorg/jf/dexlib2/writer/builder/BuilderClassDef;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            ">;)",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p7

    if-nez v1, :cond_0

    .line 137
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_1

    .line 139
    :cond_0
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 140
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 141
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 142
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 143
    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 144
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 146
    :cond_1
    invoke-interface {v3, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    const/4 v3, 0x0

    if-eqz v2, :cond_4

    .line 155
    sget-object v4, Lorg/jf/dexlib2/util/FieldUtil;->FIELD_IS_STATIC:Ljava/util/function/Predicate;

    invoke-static {v2, v4}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object v4

    invoke-static {v4}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object v4

    .line 156
    invoke-virtual {v4}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    move-result-object v4

    .line 157
    sget-object v5, Lorg/jf/dexlib2/util/FieldUtil;->FIELD_IS_INSTANCE:Ljava/util/function/Predicate;

    invoke-static {v2, v5}, Lorg/jf/util/collection/Iterables;->filter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object v2

    invoke-static {v2}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;

    move-result-object v2

    .line 158
    invoke-virtual {v2}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    move-result-object v2

    .line 159
    invoke-static {v4}, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil;->getStaticInitializers(Ljava/util/Set;)Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 161
    iget-object v3, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    check-cast v3, Lorg/jf/dexlib2/writer/builder/BuilderEncodedArrayPool;

    invoke-virtual {v3, v5}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedArrayPool;->internArrayEncodedValue(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    move-result-object v3

    :cond_3
    move-object v13, v2

    move-object v15, v3

    move-object v12, v4

    goto :goto_2

    :cond_4
    move-object v12, v3

    move-object v13, v12

    move-object v15, v13

    .line 165
    :goto_2
    iget-object v2, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    check-cast v2, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;

    new-instance v5, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    iget-object v3, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast v3, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    move-object/from16 v4, p1

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v6

    iget-object v3, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast v3, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    move-object/from16 v4, p3

    .line 167
    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->internNullableType(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v8

    iget-object v3, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    check-cast v3, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;

    .line 168
    invoke-virtual {v3, v1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->internTypeList(Ljava/util/List;)Lorg/jf/dexlib2/writer/builder/BuilderTypeList;

    move-result-object v9

    iget-object v1, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast v1, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;

    move-object/from16 v3, p5

    .line 169
    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internNullableString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v10

    iget-object v0, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    check-cast v0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;

    move-object/from16 v1, p6

    .line 170
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object v11

    move/from16 v7, p2

    move-object/from16 v14, p8

    invoke-direct/range {v5 .. v15}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;ILorg/jf/dexlib2/writer/builder/BuilderTypeReference;Lorg/jf/dexlib2/writer/builder/BuilderTypeList;Lorg/jf/dexlib2/writer/builder/BuilderStringReference;Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;Ljava/util/Set;Ljava/lang/Iterable;Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;)V

    .line 165
    invoke-virtual {v2, v5}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->internClass(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    move-result-object v0

    return-object v0
.end method

.method internEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;
    .locals 2

    .line 365
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    if-eqz v0, :cond_7

    const/4 v1, 0x6

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const/16 v1, 0x10

    if-eq v0, v1, :cond_2

    const/16 v1, 0x11

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    .line 404
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Unexpected encoded value type: %d"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 371
    :pswitch_0
    check-cast p1, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 372
    sget-object p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;->TRUE_VALUE:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;

    return-object p0

    :cond_0
    sget-object p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;->FALSE_VALUE:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;

    return-object p0

    .line 392
    :pswitch_1
    sget-object p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderNullEncodedValue;->INSTANCE:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderNullEncodedValue;

    return-object p0

    .line 367
    :pswitch_2
    check-cast p1, Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internAnnotationEncodedValue(Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;

    move-result-object p0

    return-object p0

    .line 369
    :pswitch_3
    check-cast p1, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internArrayEncodedValue(Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    move-result-object p0

    return-object p0

    .line 380
    :pswitch_4
    check-cast p1, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internEnumEncodedValue(Lorg/jf/dexlib2/iface/value/EnumEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;

    move-result-object p0

    return-object p0

    .line 390
    :pswitch_5
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodEncodedValue(Lorg/jf/dexlib2/iface/value/MethodEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;

    move-result-object p0

    return-object p0

    .line 382
    :pswitch_6
    check-cast p1, Lorg/jf/dexlib2/iface/value/FieldEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldEncodedValue(Lorg/jf/dexlib2/iface/value/FieldEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;

    move-result-object p0

    return-object p0

    .line 398
    :pswitch_7
    check-cast p1, Lorg/jf/dexlib2/iface/value/TypeEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeEncodedValue(Lorg/jf/dexlib2/iface/value/TypeEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;

    move-result-object p0

    return-object p0

    .line 396
    :pswitch_8
    check-cast p1, Lorg/jf/dexlib2/iface/value/StringEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringEncodedValue(Lorg/jf/dexlib2/iface/value/StringEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;

    move-result-object p0

    return-object p0

    .line 402
    :pswitch_9
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodHandleEncodedValue(Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;

    move-result-object p0

    return-object p0

    .line 400
    :pswitch_a
    check-cast p1, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodTypeEncodedValue(Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;

    move-result-object p0

    return-object p0

    .line 378
    :cond_1
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderDoubleEncodedValue;

    check-cast p1, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderDoubleEncodedValue;-><init>(D)V

    return-object p0

    .line 384
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFloatEncodedValue;

    check-cast p1, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFloatEncodedValue;-><init>(F)V

    return-object p0

    .line 386
    :cond_3
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderIntEncodedValue;

    check-cast p1, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderIntEncodedValue;-><init>(I)V

    return-object p0

    .line 376
    :cond_4
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderCharEncodedValue;

    check-cast p1, Lorg/jf/dexlib2/iface/value/CharEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderCharEncodedValue;-><init>(C)V

    return-object p0

    .line 394
    :cond_5
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderShortEncodedValue;

    check-cast p1, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderShortEncodedValue;-><init>(S)V

    return-object p0

    .line 388
    :cond_6
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderLongEncodedValue;

    check-cast p1, Lorg/jf/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderLongEncodedValue;-><init>(J)V

    return-object p0

    .line 374
    :cond_7
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderByteEncodedValue;

    check-cast p1, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;->getValue()B

    move-result p1

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderByteEncodedValue;-><init>(B)V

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

.method public internField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/iface/value/EncodedValue;Ljava/util/Set;Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderField;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;)",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;"
        }
    .end annotation

    move-object v0, p0

    .line 100
    new-instance p0, Lorg/jf/dexlib2/writer/builder/BuilderField;

    iget-object v1, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    check-cast v1, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;

    invoke-virtual {v1, p1, p2, p3}, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;->internField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p1

    .line 102
    invoke-virtual {v0, p5}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internNullableEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p3

    iget-object p2, v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;

    .line 103
    invoke-virtual {p2, p6}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p2

    move p5, p4

    move-object p4, p2

    move p2, p5

    move-object p5, p7

    invoke-direct/range {p0 .. p5}, Lorg/jf/dexlib2/writer/builder/BuilderField;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;ILorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;)V

    return-object p0
.end method

.method public internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;
    .locals 0

    .line 211
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;->internField(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    return-object p0
.end method

.method public internMethod(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/writer/builder/BuilderMethod;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;",
            "Lorg/jf/dexlib2/iface/MethodImplementation;",
            ")",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;"
        }
    .end annotation

    if-nez p3, :cond_0

    .line 117
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object p3

    .line 119
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/writer/builder/BuilderMethod;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    check-cast v1, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;

    invoke-virtual {v1, p1, p2, p3, p4}, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;->internMethod(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v1

    .line 120
    invoke-direct {p0, p3}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodParameters(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;

    .line 122
    invoke-virtual {p0, p6}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object v4

    move v3, p5

    move-object v5, p7

    move-object v6, p8

    invoke-direct/range {v0 .. v6}, Lorg/jf/dexlib2/writer/builder/BuilderMethod;-><init>(Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;Ljava/util/List;ILorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    return-object v0
.end method

.method public internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;
    .locals 0

    .line 182
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;->internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    return-object p0
.end method

.method public internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;
    .locals 0

    .line 221
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderProtoPool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderProtoPool;->internMethodProto(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    return-object p0
.end method

.method public internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;
    .locals 0

    .line 216
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;->internMethod(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    return-object p0
.end method

.method internNullableEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 361
    :cond_0
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p0

    return-object p0
.end method

.method public internNullableStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
    .locals 0

    if-eqz p1, :cond_0

    .line 192
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public internNullableTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    if-eqz p1, :cond_0

    .line 204
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public internReference(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/writer/builder/BuilderReference;
    .locals 1

    .line 226
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/StringReference;

    if-eqz v0, :cond_0

    .line 227
    check-cast p1, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0

    .line 229
    :cond_0
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    if-eqz v0, :cond_1

    .line 230
    check-cast p1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0

    .line 232
    :cond_1
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-eqz v0, :cond_2

    .line 233
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    return-object p0

    .line 235
    :cond_2
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    if-eqz v0, :cond_3

    .line 236
    check-cast p1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    return-object p0

    .line 238
    :cond_3
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    if-eqz v0, :cond_4

    .line 239
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    return-object p0

    .line 241
    :cond_4
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    if-eqz v0, :cond_5

    .line 242
    check-cast p1, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object p0

    return-object p0

    .line 244
    :cond_5
    instance-of v0, p1, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    if-eqz v0, :cond_6

    .line 245
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->internMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    return-object p0

    .line 247
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Could not determine type of reference"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public internStringReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
    .locals 0

    .line 187
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0
.end method

.method public internTypeReference(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    .line 199
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic writeEncodedValue(Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->writeEncodedValue(Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;)V

    return-void
.end method

.method protected writeEncodedValue(Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexWriter<",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
            "Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotation;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeList;",
            "Lorg/jf/dexlib2/writer/builder/BuilderField;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethod;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationElement;",
            "Lorg/jf/dexlib2/writer/builder/BuilderStringPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypePool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderProtoPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderFieldPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderClassPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderCallSitePool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderMethodHandlePool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedArrayPool;",
            ">.InternalEncodedValueWriter;",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 277
    invoke-interface {p2}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;->getValueType()I

    move-result p0

    if-eqz p0, :cond_6

    const/4 v0, 0x6

    if-eq p0, v0, :cond_5

    const/4 v0, 0x2

    if-eq p0, v0, :cond_4

    const/4 v0, 0x3

    if-eq p0, v0, :cond_3

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2

    const/16 v0, 0x10

    if-eq p0, v0, :cond_1

    const/16 v0, 0x11

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 335
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-interface {p2}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;->getValueType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Unrecognized value type: %d"

    invoke-direct {p0, p2, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 287
    :pswitch_0
    check-cast p2, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeBoolean(Z)V

    return-void

    .line 317
    :pswitch_1
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeNull()V

    return-void

    .line 279
    :pswitch_2
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;

    .line 280
    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;->typeReference:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    iget-object p2, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;->elements:Ljava/util/Set;

    invoke-virtual {p1, p0, p2}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeAnnotation(Ljava/lang/Object;Ljava/util/Collection;)V

    return-void

    .line 283
    :pswitch_3
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    .line 284
    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeArray(Ljava/util/Collection;)V

    return-void

    .line 299
    :pswitch_4
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;

    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;->getValue()Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeEnum(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 314
    :pswitch_5
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;

    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;->methodReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeMethod(Lorg/jf/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 302
    :pswitch_6
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;

    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;->fieldReference:Lorg/jf/dexlib2/writer/builder/BuilderFieldReference;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeField(Lorg/jf/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 326
    :pswitch_7
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;

    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;->typeReference:Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeType(Ljava/lang/Object;)V

    return-void

    .line 323
    :pswitch_8
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;

    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;->stringReference:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeString(Ljava/lang/Object;)V

    return-void

    .line 332
    :pswitch_9
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;

    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;->methodHandleReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 329
    :pswitch_a
    check-cast p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;

    iget-object p0, p2, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;->methodProtoReference:Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeMethodType(Ljava/lang/Object;)V

    return-void

    .line 296
    :cond_0
    check-cast p2, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeDouble(D)V

    return-void

    .line 305
    :cond_1
    check-cast p2, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeFloat(F)V

    return-void

    .line 308
    :cond_2
    check-cast p2, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeInt(I)V

    return-void

    .line 293
    :cond_3
    check-cast p2, Lorg/jf/dexlib2/iface/value/CharEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeChar(C)V

    return-void

    .line 320
    :cond_4
    check-cast p2, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeShort(I)V

    return-void

    .line 311
    :cond_5
    check-cast p2, Lorg/jf/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeLong(J)V

    return-void

    .line 290
    :cond_6
    check-cast p2, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/value/ByteEncodedValue;->getValue()B

    move-result p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;->writeByte(B)V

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
