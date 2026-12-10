.class public Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;
.super Ljava/lang/Object;


# instance fields
.field private final classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

.field private final index:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;->index:I

    return-void
.end method


# virtual methods
.method public getDexTypeString()Lorg/jf/dexlib2/dexbacked/model/DexTypeString;
    .locals 3

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget v1, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->classDefOffset:I

    add-int/lit8 v1, v1, 0xc

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v1

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;->classDef:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v2, v2, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeStringSection()Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    move-result-object v2

    add-int/lit8 v1, v1, 0x4

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;->index:I

    shl-int/lit8 p0, p0, 0x1

    add-int/2addr v1, p0

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    invoke-virtual {v2, p0}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->get(I)Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;->getDexTypeString()Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
