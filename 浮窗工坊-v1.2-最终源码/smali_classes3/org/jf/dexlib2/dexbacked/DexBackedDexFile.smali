.class public Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
.super Ljava/lang/Object;
.source "DexBackedDexFile.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;,
        Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;
    }
.end annotation


# instance fields
.field private callSiteSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;",
            ">;"
        }
    .end annotation
.end field

.field private final classCount:I

.field private classSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;",
            ">;"
        }
    .end annotation
.end field

.field private final classStartOffset:I

.field private final dataBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

.field private final dexBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

.field private final dexStringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

.field private final fieldCount:I

.field private fieldSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;",
            ">;"
        }
    .end annotation
.end field

.field private final fieldStartOffset:I

.field private final hiddenApiRestrictionsOffset:I

.field private final mapOffset:I

.field private final methodCount:I

.field private methodHandleSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;",
            ">;"
        }
    .end annotation
.end field

.field private methodSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodReference;",
            ">;"
        }
    .end annotation
.end field

.field private final methodStartOffset:I

.field private final opcodes:Lorg/jf/dexlib2/Opcodes;

.field private final protoCount:I

.field private protoSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;",
            ">;"
        }
    .end annotation
.end field

.field private final protoStartOffset:I

.field private final typeCount:I

.field private final typeStartOffset:I

.field private final typeStringSection:Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/Opcodes;Lorg/jf/dexlib2/dexbacked/DexBuffer;)V
    .locals 1

    .line 196
    iget-object v0, p2, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p2, p2, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    invoke-direct {p0, p1, v0, p2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[BI)V

    return-void
.end method

.method protected constructor <init>(Lorg/jf/dexlib2/Opcodes;Lorg/jf/dexlib2/dexbacked/DexBuffer;Lorg/jf/dexlib2/dexbacked/DexBuffer;IZ)V
    .locals 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 359
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$5;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$5;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 385
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$6;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$6;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 411
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$7;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$7;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 438
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 465
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$9;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$9;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->callSiteSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 496
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodHandleSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 125
    iput-object p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    .line 126
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    const/16 p3, 0x70

    .line 128
    invoke-virtual {p2, p4, p3}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readByteRange(II)[B

    move-result-object p3

    .line 130
    invoke-virtual {p0, p3, p4, p5}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getVersion([BIZ)I

    move-result p3

    if-nez p1, :cond_0

    .line 133
    invoke-virtual {p0, p3}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDefaultOpcodes(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    goto :goto_0

    .line 135
    :cond_0
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    :goto_0
    const/16 p1, 0x38

    .line 138
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    const/16 p3, 0x3c

    .line 139
    invoke-virtual {p2, p3}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p3

    .line 140
    new-instance p4, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    invoke-direct {p4, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;-><init>(I)V

    iput-object p4, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexStringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    const/4 p1, 0x4

    .line 141
    invoke-virtual {p4, p2, p3, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->load(Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V

    const/16 p1, 0x40

    .line 143
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeCount:I

    const/16 p3, 0x44

    .line 144
    invoke-virtual {p2, p3}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p3

    iput p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeStartOffset:I

    .line 146
    new-instance p5, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    invoke-direct {p5, p1}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;-><init>(I)V

    iput-object p5, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeStringSection:Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    .line 147
    invoke-virtual {p5, p2, p3, p4}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->load(Lorg/jf/dexlib2/dexbacked/DexBuffer;ILorg/jf/dexlib2/dexbacked/model/DexStringSection;)V

    const/16 p1, 0x48

    .line 149
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoCount:I

    const/16 p1, 0x4c

    .line 150
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoStartOffset:I

    const/16 p1, 0x50

    .line 151
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldCount:I

    const/16 p1, 0x54

    .line 152
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldStartOffset:I

    const/16 p1, 0x58

    .line 153
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodCount:I

    const/16 p1, 0x5c

    .line 154
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodStartOffset:I

    const/16 p1, 0x60

    .line 155
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classCount:I

    const/16 p1, 0x64

    .line 156
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classStartOffset:I

    const/16 p1, 0x34

    .line 157
    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    const p1, 0xf000

    .line 159
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lorg/jf/dexlib2/dexbacked/raw/MapItem;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 161
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/raw/MapItem;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 163
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcodes;[B)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 204
    invoke-direct {p0, p1, p2, v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[BIZ)V

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/Opcodes;[BI)V
    .locals 1

    const/4 v0, 0x0

    .line 200
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[BIZ)V

    return-void
.end method

.method protected constructor <init>(Lorg/jf/dexlib2/Opcodes;[BIZ)V
    .locals 3

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 359
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$5;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$5;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 385
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$6;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$6;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 411
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$7;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$7;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 438
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$8;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 465
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$9;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$9;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->callSiteSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 496
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodHandleSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 84
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-direct {v0, p2, p3}, Lorg/jf/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    iput-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    .line 85
    new-instance v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBaseDataOffset()I

    move-result v2

    add-int/2addr v2, p3

    invoke-direct {v1, p2, v2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    iput-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    .line 87
    invoke-virtual {p0, p2, p3, p4}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getVersion([BIZ)I

    move-result p2

    if-nez p1, :cond_0

    .line 90
    invoke-virtual {p0, p2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getDefaultOpcodes(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    goto :goto_0

    .line 92
    :cond_0
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    :goto_0
    const/16 p1, 0x38

    .line 95
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    const/16 p2, 0x3c

    .line 96
    invoke-virtual {v0, p2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p2

    .line 97
    new-instance p3, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    invoke-direct {p3, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;-><init>(I)V

    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexStringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    const/4 p1, 0x4

    .line 98
    invoke-virtual {p3, v0, p2, p1}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->load(Lorg/jf/dexlib2/dexbacked/DexBuffer;II)V

    const/16 p1, 0x40

    .line 100
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeCount:I

    const/16 p2, 0x44

    .line 101
    invoke-virtual {v0, p2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeStartOffset:I

    .line 103
    new-instance p4, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    invoke-direct {p4, p1}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;-><init>(I)V

    iput-object p4, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeStringSection:Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    .line 104
    invoke-virtual {p4, v0, p2, p3}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->load(Lorg/jf/dexlib2/dexbacked/DexBuffer;ILorg/jf/dexlib2/dexbacked/model/DexStringSection;)V

    const/16 p1, 0x48

    .line 106
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoCount:I

    const/16 p1, 0x4c

    .line 107
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoStartOffset:I

    const/16 p1, 0x50

    .line 108
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldCount:I

    const/16 p1, 0x54

    .line 109
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldStartOffset:I

    const/16 p1, 0x58

    .line 110
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodCount:I

    const/16 p1, 0x5c

    .line 111
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodStartOffset:I

    const/16 p1, 0x60

    .line 112
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classCount:I

    const/16 p1, 0x64

    .line 113
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classStartOffset:I

    const/16 p1, 0x34

    .line 114
    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    const p1, 0xf000

    .line 116
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lorg/jf/dexlib2/dexbacked/raw/MapItem;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 118
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/raw/MapItem;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 120
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    return-void
.end method

.method static synthetic access$000(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classCount:I

    return p0
.end method

.method static synthetic access$100(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    return p0
.end method

.method static synthetic access$200(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldCount:I

    return p0
.end method

.method static synthetic access$300(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldStartOffset:I

    return p0
.end method

.method static synthetic access$400(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodCount:I

    return p0
.end method

.method static synthetic access$500(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodStartOffset:I

    return p0
.end method

.method static synthetic access$600(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoCount:I

    return p0
.end method

.method static synthetic access$700(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoStartOffset:I

    return p0
.end method

.method static synthetic access$800(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)I
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->readHiddenApiRestrictionsOffset(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 59
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classStartOffset:I

    return p0
.end method

.method public static fromFile(Lorg/jf/dexlib2/Opcodes;Ljava/io/File;)Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    invoke-static {p1}, Lorg/jf/util/io/ByteStreams;->toByteArray(Ljava/io/File;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 218
    invoke-static {p1, v0}, Lorg/jf/dexlib2/util/DexUtil;->verifyDexHeader([BI)I

    .line 219
    new-instance v1, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {v1, p0, p1, v0, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[BIZ)V

    return-object v1
.end method

.method public static fromInputStream(Lorg/jf/dexlib2/Opcodes;Ljava/io/InputStream;)Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    invoke-static {p1}, Lorg/jf/util/io/ByteStreams;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 211
    invoke-static {p1, v0}, Lorg/jf/dexlib2/util/DexUtil;->verifyDexHeader([BI)I

    .line 212
    new-instance v1, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {v1, p0, p1, v0, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[BIZ)V

    return-object v1
.end method

.method private readHiddenApiRestrictionsOffset(I)I
    .locals 3

    .line 535
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 539
    :cond_0
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    add-int/lit8 v0, v0, 0x4

    shl-int/lit8 p1, p1, 0x2

    add-int/2addr v0, p1

    invoke-virtual {v2, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p1

    if-nez p1, :cond_1

    return v1

    .line 547
    :cond_1
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    add-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method protected createMethodImplementation(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexBackedMethod;I)Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;
    .locals 0

    .line 531
    new-instance p0, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;

    invoke-direct {p0, p1, p2, p3}, Lorg/jf/dexlib2/dexbacked/DexBackedMethodImplementation;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexBackedMethod;I)V

    return-object p0
.end method

.method public getBaseDataOffset()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;
    .locals 0

    .line 188
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method public getCallSiteSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;",
            ">;"
        }
    .end annotation

    .line 493
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->callSiteSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getClassSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;",
            ">;"
        }
    .end annotation

    .line 462
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->classSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getClasses()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;",
            ">;"
        }
    .end annotation

    .line 238
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$1;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$1;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    return-object v0
.end method

.method public getDataBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;
    .locals 0

    .line 192
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method protected getDefaultOpcodes(I)Lorg/jf/dexlib2/Opcodes;
    .locals 0

    .line 184
    invoke-static {p1}, Lorg/jf/dexlib2/Opcodes;->forDexVersion(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p0

    return-object p0
.end method

.method public getDexStringSection()Lorg/jf/dexlib2/dexbacked/model/DexStringSection;
    .locals 0

    .line 353
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexStringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    return-object p0
.end method

.method public getFieldSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;",
            ">;"
        }
    .end annotation

    .line 382
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->fieldSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getMapItemForSection(I)Lorg/jf/dexlib2/dexbacked/raw/MapItem;
    .locals 2

    .line 320
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMapItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/dexbacked/raw/MapItem;

    .line 321
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/raw/MapItem;->getType()I

    move-result v1

    if-ne v1, p1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMapItems()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/dexbacked/raw/MapItem;",
            ">;"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    .line 304
    new-instance v1, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$4;

    invoke-direct {v1, p0, v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$4;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v1
.end method

.method public getMarkers()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/extra/DexMarker;",
            ">;"
        }
    .end annotation

    .line 233
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/extra/DexMarker;->listMarkers(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getMethodHandleSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;",
            ">;"
        }
    .end annotation

    .line 524
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodHandleSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getMethodSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodReference;",
            ">;"
        }
    .end annotation

    .line 408
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->methodSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getOpcodes()Lorg/jf/dexlib2/Opcodes;
    .locals 0

    .line 224
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lorg/jf/dexlib2/Opcodes;

    return-object p0
.end method

.method public getProtoSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;",
            ">;"
        }
    .end annotation

    .line 435
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->protoSection:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getReferences(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/reference/Reference;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 293
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    return-object p0

    .line 297
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Invalid reference type: %d"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 295
    :cond_1
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getFieldSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    return-object p0

    .line 291
    :cond_2
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeReferences()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 289
    :cond_3
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringReferences()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getStringReferences()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedStringReference;",
            ">;"
        }
    .end annotation

    .line 253
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$2;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$2;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    return-object v0
.end method

.method public getStringSection()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 346
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->dexStringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexStringSection;->getStringList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getTypeReferences()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/dexbacked/reference/DexBackedTypeReference;",
            ">;"
        }
    .end annotation

    .line 270
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$3;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$3;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V

    return-object v0
.end method

.method public getTypeSection()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 349
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeStringSection:Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;->getStringList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getTypeStringSection()Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;
    .locals 0

    .line 356
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->typeStringSection:Lorg/jf/dexlib2/dexbacked/model/DexTypeStringSection;

    return-object p0
.end method

.method protected getVersion([BIZ)I
    .locals 0

    if-eqz p3, :cond_0

    .line 177
    invoke-static {p1, p2}, Lorg/jf/dexlib2/util/DexUtil;->verifyDexHeader([BI)I

    move-result p0

    return p0

    .line 179
    :cond_0
    invoke-static {p1, p2}, Lorg/jf/dexlib2/dexbacked/raw/HeaderItem;->getVersion([BI)I

    move-result p0

    return p0
.end method

.method public supportsOptimizedOpcodes()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
