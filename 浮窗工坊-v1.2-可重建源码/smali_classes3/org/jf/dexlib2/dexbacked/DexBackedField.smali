.class public Lorg/jf/dexlib2/dexbacked/DexBackedField;
.super Lorg/jf/dexlib2/base/reference/BaseFieldReference;
.source "DexBackedField.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/Field;


# instance fields
.field public final accessFlags:I

.field public final annotationSetOffset:I

.field public final classDef:Lorg/jf/dexlib2/iface/ClassDef;

.field public final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

.field private fieldIdItemOffset:I

.field public final fieldIndex:I

.field private final hiddenApiRestrictions:I

.field public final initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

.field private final initialValueOffset:I

.field private final startOffset:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;ILorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;",
            "Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;",
            "I",
            "Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;",
            "I)V"
        }
    .end annotation

    .line 97
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 98
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 99
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 103
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    .line 104
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    move-result p1

    add-int/2addr p1, p4

    .line 105
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    .line 106
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->accessFlags:I

    .line 108
    invoke-interface {p5, p1}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;->seekTo(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->annotationSetOffset:I

    const/4 p1, 0x0

    .line 109
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    const/4 p1, 0x0

    .line 110
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    .line 111
    iput p6, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->hiddenApiRestrictions:I

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;ILorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;",
            "Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;",
            "I",
            "Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;",
            "Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;",
            "I)V"
        }
    .end annotation

    .line 75
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 76
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 77
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 81
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    .line 82
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    move-result p1

    add-int/2addr p1, p4

    .line 83
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    .line 84
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->accessFlags:I

    .line 86
    invoke-interface {p6, p1}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;->seekTo(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->annotationSetOffset:I

    .line 87
    invoke-virtual {p5}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getReaderOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    .line 88
    invoke-virtual {p5}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    .line 89
    iput p7, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->hiddenApiRestrictions:I

    return-void
.end method

.method private getFieldIdItemOffset()I
    .locals 2

    .line 169
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIdItemOffset:I

    if-nez v0, :cond_0

    .line 170
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getFieldSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIdItemOffset:I

    :cond_0
    return v0
.end method

.method public static skipFields(Lorg/jf/dexlib2/dexbacked/DexReader;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;I)V"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 163
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    .line 164
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 132
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->accessFlags:I

    return p0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedAnnotation;",
            ">;"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->annotationSetOffset:I

    invoke-static {v0, p0}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory;->getAnnotations(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 130
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getHiddenApiRestrictions()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    .line 148
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->hiddenApiRestrictions:I

    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

    .line 149
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0

    .line 151
    :cond_0
    invoke-static {p0}, Lorg/jf/dexlib2/HiddenApiRestriction;->getAllFlags(I)Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method public getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 0

    .line 136
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 117
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 118
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedField;->getFieldIdItemOffset()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v1, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    .line 117
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getSize()I
    .locals 3

    .line 185
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    .line 187
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    .line 188
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v1

    iget v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    sub-int/2addr v1, v2

    .line 190
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedField;->getAnnotations()Ljava/util/Set;

    move-result-object v2

    .line 191
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x8

    .line 195
    :cond_0
    iget v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    if-lez v2, :cond_1

    .line 196
    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 197
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    if-eqz v2, :cond_1

    .line 198
    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/value/DexBackedEncodedValue;->skipFrom(Lorg/jf/dexlib2/dexbacked/DexReader;)V

    .line 199
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    sub-int/2addr v0, v2

    add-int/2addr v1, v0

    .line 203
    :cond_1
    new-instance v0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    invoke-direct {v0, v2, p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V

    .line 204
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;->getSize()I

    move-result p0

    add-int/2addr v1, p0

    return v1
.end method

.method public getType()Ljava/lang/String;
    .locals 2

    .line 124
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 125
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedField;->getFieldIdItemOffset()I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    invoke-virtual {v1, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    .line 124
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
