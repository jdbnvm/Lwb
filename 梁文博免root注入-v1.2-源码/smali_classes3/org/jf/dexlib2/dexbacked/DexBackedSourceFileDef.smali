.class public Lorg/jf/dexlib2/dexbacked/DexBackedSourceFileDef;
.super Ljava/lang/Object;


# instance fields
.field private final classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedSourceFileDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    return-void
.end method

.method private getIndex()I
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedSourceFileDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedSourceFileDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->classDefOffset:I

    add-int/lit8 p0, p0, 0x10

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readOptionalUint(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public getDexString()Lorg/jf/dexlib2/dexbacked/model/DexString;
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedSourceFileDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDexStringSection()Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    move-result-object v0

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedSourceFileDef;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedSourceFileDef;->getDexString()Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
