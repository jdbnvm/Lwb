.class public Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;
.super Lorg/jf/dexlib2/base/BaseAnnotationElement;
.source "DexBackedAnnotationElement.java"


# instance fields
.field private final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

.field public final nameIndex:I

.field public final value:Lorg/jf/dexlib2/iface/value/EncodedValue;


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

    .line 48
    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseAnnotationElement;-><init>()V

    .line 49
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 50
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;->nameIndex:I

    .line 51
    invoke-static {p1, p2}, Lorg/jf/dexlib2/dexbacked/value/DexBackedEncodedValue;->readFrom(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;->value:Lorg/jf/dexlib2/iface/value/EncodedValue;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 57
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;->getNameDexString()Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameDexString()Lorg/jf/dexlib2/dexbacked/model/DexString;
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDexStringSection()Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;->nameIndex:I

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 0

    .line 65
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedAnnotationElement;->value:Lorg/jf/dexlib2/iface/value/EncodedValue;

    return-object p0
.end method
