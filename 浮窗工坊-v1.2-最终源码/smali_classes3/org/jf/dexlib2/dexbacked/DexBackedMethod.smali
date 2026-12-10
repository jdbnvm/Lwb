.class public Lorg/jf/dexlib2/dexbacked/DexBackedMethod;
.super Lorg/jf/dexlib2/base/reference/BaseMethodReference;
.source "DexBackedMethod.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/Method;


# instance fields
.field public final accessFlags:I

.field public final classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

.field private final codeOffset:I

.field public final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

.field private final hiddenApiRestrictions:I

.field private final methodAnnotationSetOffset:I

.field private methodIdItemOffset:I

.field public final methodIndex:I

.field private final parameterAnnotationSetListOffset:I

.field private parametersOffset:I

.field private protoIdItemOffset:I

.field private final startOffset:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;II)V
    .locals 1

    .line 81
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodReference;-><init>()V

    const/4 v0, -0x1

    .line 75
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->parametersOffset:I

    .line 82
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 83
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    .line 84
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->startOffset:I

    .line 88
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    move-result p1

    add-int/2addr p1, p4

    .line 89
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIndex:I

    .line 90
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->accessFlags:I

    .line 91
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->codeOffset:I

    .line 92
    iput p5, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->hiddenApiRestrictions:I

    const/4 p1, 0x0

    .line 94
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodAnnotationSetOffset:I

    .line 95
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->parameterAnnotationSetListOffset:I

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;ILorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V
    .locals 1

    .line 104
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseMethodReference;-><init>()V

    const/4 v0, -0x1

    .line 75
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->parametersOffset:I

    .line 105
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 106
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    .line 107
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->startOffset:I

    .line 111
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    move-result p1

    add-int/2addr p1, p4

    .line 112
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIndex:I

    .line 113
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p3

    iput p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->accessFlags:I

    .line 114
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->codeOffset:I

    .line 115
    iput p7, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->hiddenApiRestrictions:I

    .line 117
    invoke-interface {p5, p1}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;->seekTo(I)I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodAnnotationSetOffset:I

    .line 118
    invoke-interface {p6, p1}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;->seekTo(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->parameterAnnotationSetListOffset:I

    return-void
.end method

.method private getMethodIdItemOffset()I
    .locals 2

    .line 225
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIdItemOffset:I

    if-nez v0, :cond_0

    .line 226
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIndex:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIdItemOffset:I

    :cond_0
    return v0
.end method

.method private getParametersOffset()I
    .locals 2

    .line 240
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->parametersOffset:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 241
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    .line 242
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getProtoIdItemOffset()I

    move-result v1

    add-int/lit8 v1, v1, 0x8

    .line 241
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->parametersOffset:I

    :cond_0
    return v0
.end method

.method private getProtoIdItemOffset()I
    .locals 2

    .line 232
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->protoIdItemOffset:I

    if-nez v0, :cond_0

    .line 233
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getMethodIdItemOffset()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v0

    .line 234
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getProtoSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->protoIdItemOffset:I

    :cond_0
    return v0
.end method

.method public static skipMethods(Lorg/jf/dexlib2/dexbacked/DexReader;I)V
    .locals 1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 255
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    .line 256
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    .line 257
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 126
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->accessFlags:I

    return p0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodAnnotationSetOffset:I

    invoke-static {v0, p0}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory;->getAnnotations(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 124
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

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

    .line 208
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->hiddenApiRestrictions:I

    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

    .line 209
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0

    .line 211
    :cond_0
    invoke-static {p0}, Lorg/jf/dexlib2/HiddenApiRestriction;->getAllFlags(I)Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method public getImplementation()Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;
    .locals 2

    .line 218
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->codeOffset:I

    if-lez v0, :cond_0

    .line 219
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1, v1, p0, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->createMethodImplementation(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexBackedMethod;I)Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;
    .locals 0

    .line 57
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getImplementation()Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;

    move-result-object p0

    return-object p0
.end method

.method public getMethodIndex()I
    .locals 0

    .line 121
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIndex:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 131
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 132
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getMethodIdItemOffset()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v1, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    .line 131
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getParameterAnnotations()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedAnnotation;",
            ">;>;"
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->parameterAnnotationSetListOffset:I

    invoke-static {v0, p0}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory;->getParameterAnnotations(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getParameterNames()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 172
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getImplementation()Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 174
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getParameterNames(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 176
    :cond_0
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/util/collection/EmptySet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getParameterTypes()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 182
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getParametersOffset()I

    move-result v0

    if-lez v0, :cond_0

    .line 184
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x4

    .line 186
    new-instance v2, Lorg/jf/dexlib2/dexbacked/DexBackedMethod$2;

    invoke-direct {v2, p0, v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod$2;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedMethod;II)V

    return-object v2

    .line 196
    :cond_0
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation

    .line 145
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getParametersOffset()I

    move-result v0

    if-lez v0, :cond_0

    .line 147
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    .line 149
    new-instance v1, Lorg/jf/dexlib2/dexbacked/DexBackedMethod$1;

    invoke-direct {v1, p0, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod$1;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedMethod;Ljava/util/List;)V

    return-object v1

    .line 162
    :cond_0
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 2

    .line 138
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 139
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getProtoIdItemOffset()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v1, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    .line 138
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getSize()I
    .locals 3

    .line 272
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->startOffset:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object v0

    .line 273
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    .line 274
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    .line 275
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    .line 276
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->startOffset:I

    sub-int/2addr v0, v1

    .line 278
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->getImplementation()Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 280
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;->getSize()I

    move-result v1

    add-int/2addr v0, v1

    .line 283
    :cond_0
    new-instance v1, Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodReference;

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethod;->methodIndex:I

    invoke-direct {v1, v2, p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodReference;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V

    .line 284
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodReference;->getSize()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
