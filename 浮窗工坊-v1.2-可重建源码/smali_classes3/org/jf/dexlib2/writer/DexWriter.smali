.class public abstract Lorg/jf/dexlib2/writer/DexWriter;
.super Ljava/lang/Object;
.source "DexWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;,
        Lorg/jf/dexlib2/writer/DexWriter$CodeItemOffset;,
        Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;,
        Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<StringKey::",
        "Ljava/lang/CharSequence;",
        "StringRef::",
        "Lorg/jf/dexlib2/iface/reference/StringReference;",
        "TypeKey::",
        "Ljava/lang/CharSequence;",
        "TypeRef::",
        "Lorg/jf/dexlib2/iface/reference/TypeReference;",
        "ProtoRefKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodProtoReference;",
        "FieldRefKey::",
        "Lorg/jf/dexlib2/iface/reference/FieldReference;",
        "MethodRefKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodReference;",
        "ClassKey::",
        "Ljava/lang/Comparable<",
        "-TClassKey;>;CallSiteKey::",
        "Lorg/jf/dexlib2/iface/reference/CallSiteReference;",
        "MethodHandleKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodHandleReference;",
        "AnnotationKey::",
        "Lorg/jf/dexlib2/iface/Annotation;",
        "AnnotationSetKey:",
        "Ljava/lang/Object;",
        "Type",
        "ListKey:Ljava/lang/Object;",
        "FieldKey:",
        "Ljava/lang/Object;",
        "MethodKey:",
        "Ljava/lang/Object;",
        "EncodedArrayKey:",
        "Ljava/lang/Object;",
        "EncodedValue:",
        "Ljava/lang/Object;",
        "AnnotationElement::",
        "Lorg/jf/dexlib2/iface/AnnotationElement;",
        "StringSectionType::",
        "Lorg/jf/dexlib2/writer/StringSection<",
        "TStringKey;TStringRef;>;TypeSectionType::",
        "Lorg/jf/dexlib2/writer/TypeSection<",
        "TStringKey;TTypeKey;TTypeRef;>;ProtoSectionType::",
        "Lorg/jf/dexlib2/writer/ProtoSection<",
        "TStringKey;TTypeKey;TProtoRefKey;TType",
        "ListKey;",
        ">;FieldSectionType::",
        "Lorg/jf/dexlib2/writer/FieldSection<",
        "TStringKey;TTypeKey;TFieldRefKey;TFieldKey;>;MethodSectionType::",
        "Lorg/jf/dexlib2/writer/MethodSection<",
        "TStringKey;TTypeKey;TProtoRefKey;TMethodRefKey;TMethodKey;>;ClassSectionType::",
        "Lorg/jf/dexlib2/writer/ClassSection<",
        "TStringKey;TTypeKey;TType",
        "ListKey;",
        "TClassKey;TFieldKey;TMethodKey;TAnnotationSetKey;TEncodedArrayKey;>;CallSiteSectionType::",
        "Lorg/jf/dexlib2/writer/CallSiteSection<",
        "TCallSiteKey;TEncodedArrayKey;>;MethodHandleSectionType::",
        "Lorg/jf/dexlib2/writer/MethodHandleSection<",
        "TMethodHandleKey;TFieldRefKey;TMethodRefKey;>;Type",
        "ListSectionType::Lorg/jf/dexlib2/writer/TypeListSection<",
        "TTypeKey;TType",
        "ListKey;",
        ">;AnnotationSectionType::",
        "Lorg/jf/dexlib2/writer/AnnotationSection<",
        "TStringKey;TTypeKey;TAnnotationKey;TAnnotationElement;TEncodedValue;>;AnnotationSetSectionType::",
        "Lorg/jf/dexlib2/writer/AnnotationSetSection<",
        "TAnnotationKey;TAnnotationSetKey;>;EncodedArraySectionType::",
        "Lorg/jf/dexlib2/writer/EncodedArraySection<",
        "TEncodedArrayKey;TEncodedValue;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final MAX_POOL_SIZE:I = 0x10000

.field public static final NO_INDEX:I = -0x1

.field public static final NO_OFFSET:I

.field private static toStringKeyComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected annotationDirectorySectionOffset:I

.field public final annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TAnnotationSectionType;"
        }
    .end annotation
.end field

.field protected annotationSectionOffset:I

.field protected annotationSetRefSectionOffset:I

.field public final annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TAnnotationSetSectionType;"
        }
    .end annotation
.end field

.field protected annotationSetSectionOffset:I

.field private final callSiteComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry<",
            "+TCallSiteKey;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public final callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TCallSiteSectionType;"
        }
    .end annotation
.end field

.field protected callSiteSectionOffset:I

.field protected classDataSectionOffset:I

.field protected classIndexSectionOffset:I

.field public final classSection:Lorg/jf/dexlib2/writer/ClassSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TClassSectionType;"
        }
    .end annotation
.end field

.field protected codeSectionOffset:I

.field protected debugSectionOffset:I

.field public final encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TEncodedArraySectionType;"
        }
    .end annotation
.end field

.field protected encodedArraySectionOffset:I

.field public final fieldSection:Lorg/jf/dexlib2/writer/FieldSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TFieldSectionType;"
        }
    .end annotation
.end field

.field protected fieldSectionOffset:I

.field protected hasHiddenApiRestrictions:Z

.field protected hiddenApiRestrictionsOffset:I

.field protected mapSectionOffset:I

.field public final methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMethodHandleSectionType;"
        }
    .end annotation
.end field

.field protected methodHandleSectionOffset:I

.field public final methodSection:Lorg/jf/dexlib2/writer/MethodSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMethodSectionType;"
        }
    .end annotation
.end field

.field protected methodSectionOffset:I

.field protected numAnnotationDirectoryItems:I

.field protected numAnnotationSetRefItems:I

.field protected numClassDataItems:I

.field protected numCodeItemItems:I

.field protected numDebugInfoItems:I

.field protected final opcodes:Lorg/jf/dexlib2/Opcodes;

.field private final overflowableSections:[Lorg/jf/dexlib2/writer/IndexSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/jf/dexlib2/writer/IndexSection<",
            "*>;"
        }
    .end annotation
.end field

.field public final protoSection:Lorg/jf/dexlib2/writer/ProtoSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TProtoSectionType;"
        }
    .end annotation
.end field

.field protected protoSectionOffset:I

.field protected stringDataSectionOffset:I

.field protected stringIndexSectionOffset:I

.field public final stringSection:Lorg/jf/dexlib2/writer/StringSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TStringSectionType;"
        }
    .end annotation
.end field

.field public final typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TType",
            "ListSectionType;"
        }
    .end annotation
.end field

.field protected typeListSectionOffset:I

.field public final typeSection:Lorg/jf/dexlib2/writer/TypeSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TTypeSectionType;"
        }
    .end annotation
.end field

.field protected typeSectionOffset:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 206
    new-instance v0, Lorg/jf/dexlib2/writer/DexWriter$2;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/DexWriter$2;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/writer/DexWriter;->toStringKeyComparator:Ljava/util/Comparator;

    return-void
.end method

.method protected constructor <init>(Lorg/jf/dexlib2/Opcodes;)V
    .locals 8

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 113
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    .line 114
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSectionOffset:I

    .line 115
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSectionOffset:I

    .line 116
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    .line 117
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSectionOffset:I

    .line 118
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    .line 119
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSectionOffset:I

    .line 120
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSectionOffset:I

    .line 122
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringDataSectionOffset:I

    .line 123
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classDataSectionOffset:I

    .line 124
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSectionOffset:I

    .line 125
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySectionOffset:I

    .line 126
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSectionOffset:I

    .line 127
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    .line 128
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetRefSectionOffset:I

    .line 129
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationDirectorySectionOffset:I

    .line 130
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->debugSectionOffset:I

    .line 131
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->codeSectionOffset:I

    .line 132
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->hiddenApiRestrictionsOffset:I

    .line 133
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->mapSectionOffset:I

    .line 135
    iput-boolean v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    .line 137
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    .line 138
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    .line 139
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    .line 140
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numCodeItemItems:I

    .line 141
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numClassDataItems:I

    .line 198
    new-instance v1, Lorg/jf/dexlib2/writer/DexWriter$1;

    invoke-direct {v1, p0}, Lorg/jf/dexlib2/writer/DexWriter$1;-><init>(Lorg/jf/dexlib2/writer/DexWriter;)V

    iput-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteComparator:Ljava/util/Comparator;

    .line 164
    iput-object p1, p0, Lorg/jf/dexlib2/writer/DexWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    .line 166
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/DexWriter;->getSectionProvider()Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;

    move-result-object p1

    .line 167
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getStringSection()Lorg/jf/dexlib2/writer/StringSection;

    move-result-object v1

    iput-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    .line 168
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getTypeSection()Lorg/jf/dexlib2/writer/TypeSection;

    move-result-object v1

    iput-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    .line 169
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getProtoSection()Lorg/jf/dexlib2/writer/ProtoSection;

    move-result-object v2

    iput-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    .line 170
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getFieldSection()Lorg/jf/dexlib2/writer/FieldSection;

    move-result-object v3

    iput-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    .line 171
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getMethodSection()Lorg/jf/dexlib2/writer/MethodSection;

    move-result-object v4

    iput-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    .line 172
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getClassSection()Lorg/jf/dexlib2/writer/ClassSection;

    move-result-object v5

    iput-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 173
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getCallSiteSection()Lorg/jf/dexlib2/writer/CallSiteSection;

    move-result-object v5

    iput-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    .line 174
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getMethodHandleSection()Lorg/jf/dexlib2/writer/MethodHandleSection;

    move-result-object v6

    iput-object v6, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    .line 175
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getTypeListSection()Lorg/jf/dexlib2/writer/TypeListSection;

    move-result-object v7

    iput-object v7, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    .line 176
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getAnnotationSection()Lorg/jf/dexlib2/writer/AnnotationSection;

    move-result-object v7

    iput-object v7, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    .line 177
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getAnnotationSetSection()Lorg/jf/dexlib2/writer/AnnotationSetSection;

    move-result-object v7

    iput-object v7, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    .line 178
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;->getEncodedArraySection()Lorg/jf/dexlib2/writer/EncodedArraySection;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    const/4 p1, 0x6

    .line 180
    new-array p1, p1, [Lorg/jf/dexlib2/writer/IndexSection;

    aput-object v1, p1, v0

    const/4 v0, 0x1

    aput-object v2, p1, v0

    const/4 v0, 0x2

    aput-object v3, p1, v0

    const/4 v0, 0x3

    aput-object v4, p1, v0

    const/4 v0, 0x4

    aput-object v5, p1, v0

    const/4 v0, 0x5

    aput-object v6, p1, v0

    iput-object p1, p0, Lorg/jf/dexlib2/writer/DexWriter;->overflowableSections:[Lorg/jf/dexlib2/writer/IndexSection;

    return-void
.end method

.method static synthetic access$000(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-static {p0, p1}, Lorg/jf/dexlib2/writer/DexWriter;->outputAt(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object p0

    return-object p0
.end method

.method private calcNumItems()I
    .locals 3

    .line 1416
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/StringSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1419
    :goto_0
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/TypeSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 1422
    :cond_1
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/ProtoSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 1425
    :cond_2
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/FieldSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_3

    add-int/lit8 v0, v0, 0x1

    .line 1428
    :cond_3
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/MethodSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_4

    add-int/lit8 v0, v0, 0x1

    .line 1431
    :cond_4
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/CallSiteSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_5

    add-int/lit8 v0, v0, 0x1

    .line 1434
    :cond_5
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_6

    add-int/lit8 v0, v0, 0x1

    .line 1437
    :cond_6
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/TypeListSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_7

    add-int/lit8 v0, v0, 0x1

    .line 1440
    :cond_7
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/EncodedArraySection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_8

    add-int/lit8 v0, v0, 0x1

    .line 1443
    :cond_8
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/AnnotationSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_9

    add-int/lit8 v0, v0, 0x1

    .line 1446
    :cond_9
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-gtz v2, :cond_a

    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_a
    add-int/lit8 v0, v0, 0x1

    .line 1449
    :cond_b
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    if-lez v2, :cond_c

    add-int/lit8 v0, v0, 0x1

    .line 1452
    :cond_c
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    if-lez v2, :cond_d

    add-int/lit8 v0, v0, 0x1

    .line 1455
    :cond_d
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    if-lez v2, :cond_e

    add-int/lit8 v0, v0, 0x1

    .line 1458
    :cond_e
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->numCodeItemItems:I

    if-lez v2, :cond_f

    add-int/lit8 v0, v0, 0x1

    .line 1461
    :cond_f
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/ClassSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_10

    add-int/lit8 v0, v0, 0x1

    .line 1464
    :cond_10
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->numClassDataItems:I

    if-lez v2, :cond_11

    add-int/lit8 v0, v0, 0x1

    .line 1467
    :cond_11
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->shouldWriteHiddenApiRestrictions()Z

    move-result p0

    if-eqz p0, :cond_12

    add-int/lit8 v0, v0, 0x1

    :cond_12
    add-int/2addr v0, v1

    return v0
.end method

.method private static comparableKeyComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>()",
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry<",
            "+TT;*>;>;"
        }
    .end annotation

    .line 214
    new-instance v0, Lorg/jf/dexlib2/writer/DexWriter$3;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/DexWriter$3;-><init>()V

    return-object v0
.end method

.method private static comparableValueComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>()",
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry<",
            "*+TT;>;>;"
        }
    .end annotation

    .line 222
    new-instance v0, Lorg/jf/dexlib2/writer/DexWriter$4;

    invoke-direct {v0}, Lorg/jf/dexlib2/writer/DexWriter$4;-><init>()V

    return-object v0
.end method

.method private fixInstructions(Lorg/jf/dexlib2/builder/MutableMethodImplementation;)V
    .locals 6

    .line 1076
    invoke-virtual {p1}, Lorg/jf/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 1078
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1079
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 1081
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v3

    sget-object v4, Lorg/jf/dexlib2/Opcode;->CONST_STRING:Lorg/jf/dexlib2/Opcode;

    if-ne v3, v4, :cond_0

    .line 1082
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    move-object v4, v2

    check-cast v4, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1083
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/reference/StringReference;

    .line 1082
    invoke-interface {v3, v5}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Lorg/jf/dexlib2/iface/reference/StringReference;)I

    move-result v3

    const/high16 v5, 0x10000

    if-lt v3, v5, :cond_0

    .line 1084
    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;

    sget-object v5, Lorg/jf/dexlib2/Opcode;->CONST_STRING_JUMBO:Lorg/jf/dexlib2/Opcode;

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    .line 1085
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v2

    .line 1086
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v4

    invoke-direct {v3, v5, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 1084
    invoke-virtual {p1, v1, v3}, Lorg/jf/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILorg/jf/dexlib2/builder/BuilderInstruction;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getDataSectionOffset()I
    .locals 2

    .line 242
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    .line 243
    invoke-interface {v0}, Lorg/jf/dexlib2/writer/StringSection;->getItemCount()I

    move-result v0

    shl-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x70

    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    .line 244
    invoke-interface {v1}, Lorg/jf/dexlib2/writer/TypeSection;->getItemCount()I

    move-result v1

    shl-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    .line 245
    invoke-interface {v1}, Lorg/jf/dexlib2/writer/ProtoSection;->getItemCount()I

    move-result v1

    mul-int/lit8 v1, v1, 0xc

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    .line 246
    invoke-interface {v1}, Lorg/jf/dexlib2/writer/FieldSection;->getItemCount()I

    move-result v1

    shl-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    .line 247
    invoke-interface {v1}, Lorg/jf/dexlib2/writer/MethodSection;->getItemCount()I

    move-result v1

    shl-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 248
    invoke-interface {v1}, Lorg/jf/dexlib2/writer/ClassSection;->getItemCount()I

    move-result v1

    shl-int/lit8 v1, v1, 0x5

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    .line 249
    invoke-interface {v1}, Lorg/jf/dexlib2/writer/CallSiteSection;->getItemCount()I

    move-result v1

    shl-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    .line 250
    invoke-interface {p0}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getItemCount()I

    move-result p0

    shl-int/lit8 p0, p0, 0x3

    add-int/2addr v0, p0

    return v0
.end method

.method private static outputAt(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 413
    new-instance v0, Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/io/DexDataStore;->outputAt(I)Ljava/io/OutputStream;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;-><init>(Ljava/io/OutputStream;I)V

    return-object v0
.end method

.method private shouldCreateEmptyAnnotationSet()Z
    .locals 1

    .line 1574
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget p0, p0, Lorg/jf/dexlib2/Opcodes;->api:I

    const/16 v0, 0x11

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private shouldWriteHiddenApiRestrictions()Z
    .locals 1

    .line 545
    iget-boolean v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget p0, p0, Lorg/jf/dexlib2/Opcodes;->api:I

    const/16 v0, 0x1d

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private updateChecksum(Lorg/jf/dexlib2/writer/io/DexDataStore;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 396
    new-instance p0, Ljava/util/zip/Adler32;

    invoke-direct {p0}, Ljava/util/zip/Adler32;-><init>()V

    const/16 v0, 0x1000

    .line 398
    new-array v0, v0, [B

    const/16 v1, 0xc

    .line 399
    invoke-interface {p1, v1}, Lorg/jf/dexlib2/writer/io/DexDataStore;->readAt(I)Ljava/io/InputStream;

    move-result-object v1

    .line 400
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    :goto_0
    if-ltz v2, :cond_0

    const/4 v3, 0x0

    .line 402
    invoke-virtual {p0, v0, v3, v2}, Ljava/util/zip/Adler32;->update([BII)V

    .line 403
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 407
    invoke-interface {p1, v0}, Lorg/jf/dexlib2/writer/io/DexDataStore;->outputAt(I)Ljava/io/OutputStream;

    move-result-object p1

    .line 408
    invoke-virtual {p0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v0

    long-to-int p0, v0

    invoke-static {p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(Ljava/io/OutputStream;I)V

    .line 409
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method private updateSignature(Lorg/jf/dexlib2/writer/io/DexDataStore;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    :try_start_0
    const-string p0, "SHA-1"

    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, 0x1000

    .line 376
    new-array v0, v0, [B

    const/16 v1, 0x20

    .line 377
    invoke-interface {p1, v1}, Lorg/jf/dexlib2/writer/io/DexDataStore;->readAt(I)Ljava/io/InputStream;

    move-result-object v1

    .line 378
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    :goto_0
    if-ltz v2, :cond_0

    const/4 v3, 0x0

    .line 380
    invoke-virtual {p0, v0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 381
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    goto :goto_0

    .line 384
    :cond_0
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 385
    array-length v0, p0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_1

    const/16 v0, 0xc

    .line 390
    invoke-interface {p1, v0}, Lorg/jf/dexlib2/writer/io/DexDataStore;->outputAt(I)Ljava/io/OutputStream;

    move-result-object p1

    .line 391
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 392
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void

    .line 386
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unexpected digest write: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " bytes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p0

    .line 373
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private writeAnnotationDirectories(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 906
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 907
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationDirectorySectionOffset:I

    .line 908
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/high16 v1, 0x10000

    .line 910
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 911
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 913
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v2}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedClasses()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    .line 917
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    .line 918
    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v5, v3}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v5

    .line 921
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v6

    shl-int/lit8 v6, v6, 0x3

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v7

    shl-int/lit8 v7, v7, 0x4

    add-int/2addr v6, v7

    .line 922
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    if-le v6, v7, :cond_1

    .line 923
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 924
    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 927
    :cond_1
    invoke-virtual {v1}, Ljava/nio/Buffer;->clear()Ljava/nio/Buffer;

    .line 933
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    move v7, v6

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 934
    iget-object v9, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v9, v8}, Lorg/jf/dexlib2/writer/ClassSection;->getFieldAnnotations(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_2

    add-int/lit8 v7, v7, 0x1

    .line 937
    iget-object v10, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v10, v8}, Lorg/jf/dexlib2/writer/FieldSection;->getFieldIndex(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 938
    iget-object v8, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v8, v9}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 942
    :cond_3
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v8, v6

    :cond_4
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 943
    iget-object v10, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v10, v9}, Lorg/jf/dexlib2/writer/ClassSection;->getMethodAnnotations(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_4

    add-int/lit8 v8, v8, 0x1

    .line 946
    iget-object v11, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v11, v9}, Lorg/jf/dexlib2/writer/MethodSection;->getMethodIndex(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 947
    iget-object v9, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v9, v10}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_2

    .line 951
    :cond_5
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v6

    :cond_6
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 952
    iget-object v10, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v10, v9}, Lorg/jf/dexlib2/writer/ClassSection;->getAnnotationSetRefListOffset(Ljava/lang/Object;)I

    move-result v10

    if-eqz v10, :cond_6

    add-int/lit8 v5, v5, 0x1

    .line 955
    iget-object v11, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v11, v9}, Lorg/jf/dexlib2/writer/MethodSection;->getMethodIndex(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 956
    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_3

    .line 962
    :cond_7
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lorg/jf/dexlib2/writer/ClassSection;->getClassAnnotations(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v7, :cond_9

    if-nez v8, :cond_9

    if-nez v5, :cond_9

    if-eqz v4, :cond_0

    .line 966
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_8

    .line 968
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v4, v3, v5}, Lorg/jf/dexlib2/writer/ClassSection;->setAnnotationDirectoryOffset(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 971
    :cond_8
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v4, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 979
    :cond_9
    iget v9, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    add-int/lit8 v9, v9, 0x1

    iput v9, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    .line 980
    iget-object v9, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v10

    invoke-interface {v9, v3, v10}, Lorg/jf/dexlib2/writer/ClassSection;->setAnnotationDirectoryOffset(Ljava/lang/Object;I)V

    .line 982
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v3, v4}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getNullableItemOffset(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 983
    invoke-virtual {p1, v7}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 984
    invoke-virtual {p1, v8}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 985
    invoke-virtual {p1, v5}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 986
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {p1, v3, v6, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->write([BII)V

    goto/16 :goto_0

    :cond_a
    return-void
.end method

.method private writeAnnotationSetRefs(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 870
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 871
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetRefSectionOffset:I

    .line 872
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 874
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v1}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedClasses()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Comparable;

    .line 875
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v3, v2}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 876
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lorg/jf/dexlib2/writer/ClassSection;->getParameterAnnotations(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 878
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_2

    .line 880
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v4, v3, v5}, Lorg/jf/dexlib2/writer/ClassSection;->setAnnotationSetRefListOffset(Ljava/lang/Object;I)V

    goto :goto_0

    .line 882
    :cond_2
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 883
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v5

    .line 884
    iget-object v6, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v6, v3, v5}, Lorg/jf/dexlib2/writer/ClassSection;->setAnnotationSetRefListOffset(Ljava/lang/Object;I)V

    .line 885
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 887
    iget v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    .line 889
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 890
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 891
    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v5, v4}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getAnnotations(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v5

    if-lez v5, :cond_3

    .line 892
    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v5, v4}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    .line 893
    :cond_3
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 894
    iget v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    invoke-virtual {p1, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    .line 896
    invoke-virtual {p1, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    :cond_5
    return-void
.end method

.method private writeAnnotationSets(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 852
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 853
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    .line 854
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 855
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 857
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 858
    new-instance v2, Lorg/jf/util/collection/ArraySet;

    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getAnnotations(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/jf/util/collection/ArraySet;-><init>(Ljava/util/Collection;)V

    sget-object v3, Lorg/jf/dexlib2/base/BaseAnnotation;->BY_TYPE:Ljava/util/Comparator;

    invoke-virtual {v2, v3}, Lorg/jf/util/collection/ArraySet;->sort(Ljava/util/Comparator;)Lorg/jf/util/collection/ArraySet;

    move-result-object v2

    .line 860
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 861
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 862
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 863
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Annotation;

    .line 864
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v3, v2}, Lorg/jf/dexlib2/writer/AnnotationSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private writeAnnotations(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 828
    new-instance v0, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;-><init>(Lorg/jf/dexlib2/writer/DexWriter;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexWriter$1;)V

    .line 830
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    iput v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSectionOffset:I

    .line 831
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v1}, Lorg/jf/dexlib2/writer/AnnotationSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 832
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 834
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Annotation;

    .line 836
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v3, v2}, Lorg/jf/dexlib2/writer/AnnotationSection;->getVisibility(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 837
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v4, v2}, Lorg/jf/dexlib2/writer/AnnotationSection;->getType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v3, v4}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 839
    new-instance v3, Lorg/jf/util/collection/ArraySet;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v4, v2}, Lorg/jf/dexlib2/writer/AnnotationSection;->getElements(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/jf/util/collection/ArraySet;-><init>(Ljava/util/Collection;)V

    sget-object v2, Lorg/jf/dexlib2/base/BaseAnnotationElement;->BY_NAME:Ljava/util/Comparator;

    invoke-virtual {v3, v2}, Lorg/jf/util/collection/ArraySet;->sort(Ljava/util/Comparator;)Lorg/jf/util/collection/ArraySet;

    move-result-object v2

    .line 842
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 844
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/AnnotationElement;

    .line 845
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v5, v3}, Lorg/jf/dexlib2/writer/AnnotationSection;->getElementName(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v4, v5}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 846
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v4, v3}, Lorg/jf/dexlib2/writer/AnnotationSection;->getElementValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeEncodedValue(Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeCallSites(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 718
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSectionOffset:I

    .line 720
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    .line 721
    invoke-interface {v0}, Lorg/jf/dexlib2/writer/CallSiteSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 722
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteComparator:Ljava/util/Comparator;

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 726
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    add-int/lit8 v3, v1, 0x1

    .line 727
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 728
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {v4, v2}, Lorg/jf/dexlib2/writer/CallSiteSection;->getEncodedCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/jf/dexlib2/writer/EncodedArraySection;->getItemOffset(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v1, v3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeClass(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "I",
            "Ljava/util/Map$Entry<",
            "+TClassKey;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p4, :cond_0

    .line 644
    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    :cond_0
    return p3

    .line 649
    :cond_1
    invoke-interface {p4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    const/4 v1, 0x0

    .line 652
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 656
    invoke-interface {v2, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getSuperclass(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/jf/dexlib2/writer/ClassSection;->getClassEntryByType(Ljava/lang/CharSequence;)Ljava/util/Map$Entry;

    move-result-object v2

    .line 657
    invoke-direct {p0, p1, p2, p3, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeClass(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I

    move-result p3

    .line 660
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v3, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getInterfaces(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/jf/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 661
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lorg/jf/dexlib2/writer/ClassSection;->getClassEntryByType(Ljava/lang/CharSequence;)Ljava/util/Map$Entry;

    move-result-object v3

    .line 662
    invoke-direct {p0, p1, p2, p3, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeClass(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I

    move-result p3

    goto :goto_0

    :cond_2
    add-int/lit8 v2, p3, 0x1

    .line 666
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p4, p3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 670
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object p4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getType(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-interface {p3, p4}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 671
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p3, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getAccessFlags(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 672
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object p4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getSuperclass(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-interface {p3, p4}, Lorg/jf/dexlib2/writer/TypeSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 673
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    iget-object p4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getInterfaces(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    invoke-interface {p3, p4}, Lorg/jf/dexlib2/writer/TypeListSection;->getNullableItemOffset(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 674
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object p4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getSourceFile(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-interface {p3, p4}, Lorg/jf/dexlib2/writer/StringSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 675
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p3, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getAnnotationDirectoryOffset(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 677
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p3, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedStaticFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p3

    .line 678
    iget-object p4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedInstanceFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p4

    .line 679
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v3, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedDirectMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v3

    .line 680
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v4, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedVirtualMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    .line 681
    invoke-interface {p3}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x1

    if-gtz v5, :cond_3

    .line 682
    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result v5

    if-gtz v5, :cond_3

    .line 683
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v5

    if-gtz v5, :cond_3

    .line 684
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v5

    if-gtz v5, :cond_3

    move v5, v1

    goto :goto_1

    :cond_3
    move v5, v6

    :goto_1
    if-eqz v5, :cond_4

    .line 687
    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v7

    invoke-virtual {p1, v7}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_2

    .line 689
    :cond_4
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 692
    :goto_2
    iget-object v7, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v7, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getStaticInitializers(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 694
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    invoke-interface {v1, v0}, Lorg/jf/dexlib2/writer/EncodedArraySection;->getItemOffset(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_3

    .line 696
    :cond_5
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    :goto_3
    if-eqz v5, :cond_6

    .line 701
    iget p1, p0, Lorg/jf/dexlib2/writer/DexWriter;->numClassDataItems:I

    add-int/2addr p1, v6

    iput p1, p0, Lorg/jf/dexlib2/writer/DexWriter;->numClassDataItems:I

    .line 703
    invoke-interface {p3}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 704
    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 705
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 706
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 708
    invoke-direct {p0, p2, p3}, Lorg/jf/dexlib2/writer/DexWriter;->writeEncodedFields(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    .line 709
    invoke-direct {p0, p2, p4}, Lorg/jf/dexlib2/writer/DexWriter;->writeEncodedFields(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    .line 710
    invoke-direct {p0, p2, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeEncodedMethods(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    .line 711
    invoke-direct {p0, p2, v4}, Lorg/jf/dexlib2/writer/DexWriter;->writeEncodedMethods(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    :cond_6
    return v2
.end method

.method private writeClasses(Lorg/jf/dexlib2/writer/io/DexDataStore;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 496
    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    .line 497
    invoke-virtual {p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classDataSectionOffset:I

    .line 499
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/ClassSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 500
    invoke-static {}, Lorg/jf/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 503
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 504
    invoke-direct {p0, p2, p3, v1, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeClass(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I

    move-result v1

    goto :goto_0

    .line 507
    :cond_0
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->shouldWriteHiddenApiRestrictions()Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 511
    :cond_1
    invoke-virtual {p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 512
    invoke-virtual {p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/writer/DexWriter;->hiddenApiRestrictionsOffset:I

    .line 514
    iget-object p2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p2}, Lorg/jf/dexlib2/writer/ClassSection;->getItems()Ljava/util/Collection;

    move-result-object p2

    invoke-static {p2}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p2

    .line 515
    invoke-static {}, Lorg/jf/dexlib2/writer/DexWriter;->comparableValueComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 516
    new-instance v0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, p1, p3, v1}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;-><init>(Lorg/jf/dexlib2/writer/io/DexDataStore;Lorg/jf/dexlib2/writer/DexDataWriter;I)V

    .line 519
    :try_start_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 521
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Comparable;

    invoke-interface {p3, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedStaticFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 522
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getFieldHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_2

    .line 525
    :cond_2
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Comparable;

    invoke-interface {p3, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedInstanceFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_3
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 526
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getFieldHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_3

    .line 529
    :cond_3
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Comparable;

    invoke-interface {p3, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedDirectMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_4
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 530
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getMethodHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_4

    .line 533
    :cond_4
    iget-object p3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Comparable;

    invoke-interface {p3, p2}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedVirtualMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 534
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v1, p3}, Lorg/jf/dexlib2/writer/ClassSection;->getMethodHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p3

    invoke-virtual {v0, p3}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_5

    .line 537
    :cond_5
    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->finishClass()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    .line 540
    :cond_6
    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->close()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->close()V

    .line 541
    throw p0
.end method

.method private writeCodeItem(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;Ljava/util/List;Ljava/lang/Iterable;I)I
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Ljava/io/ByteArrayOutputStream;",
            "TMethodKey;",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;>;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;I)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v9, p2

    move-object/from16 v0, p3

    move/from16 v2, p6

    if-nez p5, :cond_0

    if-nez v2, :cond_0

    const/4 p0, -0x1

    return p0

    .line 1164
    :cond_0
    iget v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->numCodeItemItems:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->numCodeItemItems:I

    .line 1166
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 1168
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v10

    .line 1170
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v3, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getRegisterCount(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1172
    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v4, v0}, Lorg/jf/dexlib2/writer/ClassSection;->getMethodAccessFlags(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/AccessFlags;->isSet(I)Z

    move-result v3

    .line 1173
    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    iget-object v6, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    .line 1174
    invoke-interface {v6, v0}, Lorg/jf/dexlib2/writer/MethodSection;->getPrototype(Ljava/lang/Object;)Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v0

    invoke-interface {v5, v0}, Lorg/jf/dexlib2/writer/ProtoSection;->getParameters(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1173
    invoke-interface {v4, v0}, Lorg/jf/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    .line 1176
    invoke-static {v0, v3}, Lorg/jf/dexlib2/util/MethodUtil;->getParameterRegisterCount(Ljava/util/Collection;Z)I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    const/4 v11, 0x0

    if-eqz p5, :cond_f

    .line 1179
    invoke-static/range {p4 .. p4}, Lorg/jf/dexlib2/writer/util/TryListBuilder;->massageTryBlocks(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    .line 1183
    invoke-interface/range {p5 .. p5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v11

    move v13, v3

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 1184
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v5

    add-int/2addr v13, v5

    .line 1185
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v5

    iget v5, v5, Lorg/jf/dexlib2/Opcode;->referenceType:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_3

    .line 1188
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1189
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 1190
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v6

    .line 1191
    invoke-static {v6}, Lorg/jf/dexlib2/util/InstructionUtil;->isInvokePolymorphic(Lorg/jf/dexlib2/Opcode;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1192
    check-cast v4, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v4

    goto :goto_1

    .line 1194
    :cond_2
    invoke-static {v6}, Lorg/jf/dexlib2/util/InstructionUtil;->isInvokeStatic(Lorg/jf/dexlib2/Opcode;)Z

    move-result v4

    invoke-static {v5, v4}, Lorg/jf/dexlib2/util/MethodUtil;->getParameterRegisterCount(Lorg/jf/dexlib2/iface/reference/MethodReference;Z)I

    move-result v4

    goto :goto_1

    :cond_3
    const/4 v6, 0x5

    if-ne v5, v6, :cond_4

    .line 1197
    check-cast v4, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v4

    goto :goto_1

    :cond_4
    move v4, v11

    :goto_1
    if-le v4, v3, :cond_1

    move v3, v4

    goto :goto_0

    .line 1204
    :cond_5
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1205
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1206
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1208
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    iget-object v6, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    iget-object v7, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    iget-object v8, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    move-object v1, p1

    .line 1209
    invoke-static/range {v0 .. v8}, Lorg/jf/dexlib2/writer/InstructionWriter;->makeInstructionWriter(Lorg/jf/dexlib2/Opcodes;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/StringSection;Lorg/jf/dexlib2/writer/TypeSection;Lorg/jf/dexlib2/writer/FieldSection;Lorg/jf/dexlib2/writer/MethodSection;Lorg/jf/dexlib2/writer/ProtoSection;Lorg/jf/dexlib2/writer/MethodHandleSection;Lorg/jf/dexlib2/writer/CallSiteSection;)Lorg/jf/dexlib2/writer/InstructionWriter;

    move-result-object v0

    .line 1212
    invoke-virtual {p1, v13}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1214
    invoke-interface/range {p5 .. p5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v11

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 1216
    :try_start_0
    sget-object v5, Lorg/jf/dexlib2/writer/DexWriter$5;->$SwitchMap$org$jf$dexlib2$Format:[I

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v6

    iget-object v6, v6, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    invoke-virtual {v6}, Lorg/jf/dexlib2/Format;->ordinal()I

    move-result v6

    aget v5, v5, v6

    packed-switch v5, :pswitch_data_0

    .line 1326
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    goto/16 :goto_4

    .line 1323
    :pswitch_0
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;)V

    goto/16 :goto_3

    .line 1320
    :pswitch_1
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;)V

    goto/16 :goto_3

    .line 1317
    :pswitch_2
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;)V

    goto/16 :goto_3

    .line 1314
    :pswitch_3
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;)V

    goto/16 :goto_3

    .line 1311
    :pswitch_4
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction4rcc;)V

    goto/16 :goto_3

    .line 1308
    :pswitch_5
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction45cc;)V

    goto/16 :goto_3

    .line 1305
    :pswitch_6
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rms;)V

    goto/16 :goto_3

    .line 1302
    :pswitch_7
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rmi;)V

    goto/16 :goto_3

    .line 1299
    :pswitch_8
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;)V

    goto/16 :goto_3

    .line 1296
    :pswitch_9
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction35ms;)V

    goto/16 :goto_3

    .line 1293
    :pswitch_a
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction35mi;)V

    goto/16 :goto_3

    .line 1290
    :pswitch_b
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;)V

    goto/16 :goto_3

    .line 1287
    :pswitch_c
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;)V

    goto/16 :goto_3

    .line 1284
    :pswitch_d
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction31t;)V

    goto/16 :goto_3

    .line 1281
    :pswitch_e
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;)V

    goto/16 :goto_3

    .line 1278
    :pswitch_f
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;)V

    goto/16 :goto_3

    .line 1275
    :pswitch_10
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction30t;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction30t;)V

    goto/16 :goto_3

    .line 1272
    :pswitch_11
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;)V

    goto/16 :goto_3

    .line 1269
    :pswitch_12
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;)V

    goto/16 :goto_3

    .line 1266
    :pswitch_13
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;)V

    goto/16 :goto_3

    .line 1263
    :pswitch_14
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;)V

    goto/16 :goto_3

    .line 1260
    :pswitch_15
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22cs;)V

    goto :goto_3

    .line 1257
    :pswitch_16
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;)V

    goto :goto_3

    .line 1254
    :pswitch_17
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;)V

    goto :goto_3

    .line 1251
    :pswitch_18
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;)V

    goto :goto_3

    .line 1248
    :pswitch_19
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;)V

    goto :goto_3

    .line 1245
    :pswitch_1a
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;)V

    goto :goto_3

    .line 1242
    :pswitch_1b
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;)V

    goto :goto_3

    .line 1239
    :pswitch_1c
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;)V

    goto :goto_3

    .line 1236
    :pswitch_1d
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;)V

    goto :goto_3

    .line 1233
    :pswitch_1e
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction20bc;)V

    goto :goto_3

    .line 1230
    :pswitch_1f
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;)V

    goto :goto_3

    .line 1227
    :pswitch_20
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;)V

    goto :goto_3

    .line 1224
    :pswitch_21
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;)V

    goto :goto_3

    .line 1221
    :pswitch_22
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10x;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction10x;)V

    goto :goto_3

    .line 1218
    :pswitch_23
    move-object v5, v4

    check-cast v5, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;

    invoke-virtual {v0, v5}, Lorg/jf/dexlib2/writer/InstructionWriter;->write(Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1332
    :goto_3
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v4

    add-int/2addr v3, v4

    goto/16 :goto_2

    .line 1326
    :goto_4
    :try_start_1
    const-string v0, "Unsupported instruction format: %s"

    .line 1327
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    iget-object v1, v1, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 1330
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Error while writing instruction at code offset 0x%x"

    invoke-direct {v0, p0, v2, v1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 1335
    :cond_6
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_e

    .line 1336
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 1339
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1340
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/TryBlock;

    .line 1341
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 1343
    :cond_7
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-static {v9, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    .line 1345
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/TryBlock;

    .line 1346
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v4

    .line 1347
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v5

    add-int/2addr v5, v4

    sub-int/2addr v5, v4

    .line 1351
    invoke-virtual {p1, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1352
    invoke-virtual {p1, v5}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1354
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v4, :cond_c

    .line 1358
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 1359
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eqz v5, :cond_9

    .line 1361
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    goto :goto_6

    .line 1364
    :cond_9
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1365
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {p1, v5}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1366
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v5

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1369
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 1370
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v5

    add-int/lit8 v6, v4, -0x1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/ExceptionHandler;

    .line 1371
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_a

    mul-int/lit8 v4, v4, -0x1

    add-int/lit8 v4, v4, 0x1

    .line 1376
    :cond_a
    invoke-static {v9, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeSleb128(Ljava/io/OutputStream;I)V

    .line 1377
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ExceptionHandler;

    .line 1378
    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v5, v4}, Lorg/jf/dexlib2/writer/ClassSection;->getExceptionType(Lorg/jf/dexlib2/iface/ExceptionHandler;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 1380
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v4

    if-eqz v5, :cond_b

    .line 1384
    iget-object v6, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v6, v5}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v9, v5}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    .line 1385
    invoke-static {v9, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    goto :goto_7

    .line 1388
    :cond_b
    invoke-static {v9, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    goto :goto_7

    .line 1355
    :cond_c
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const-string v0, "No exception handlers for the try block!"

    new-array v1, v11, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 1394
    :cond_d
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-lez p0, :cond_e

    .line 1395
    invoke-virtual {v9, p1}, Ljava/io/ByteArrayOutputStream;->writeTo(Ljava/io/OutputStream;)V

    .line 1396
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->reset()V

    :cond_e
    return v10

    .line 1401
    :cond_f
    invoke-virtual {p1, v11}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1402
    invoke-virtual {p1, v11}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1403
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1404
    invoke-virtual {p1, v11}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return v10

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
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

.method private writeDebugAndCodeItems(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/io/DeferredOutputStream;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v8, p2

    .line 1002
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1003
    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v2

    iput v2, v1, Lorg/jf/dexlib2/writer/DexWriter;->debugSectionOffset:I

    .line 1004
    new-instance v9, Lorg/jf/dexlib2/writer/DebugWriter;

    iget-object v2, v1, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v4, v1, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-direct {v9, v2, v4, v0}, Lorg/jf/dexlib2/writer/DebugWriter;-><init>(Lorg/jf/dexlib2/writer/StringSection;Lorg/jf/dexlib2/writer/TypeSection;Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 1007
    new-instance v2, Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v4, 0x0

    invoke-direct {v2, v8, v4}, Lorg/jf/dexlib2/writer/DexDataWriter;-><init>(Ljava/io/OutputStream;I)V

    .line 1009
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v10

    .line 1011
    iget-object v4, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v4}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedClasses()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Comparable;

    .line 1012
    iget-object v5, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v5, v4}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedDirectMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v5

    .line 1013
    iget-object v6, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v6, v4}, Lorg/jf/dexlib2/writer/ClassSection;->getSortedVirtualMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    .line 1015
    invoke-static {v5, v4}, Lorg/jf/util/collection/Iterables;->concat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object v4

    .line 1017
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1018
    iget-object v5, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 1019
    invoke-interface {v5, v4}, Lorg/jf/dexlib2/writer/ClassSection;->getTryBlocks(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 1020
    iget-object v6, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v6, v4}, Lorg/jf/dexlib2/writer/ClassSection;->getInstructions(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object v6

    .line 1021
    iget-object v7, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v7, v4}, Lorg/jf/dexlib2/writer/ClassSection;->getDebugItems(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object v7

    if-eqz v6, :cond_2

    .line 1023
    iget-object v13, v1, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v13}, Lorg/jf/dexlib2/writer/StringSection;->hasJumboIndexes()Z

    move-result v13

    if-eqz v13, :cond_2

    .line 1025
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 1026
    invoke-interface {v14}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v15

    move-object/from16 v16, v2

    sget-object v2, Lorg/jf/dexlib2/Opcode;->CONST_STRING:Lorg/jf/dexlib2/Opcode;

    if-ne v15, v2, :cond_1

    .line 1027
    iget-object v2, v1, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    check-cast v14, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1028
    invoke-interface {v14}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v14

    check-cast v14, Lorg/jf/dexlib2/iface/reference/StringReference;

    .line 1027
    invoke-interface {v2, v14}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Lorg/jf/dexlib2/iface/reference/StringReference;)I

    move-result v2

    const/high16 v14, 0x10000

    if-lt v2, v14, :cond_1

    .line 1036
    iget-object v2, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 1037
    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/ClassSection;->makeMutableMethodImplementation(Ljava/lang/Object;)Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    move-result-object v2

    .line 1038
    invoke-direct {v1, v2}, Lorg/jf/dexlib2/writer/DexWriter;->fixInstructions(Lorg/jf/dexlib2/builder/MutableMethodImplementation;)V

    .line 1040
    invoke-virtual {v2}, Lorg/jf/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v6

    .line 1041
    invoke-virtual {v2}, Lorg/jf/dexlib2/builder/MutableMethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v5

    .line 1042
    invoke-virtual {v2}, Lorg/jf/dexlib2/builder/MutableMethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object v7

    goto :goto_2

    :cond_1
    move-object/from16 v2, v16

    goto :goto_1

    :cond_2
    move-object/from16 v16, v2

    .line 1046
    :goto_2
    iget-object v2, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 1047
    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/ClassSection;->getParameterNames(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object v2

    .line 1046
    invoke-direct {v1, v0, v9, v2, v7}, Lorg/jf/dexlib2/writer/DexWriter;->writeDebugItem(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DebugWriter;Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result v7

    move-object/from16 v2, v16

    .line 1050
    :try_start_0
    invoke-direct/range {v1 .. v7}, Lorg/jf/dexlib2/writer/DexWriter;->writeCodeItem(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;Ljava/util/List;Ljava/lang/Iterable;I)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v16, v2

    const/4 v2, -0x1

    if-eq v5, v2, :cond_3

    .line 1058
    new-instance v2, Lorg/jf/dexlib2/writer/DexWriter$CodeItemOffset;

    const/4 v6, 0x0

    invoke-direct {v2, v4, v5, v6}, Lorg/jf/dexlib2/writer/DexWriter$CodeItemOffset;-><init>(Ljava/lang/Object;ILorg/jf/dexlib2/writer/DexWriter$1;)V

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    move-object/from16 v2, v16

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 1053
    new-instance v2, Lorg/jf/util/ExceptionWithContext;

    iget-object v1, v1, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    .line 1054
    invoke-interface {v1, v4}, Lorg/jf/dexlib2/writer/MethodSection;->getMethodReference(Ljava/lang/Object;)Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "Exception occurred while writing code_item for method %s"

    invoke-direct {v2, v0, v3, v1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v2

    :cond_4
    move-object/from16 v16, v2

    .line 1063
    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 1064
    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v2

    iput v2, v1, Lorg/jf/dexlib2/writer/DexWriter;->codeSectionOffset:I

    .line 1066
    invoke-virtual/range {v16 .. v16}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 1067
    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/writer/io/DeferredOutputStream;->writeTo(Ljava/io/OutputStream;)V

    .line 1068
    invoke-virtual {v8}, Lorg/jf/dexlib2/writer/io/DeferredOutputStream;->close()V

    .line 1070
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/writer/DexWriter$CodeItemOffset;

    .line 1071
    iget-object v3, v1, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    iget-object v4, v2, Lorg/jf/dexlib2/writer/DexWriter$CodeItemOffset;->method:Ljava/lang/Object;

    iget v5, v1, Lorg/jf/dexlib2/writer/DexWriter;->codeSectionOffset:I

    iget v2, v2, Lorg/jf/dexlib2/writer/DexWriter$CodeItemOffset;->codeOffset:I

    add-int/2addr v5, v2

    invoke-interface {v3, v4, v5}, Lorg/jf/dexlib2/writer/ClassSection;->setCodeItemOffset(Ljava/lang/Object;I)V

    goto :goto_3

    :cond_5
    return-void
.end method

.method private writeDebugItem(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DebugWriter;Ljava/lang/Iterable;Ljava/lang/Iterable;)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Lorg/jf/dexlib2/writer/DebugWriter<",
            "TStringKey;TTypeKey;>;",
            "Ljava/lang/Iterable<",
            "+TStringKey;>;",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eqz p3, :cond_1

    .line 1099
    invoke-static {p3}, Lorg/jf/util/collection/Iterables;->size(Ljava/lang/Iterable;)I

    move-result v2

    .line 1101
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v5, v0

    move v4, v1

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_0

    move v4, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    move v2, v0

    move v4, v1

    :cond_2
    if-ne v4, v1, :cond_4

    if-eqz p4, :cond_3

    .line 1110
    invoke-static {p4}, Lorg/jf/util/collection/Iterables;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    return v0

    .line 1114
    :cond_4
    iget v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    .line 1116
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    if-eqz p4, :cond_6

    .line 1120
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/debug/DebugItem;

    .line 1121
    instance-of v5, v4, Lorg/jf/dexlib2/iface/debug/LineNumber;

    if-eqz v5, :cond_5

    .line 1122
    check-cast v4, Lorg/jf/dexlib2/iface/debug/LineNumber;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/debug/LineNumber;->getLineNumber()I

    move-result v3

    goto :goto_1

    :cond_6
    move v3, v0

    .line 1127
    :goto_1
    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 1129
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    if-eqz p3, :cond_7

    .line 1132
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move v4, v0

    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-eq v4, v2, :cond_7

    add-int/lit8 v4, v4, 0x1

    .line 1137
    iget-object v6, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v6, v5}, Lorg/jf/dexlib2/writer/StringSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p1, v5}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    goto :goto_2

    :cond_7
    if-eqz p4, :cond_8

    .line 1142
    invoke-virtual {p2, v3}, Lorg/jf/dexlib2/writer/DebugWriter;->reset(I)V

    .line 1144
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_3
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_8

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lorg/jf/dexlib2/iface/debug/DebugItem;

    .line 1145
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v2, p2, p4}, Lorg/jf/dexlib2/writer/ClassSection;->writeDebugItem(Lorg/jf/dexlib2/writer/DebugWriter;Lorg/jf/dexlib2/iface/debug/DebugItem;)V

    goto :goto_3

    .line 1149
    :cond_8
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    return v1
.end method

.method private writeEncodedArrays(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 814
    new-instance v0, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;-><init>(Lorg/jf/dexlib2/writer/DexWriter;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexWriter$1;)V

    .line 815
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    iput v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySectionOffset:I

    .line 817
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    invoke-interface {v1}, Lorg/jf/dexlib2/writer/EncodedArraySection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 818
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 819
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3, v2}, Lorg/jf/dexlib2/writer/EncodedArraySection;->getEncodedValueList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 820
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 821
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 822
    invoke-virtual {p0, v0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeEncodedValue(Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeEncodedFields(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Ljava/util/Collection<",
            "+TFieldKey;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 772
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 773
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/FieldSection;->getFieldIndex(Ljava/lang/Object;)I

    move-result v2

    .line 774
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v3, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getFieldHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    .line 775
    iput-boolean v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    :cond_0
    sub-int v0, v2, v0

    .line 777
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 778
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v0, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getFieldAccessFlags(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    move v0, v2

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeEncodedMethods(Lorg/jf/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Ljava/util/Collection<",
            "+TMethodKey;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 786
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 787
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/MethodSection;->getMethodIndex(Ljava/lang/Object;)I

    move-result v2

    .line 788
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v3, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getMethodHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    .line 789
    iput-boolean v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    :cond_0
    sub-int v0, v2, v0

    .line 791
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 792
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v0, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getMethodAccessFlags(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 793
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v0, v1}, Lorg/jf/dexlib2/writer/ClassSection;->getCodeItemOffset(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    move v0, v2

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeFields(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 463
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    .line 466
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/FieldSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 467
    invoke-static {}, Lorg/jf/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 469
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    add-int/lit8 v3, v1, 0x1

    .line 470
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 472
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/FieldSection;->getDefiningClass(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 473
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/FieldSection;->getFieldType(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 474
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/FieldSection;->getName(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v1, v3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeHeader(Lorg/jf/dexlib2/writer/DexDataWriter;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1529
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->opcodes:Lorg/jf/dexlib2/Opcodes;

    iget v0, v0, Lorg/jf/dexlib2/Opcodes;->api:I

    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/raw/HeaderItem;->getMagicForApi(I)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write([B)V

    const/4 v0, 0x0

    .line 1532
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const/16 v1, 0x14

    .line 1535
    new-array v1, v1, [B

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write([B)V

    .line 1537
    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const/16 v1, 0x70

    .line 1538
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const v1, 0x12345678

    .line 1539
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1542
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1543
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1546
    iget v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->mapSectionOffset:I

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1550
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/StringSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter;->writeSectionInfo(Lorg/jf/dexlib2/writer/DexDataWriter;II)V

    .line 1551
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/TypeSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter;->writeSectionInfo(Lorg/jf/dexlib2/writer/DexDataWriter;II)V

    .line 1552
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/ProtoSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter;->writeSectionInfo(Lorg/jf/dexlib2/writer/DexDataWriter;II)V

    .line 1553
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/FieldSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter;->writeSectionInfo(Lorg/jf/dexlib2/writer/DexDataWriter;II)V

    .line 1554
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/MethodSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter;->writeSectionInfo(Lorg/jf/dexlib2/writer/DexDataWriter;II)V

    .line 1555
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/ClassSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lorg/jf/dexlib2/writer/DexWriter;->writeSectionInfo(Lorg/jf/dexlib2/writer/DexDataWriter;II)V

    sub-int/2addr p3, p2

    .line 1558
    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1559
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void
.end method

.method private writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1477
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 1478
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->mapSectionOffset:I

    .line 1479
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->calcNumItems()I

    move-result v0

    .line 1481
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1484
    invoke-direct {p0, p1, v0, v1, v0}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1485
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/StringSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    invoke-direct {p0, p1, v1, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1486
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/TypeSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSectionOffset:I

    const/4 v3, 0x2

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1487
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/ProtoSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSectionOffset:I

    const/4 v3, 0x3

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1488
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/FieldSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    const/4 v3, 0x4

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1489
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/MethodSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSectionOffset:I

    const/4 v3, 0x5

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1490
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/ClassSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    const/4 v3, 0x6

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1491
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/CallSiteSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSectionOffset:I

    const/4 v3, 0x7

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1492
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSectionOffset:I

    const/16 v3, 0x8

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1496
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/StringSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringDataSectionOffset:I

    const/16 v3, 0x2002

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1497
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/TypeListSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSectionOffset:I

    const/16 v3, 0x1001

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1498
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySection:Lorg/jf/dexlib2/writer/EncodedArraySection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/EncodedArraySection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->encodedArraySectionOffset:I

    const/16 v3, 0x2005

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1500
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/AnnotationSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSectionOffset:I

    const/16 v3, 0x2004

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1501
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSection:Lorg/jf/dexlib2/writer/AnnotationSetSection;

    .line 1502
    invoke-interface {v0}, Lorg/jf/dexlib2/writer/AnnotationSetSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v2

    add-int/2addr v0, v2

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    const/16 v3, 0x1003

    .line 1501
    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1504
    iget v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationSetRefSectionOffset:I

    const/16 v3, 0x1002

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1505
    iget v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->annotationDirectorySectionOffset:I

    const/16 v3, 0x2006

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1507
    iget v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->debugSectionOffset:I

    const/16 v3, 0x2003

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1508
    iget v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numCodeItemItems:I

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->codeSectionOffset:I

    const/16 v3, 0x2001

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1509
    iget v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->numClassDataItems:I

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->classDataSectionOffset:I

    const/16 v3, 0x2000

    invoke-direct {p0, p1, v3, v0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    .line 1511
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->shouldWriteHiddenApiRestrictions()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0xf000

    .line 1512
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->hiddenApiRestrictionsOffset:I

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    :cond_0
    const/16 v0, 0x1000

    .line 1515
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->mapSectionOffset:I

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V

    return-void
.end method

.method private writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p3, :cond_0

    .line 1520
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    const/4 p0, 0x0

    .line 1521
    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1522
    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1523
    invoke-virtual {p1, p4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    :cond_0
    return-void
.end method

.method private writeMethodHandles(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 733
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSectionOffset:I

    .line 737
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    add-int/lit8 v4, v2, 0x1

    .line 738
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 739
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    .line 740
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v3

    invoke-virtual {p1, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 741
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 743
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 760
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    .line 761
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Invalid method handle type: %d"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 756
    :pswitch_0
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    .line 757
    invoke-interface {v5, v2}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getMethodReference(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/iface/reference/MethodReference;

    move-result-object v2

    .line 756
    invoke-interface {v3, v2}, Lorg/jf/dexlib2/writer/MethodSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    goto :goto_1

    .line 748
    :pswitch_1
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    .line 749
    invoke-interface {v5, v2}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getFieldReference(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object v2

    .line 748
    invoke-interface {v3, v2}, Lorg/jf/dexlib2/writer/FieldSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    .line 764
    :goto_1
    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 765
    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    move v2, v4

    goto :goto_0

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private writeMethods(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 479
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSectionOffset:I

    .line 482
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/MethodSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 483
    invoke-static {}, Lorg/jf/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 485
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    add-int/lit8 v3, v1, 0x1

    .line 486
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 488
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/MethodSection;->getDefiningClass(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 489
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/MethodSection;->getPrototype(Lorg/jf/dexlib2/iface/reference/MethodReference;)Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v4

    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/ProtoSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 490
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/MethodSection;->getName(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v1, v3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeProtos(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 447
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSectionOffset:I

    .line 450
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/ProtoSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 451
    invoke-static {}, Lorg/jf/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 453
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    add-int/lit8 v3, v1, 0x1

    .line 454
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    .line 456
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/ProtoSection;->getShorty(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 457
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/ProtoSection;->getReturnType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v2, v4}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 458
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {v4, v1}, Lorg/jf/dexlib2/writer/ProtoSection;->getParameters(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/TypeListSection;->getNullableItemOffset(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v1, v3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeSectionInfo(Lorg/jf/dexlib2/writer/DexDataWriter;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1563
    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    if-lez p2, :cond_0

    .line 1565
    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 1567
    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void
.end method

.method private writeStrings(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 417
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    .line 418
    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringDataSectionOffset:I

    .line 420
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {p0}, Lorg/jf/dexlib2/writer/StringSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p0

    .line 421
    sget-object v0, Lorg/jf/dexlib2/writer/DexWriter;->toStringKeyComparator:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 423
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    add-int/lit8 v3, v1, 0x1

    .line 424
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 426
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 427
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 428
    invoke-virtual {p2, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeString(Ljava/lang/String;)V

    .line 429
    invoke-virtual {p2, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    move v1, v3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeTypeLists(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 799
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 800
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSectionOffset:I

    .line 801
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/TypeListSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 802
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->align()V

    .line 803
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 805
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeListSection:Lorg/jf/dexlib2/writer/TypeListSection;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/jf/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    .line 806
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 807
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 808
    iget-object v3, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v3, v2}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeTypes(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 434
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSectionOffset:I

    .line 437
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v0}, Lorg/jf/dexlib2/writer/TypeSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->newArrayList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    .line 438
    sget-object v1, Lorg/jf/dexlib2/writer/DexWriter;->toStringKeyComparator:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 440
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    add-int/lit8 v3, v1, 0x1

    .line 441
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v4, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v4, v2}, Lorg/jf/dexlib2/writer/TypeSection;->getString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v1, v2}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v1, v3

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getFieldReferences()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 264
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 265
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {p0}, Lorg/jf/dexlib2/writer/FieldSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 266
    sget-object v2, Lorg/jf/dexlib2/formatter/DexFormatter;->INSTANCE:Lorg/jf/dexlib2/formatter/DexFormatter;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/formatter/DexFormatter;->getFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getMethodReferences()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 255
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 256
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {p0}, Lorg/jf/dexlib2/writer/MethodSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 257
    sget-object v2, Lorg/jf/dexlib2/formatter/DexFormatter;->INSTANCE:Lorg/jf/dexlib2/formatter/DexFormatter;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    invoke-virtual {v2, v1}, Lorg/jf/dexlib2/formatter/DexFormatter;->getMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected abstract getSectionProvider()Lorg/jf/dexlib2/writer/DexWriter$SectionProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/writer/DexWriter<",
            "TStringKey;TStringRef;TTypeKey;TTypeRef;TProtoRefKey;TFieldRefKey;TMethodRefKey;TClassKey;TCallSiteKey;TMethodHandleKey;TAnnotationKey;TAnnotationSetKey;TType",
            "ListKey;",
            "TFieldKey;TMethodKey;TEncodedArrayKey;TEncodedValue;TAnnotationElement;TStringSectionType;TTypeSectionType;TProtoSectionType;TFieldSectionType;TMethodSectionType;TClassSectionType;TCallSiteSectionType;TMethodHandleSectionType;TType",
            "ListSectionType;",
            "TAnnotationSectionType;TAnnotationSetSectionType;TEncodedArraySectionType;>.SectionProvider;"
        }
    .end annotation
.end method

.method public getTypeReferences()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 273
    invoke-static {}, Lorg/jf/util/collection/ListUtil;->newArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 274
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {p0}, Lorg/jf/dexlib2/writer/TypeSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 275
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public hasOverflowed()Z
    .locals 1

    const/high16 v0, 0x10000

    .line 289
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/writer/DexWriter;->hasOverflowed(I)Z

    move-result p0

    return p0
.end method

.method public hasOverflowed(I)Z
    .locals 4

    .line 299
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter;->overflowableSections:[Lorg/jf/dexlib2/writer/IndexSection;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 300
    invoke-interface {v3}, Lorg/jf/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v3

    if-le v3, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method protected abstract writeEncodedValue(Lorg/jf/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexWriter<",
            "TStringKey;TStringRef;TTypeKey;TTypeRef;TProtoRefKey;TFieldRefKey;TMethodRefKey;TClassKey;TCallSiteKey;TMethodHandleKey;TAnnotationKey;TAnnotationSetKey;TType",
            "ListKey;",
            "TFieldKey;TMethodKey;TEncodedArrayKey;TEncodedValue;TAnnotationElement;TStringSectionType;TTypeSectionType;TProtoSectionType;TFieldSectionType;TMethodSectionType;TClassSectionType;TCallSiteSectionType;TMethodHandleSectionType;TType",
            "ListSectionType;",
            "TAnnotationSectionType;TAnnotationSetSectionType;TEncodedArraySectionType;>.InternalEncodedValueWriter;TEncodedValue;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 306
    invoke-static {}, Lorg/jf/dexlib2/writer/io/MemoryDeferredOutputStream;->getFactory()Lorg/jf/dexlib2/writer/io/DeferredOutputStreamFactory;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/jf/dexlib2/writer/DexWriter;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;Lorg/jf/dexlib2/writer/io/DeferredOutputStreamFactory;)V

    return-void
.end method

.method public writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;Lorg/jf/dexlib2/writer/io/DeferredOutputStreamFactory;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 312
    :try_start_0
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter;->getDataSectionOffset()I

    move-result v0

    const/4 v1, 0x0

    .line 313
    invoke-static {p1, v1}, Lorg/jf/dexlib2/writer/DexWriter;->outputAt(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object v1

    const/16 v2, 0x70

    .line 314
    invoke-static {p1, v2}, Lorg/jf/dexlib2/writer/DexWriter;->outputAt(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object v2

    .line 315
    invoke-static {p1, v0}, Lorg/jf/dexlib2/writer/DexWriter;->outputAt(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 318
    :try_start_1
    invoke-direct {p0, v2, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeStrings(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 319
    invoke-direct {p0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeTypes(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 320
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeTypeLists(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 321
    invoke-direct {p0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeProtos(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 322
    invoke-direct {p0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeFields(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 323
    invoke-direct {p0, v2}, Lorg/jf/dexlib2/writer/DexWriter;->writeMethods(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 326
    invoke-virtual {v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v4

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 327
    invoke-interface {v5}, Lorg/jf/dexlib2/writer/ClassSection;->getItemCount()I

    move-result v5

    shl-int/lit8 v5, v5, 0x5

    add-int/2addr v4, v5

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->callSiteSection:Lorg/jf/dexlib2/writer/CallSiteSection;

    .line 328
    invoke-interface {v5}, Lorg/jf/dexlib2/writer/CallSiteSection;->getItemCount()I

    move-result v5

    shl-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    .line 326
    invoke-static {p1, v4}, Lorg/jf/dexlib2/writer/DexWriter;->outputAt(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 330
    :try_start_2
    invoke-direct {p0, v4}, Lorg/jf/dexlib2/writer/DexWriter;->writeMethodHandles(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 332
    :try_start_3
    invoke-virtual {v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 336
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeEncodedArrays(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 339
    invoke-virtual {v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v4

    iget-object v5, p0, Lorg/jf/dexlib2/writer/DexWriter;->classSection:Lorg/jf/dexlib2/writer/ClassSection;

    .line 340
    invoke-interface {v5}, Lorg/jf/dexlib2/writer/ClassSection;->getItemCount()I

    move-result v5

    shl-int/lit8 v5, v5, 0x5

    add-int/2addr v4, v5

    .line 339
    invoke-static {p1, v4}, Lorg/jf/dexlib2/writer/DexWriter;->outputAt(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 342
    :try_start_4
    invoke-direct {p0, v4}, Lorg/jf/dexlib2/writer/DexWriter;->writeCallSites(Lorg/jf/dexlib2/writer/DexDataWriter;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 344
    :try_start_5
    invoke-virtual {v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 347
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeAnnotations(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 348
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeAnnotationSets(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 349
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeAnnotationSetRefs(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 350
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeAnnotationDirectories(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 351
    invoke-interface {p2}, Lorg/jf/dexlib2/writer/io/DeferredOutputStreamFactory;->makeDeferredOutputStream()Lorg/jf/dexlib2/writer/io/DeferredOutputStream;

    move-result-object p2

    invoke-direct {p0, v3, p2}, Lorg/jf/dexlib2/writer/DexWriter;->writeDebugAndCodeItems(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/io/DeferredOutputStream;)V

    .line 352
    invoke-direct {p0, p1, v2, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeClasses(Lorg/jf/dexlib2/writer/io/DexDataStore;Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 354
    invoke-direct {p0, v3}, Lorg/jf/dexlib2/writer/DexWriter;->writeMapItem(Lorg/jf/dexlib2/writer/DexDataWriter;)V

    .line 355
    invoke-virtual {v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result p2

    invoke-direct {p0, v1, v0, p2}, Lorg/jf/dexlib2/writer/DexWriter;->writeHeader(Lorg/jf/dexlib2/writer/DexDataWriter;II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 357
    :try_start_6
    invoke-virtual {v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 358
    invoke-virtual {v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 359
    invoke-virtual {v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 361
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DexWriter;->updateSignature(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 362
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DexWriter;->updateChecksum(Lorg/jf/dexlib2/writer/io/DexDataStore;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 364
    invoke-interface {p1}, Lorg/jf/dexlib2/writer/io/DexDataStore;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 344
    :try_start_7
    invoke-virtual {v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 345
    throw p0

    :catchall_1
    move-exception p0

    .line 332
    invoke-virtual {v4}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 333
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p0

    .line 357
    :try_start_8
    invoke-virtual {v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 358
    invoke-virtual {v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 359
    invoke-virtual {v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 360
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception p0

    .line 364
    invoke-interface {p1}, Lorg/jf/dexlib2/writer/io/DexDataStore;->close()V

    .line 365
    throw p0
.end method
