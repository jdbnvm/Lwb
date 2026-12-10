.class public Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;
.super Lorg/jf/dexlib2/base/value/BaseAnnotationEncodedValue;
.source "DexBackedAnnotationEncodedValue.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/value/AnnotationEncodedValue;


# instance fields
.field public final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

.field private final dexTypeString:Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

.field private final elementCount:I

.field private final elementsOffset:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseAnnotationEncodedValue;-><init>()V

    .line 57
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 58
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeStringSection()Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    move-result-object p1

    .line 59
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v0

    .line 58
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->dexTypeString:Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    .line 60
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->elementCount:I

    .line 61
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->elementsOffset:I

    .line 62
    invoke-static {p2, p1}, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->skipElements(Lorg/jf/dexlib2/dexbacked/DexReader;I)V

    return-void
.end method

.method private static skipElements(Lorg/jf/dexlib2/dexbacked/DexReader;I)V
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

    .line 73
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    .line 74
    invoke-static {p0}, Lorg/jf/dexlib2/dexbacked/value/DexBackedEncodedValue;->skipFrom(Lorg/jf/dexlib2/dexbacked/DexReader;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static skipFrom(Lorg/jf/dexlib2/dexbacked/DexReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;)V"
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    .line 67
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v0

    .line 68
    invoke-static {p0, v0}, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->skipElements(Lorg/jf/dexlib2/dexbacked/DexReader;I)V

    return-void
.end method


# virtual methods
.method public getDexTypeString()Lorg/jf/dexlib2/dexbacked/model/DexTypeString;
    .locals 0

    .line 84
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->dexTypeString:Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    return-object p0
.end method

.method public getElements()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;",
            ">;"
        }
    .end annotation

    .line 90
    new-instance v0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue$1;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget v2, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->elementsOffset:I

    iget v3, p0, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->elementCount:I

    invoke-direct {v0, p0, v1, v2, v3}, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue$1;-><init>(Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 81
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->getDexTypeString()Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
