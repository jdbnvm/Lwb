.class public final enum Lorg/jf/dexlib2/Format;
.super Ljava/lang/Enum;
.source "Format.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jf/dexlib2/Format;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jf/dexlib2/Format;

.field public static final enum ArrayPayload:Lorg/jf/dexlib2/Format;

.field public static final enum Format10t:Lorg/jf/dexlib2/Format;

.field public static final enum Format10x:Lorg/jf/dexlib2/Format;

.field public static final enum Format11n:Lorg/jf/dexlib2/Format;

.field public static final enum Format11x:Lorg/jf/dexlib2/Format;

.field public static final enum Format12x:Lorg/jf/dexlib2/Format;

.field public static final enum Format20bc:Lorg/jf/dexlib2/Format;

.field public static final enum Format20t:Lorg/jf/dexlib2/Format;

.field public static final enum Format21c:Lorg/jf/dexlib2/Format;

.field public static final enum Format21ih:Lorg/jf/dexlib2/Format;

.field public static final enum Format21lh:Lorg/jf/dexlib2/Format;

.field public static final enum Format21s:Lorg/jf/dexlib2/Format;

.field public static final enum Format21t:Lorg/jf/dexlib2/Format;

.field public static final enum Format22b:Lorg/jf/dexlib2/Format;

.field public static final enum Format22c:Lorg/jf/dexlib2/Format;

.field public static final enum Format22cs:Lorg/jf/dexlib2/Format;

.field public static final enum Format22s:Lorg/jf/dexlib2/Format;

.field public static final enum Format22t:Lorg/jf/dexlib2/Format;

.field public static final enum Format22x:Lorg/jf/dexlib2/Format;

.field public static final enum Format23x:Lorg/jf/dexlib2/Format;

.field public static final enum Format30t:Lorg/jf/dexlib2/Format;

.field public static final enum Format31c:Lorg/jf/dexlib2/Format;

.field public static final enum Format31i:Lorg/jf/dexlib2/Format;

.field public static final enum Format31t:Lorg/jf/dexlib2/Format;

.field public static final enum Format32x:Lorg/jf/dexlib2/Format;

.field public static final enum Format35c:Lorg/jf/dexlib2/Format;

.field public static final enum Format35mi:Lorg/jf/dexlib2/Format;

.field public static final enum Format35ms:Lorg/jf/dexlib2/Format;

.field public static final enum Format3rc:Lorg/jf/dexlib2/Format;

.field public static final enum Format3rmi:Lorg/jf/dexlib2/Format;

.field public static final enum Format3rms:Lorg/jf/dexlib2/Format;

.field public static final enum Format45cc:Lorg/jf/dexlib2/Format;

.field public static final enum Format4rcc:Lorg/jf/dexlib2/Format;

.field public static final enum Format51l:Lorg/jf/dexlib2/Format;

.field public static final enum PackedSwitchPayload:Lorg/jf/dexlib2/Format;

.field public static final enum SparseSwitchPayload:Lorg/jf/dexlib2/Format;

.field public static final enum UnresolvedOdexInstruction:Lorg/jf/dexlib2/Format;


# instance fields
.field public final isPayloadFormat:Z

.field public final size:I


# direct methods
.method static constructor <clinit>()V
    .locals 40

    .line 35
    new-instance v1, Lorg/jf/dexlib2/Format;

    const-string v0, "Format10t"

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/jf/dexlib2/Format;->Format10t:Lorg/jf/dexlib2/Format;

    .line 36
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v0, "Format10x"

    const/4 v4, 0x1

    invoke-direct {v2, v0, v4, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->Format10x:Lorg/jf/dexlib2/Format;

    .line 37
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v5, "Format11n"

    invoke-direct {v0, v5, v3, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format11n:Lorg/jf/dexlib2/Format;

    .line 38
    new-instance v5, Lorg/jf/dexlib2/Format;

    const-string v6, "Format11x"

    const/4 v7, 0x3

    invoke-direct {v5, v6, v7, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lorg/jf/dexlib2/Format;->Format11x:Lorg/jf/dexlib2/Format;

    move-object v6, v5

    .line 39
    new-instance v5, Lorg/jf/dexlib2/Format;

    const-string v7, "Format12x"

    const/4 v8, 0x4

    invoke-direct {v5, v7, v8, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lorg/jf/dexlib2/Format;->Format12x:Lorg/jf/dexlib2/Format;

    move-object v3, v6

    .line 40
    new-instance v6, Lorg/jf/dexlib2/Format;

    const-string v7, "Format20bc"

    const/4 v9, 0x5

    invoke-direct {v6, v7, v9, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lorg/jf/dexlib2/Format;->Format20bc:Lorg/jf/dexlib2/Format;

    .line 41
    new-instance v7, Lorg/jf/dexlib2/Format;

    const-string v9, "Format20t"

    const/4 v10, 0x6

    invoke-direct {v7, v9, v10, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lorg/jf/dexlib2/Format;->Format20t:Lorg/jf/dexlib2/Format;

    .line 42
    new-instance v9, Lorg/jf/dexlib2/Format;

    const-string v11, "Format21c"

    const/4 v12, 0x7

    invoke-direct {v9, v11, v12, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lorg/jf/dexlib2/Format;->Format21c:Lorg/jf/dexlib2/Format;

    move-object v11, v9

    .line 43
    new-instance v9, Lorg/jf/dexlib2/Format;

    const-string v12, "Format21ih"

    const/16 v13, 0x8

    invoke-direct {v9, v12, v13, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lorg/jf/dexlib2/Format;->Format21ih:Lorg/jf/dexlib2/Format;

    .line 44
    new-instance v12, Lorg/jf/dexlib2/Format;

    const-string v14, "Format21lh"

    const/16 v15, 0x9

    invoke-direct {v12, v14, v15, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lorg/jf/dexlib2/Format;->Format21lh:Lorg/jf/dexlib2/Format;

    move-object v14, v11

    .line 45
    new-instance v11, Lorg/jf/dexlib2/Format;

    const-string v15, "Format21s"

    const/16 v4, 0xa

    invoke-direct {v11, v15, v4, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lorg/jf/dexlib2/Format;->Format21s:Lorg/jf/dexlib2/Format;

    move-object v15, v12

    .line 46
    new-instance v12, Lorg/jf/dexlib2/Format;

    const-string v4, "Format21t"

    const/16 v13, 0xb

    invoke-direct {v12, v4, v13, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lorg/jf/dexlib2/Format;->Format21t:Lorg/jf/dexlib2/Format;

    .line 47
    new-instance v13, Lorg/jf/dexlib2/Format;

    const-string v4, "Format22b"

    const/16 v10, 0xc

    invoke-direct {v13, v4, v10, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lorg/jf/dexlib2/Format;->Format22b:Lorg/jf/dexlib2/Format;

    move-object v4, v14

    .line 48
    new-instance v14, Lorg/jf/dexlib2/Format;

    const-string v10, "Format22c"

    move-object/from16 v20, v0

    const/16 v0, 0xd

    invoke-direct {v14, v10, v0, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lorg/jf/dexlib2/Format;->Format22c:Lorg/jf/dexlib2/Format;

    move-object v10, v15

    .line 49
    new-instance v15, Lorg/jf/dexlib2/Format;

    const-string v0, "Format22cs"

    move-object/from16 v21, v1

    const/16 v1, 0xe

    invoke-direct {v15, v0, v1, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lorg/jf/dexlib2/Format;->Format22cs:Lorg/jf/dexlib2/Format;

    .line 50
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v1, "Format22s"

    move-object/from16 v22, v2

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format22s:Lorg/jf/dexlib2/Format;

    .line 51
    new-instance v1, Lorg/jf/dexlib2/Format;

    const-string v2, "Format22t"

    move-object/from16 v23, v0

    const/16 v0, 0x10

    invoke-direct {v1, v2, v0, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/jf/dexlib2/Format;->Format22t:Lorg/jf/dexlib2/Format;

    .line 52
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v2, "Format22x"

    move-object/from16 v24, v1

    const/16 v1, 0x11

    invoke-direct {v0, v2, v1, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format22x:Lorg/jf/dexlib2/Format;

    .line 53
    new-instance v1, Lorg/jf/dexlib2/Format;

    const-string v2, "Format23x"

    move-object/from16 v25, v0

    const/16 v0, 0x12

    invoke-direct {v1, v2, v0, v8}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/jf/dexlib2/Format;->Format23x:Lorg/jf/dexlib2/Format;

    .line 54
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v2, "Format30t"

    const/16 v8, 0x13

    move-object/from16 v26, v1

    const/4 v1, 0x6

    invoke-direct {v0, v2, v8, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format30t:Lorg/jf/dexlib2/Format;

    .line 55
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v8, "Format31c"

    move-object/from16 v19, v0

    const/16 v0, 0x14

    invoke-direct {v2, v8, v0, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->Format31c:Lorg/jf/dexlib2/Format;

    .line 56
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v8, "Format31i"

    move-object/from16 v27, v2

    const/16 v2, 0x15

    invoke-direct {v0, v8, v2, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format31i:Lorg/jf/dexlib2/Format;

    .line 57
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v8, "Format31t"

    move-object/from16 v28, v0

    const/16 v0, 0x16

    invoke-direct {v2, v8, v0, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->Format31t:Lorg/jf/dexlib2/Format;

    .line 58
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v8, "Format32x"

    move-object/from16 v29, v2

    const/16 v2, 0x17

    invoke-direct {v0, v8, v2, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format32x:Lorg/jf/dexlib2/Format;

    .line 59
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v8, "Format35c"

    move-object/from16 v30, v0

    const/16 v0, 0x18

    invoke-direct {v2, v8, v0, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->Format35c:Lorg/jf/dexlib2/Format;

    .line 60
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v8, "Format35mi"

    move-object/from16 v31, v2

    const/16 v2, 0x19

    invoke-direct {v0, v8, v2, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format35mi:Lorg/jf/dexlib2/Format;

    .line 61
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v8, "Format35ms"

    move-object/from16 v32, v0

    const/16 v0, 0x1a

    invoke-direct {v2, v8, v0, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->Format35ms:Lorg/jf/dexlib2/Format;

    .line 62
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v8, "Format3rc"

    move-object/from16 v33, v2

    const/16 v2, 0x1b

    invoke-direct {v0, v8, v2, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format3rc:Lorg/jf/dexlib2/Format;

    .line 63
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v8, "Format3rmi"

    move-object/from16 v34, v0

    const/16 v0, 0x1c

    invoke-direct {v2, v8, v0, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->Format3rmi:Lorg/jf/dexlib2/Format;

    .line 64
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v8, "Format3rms"

    move-object/from16 v35, v2

    const/16 v2, 0x1d

    invoke-direct {v0, v8, v2, v1}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format3rms:Lorg/jf/dexlib2/Format;

    .line 65
    new-instance v1, Lorg/jf/dexlib2/Format;

    const-string v2, "Format45cc"

    const/16 v8, 0x1e

    move-object/from16 v36, v0

    const/16 v0, 0x8

    invoke-direct {v1, v2, v8, v0}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/jf/dexlib2/Format;->Format45cc:Lorg/jf/dexlib2/Format;

    .line 66
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v8, "Format4rcc"

    move-object/from16 v18, v1

    const/16 v1, 0x1f

    invoke-direct {v2, v8, v1, v0}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->Format4rcc:Lorg/jf/dexlib2/Format;

    .line 67
    new-instance v0, Lorg/jf/dexlib2/Format;

    const-string v1, "Format51l"

    const/16 v8, 0x20

    move-object/from16 v37, v2

    const/16 v2, 0xa

    invoke-direct {v0, v1, v8, v2}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/jf/dexlib2/Format;->Format51l:Lorg/jf/dexlib2/Format;

    .line 68
    new-instance v1, Lorg/jf/dexlib2/Format;

    const-string v2, "ArrayPayload"

    const/16 v8, 0x21

    move-object/from16 v17, v0

    const/4 v0, -0x1

    move-object/from16 v38, v3

    const/4 v3, 0x1

    invoke-direct {v1, v2, v8, v0, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;IIZ)V

    sput-object v1, Lorg/jf/dexlib2/Format;->ArrayPayload:Lorg/jf/dexlib2/Format;

    .line 69
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v8, "PackedSwitchPayload"

    move-object/from16 v16, v1

    const/16 v1, 0x22

    invoke-direct {v2, v8, v1, v0, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;IIZ)V

    sput-object v2, Lorg/jf/dexlib2/Format;->PackedSwitchPayload:Lorg/jf/dexlib2/Format;

    .line 70
    new-instance v1, Lorg/jf/dexlib2/Format;

    const-string v8, "SparseSwitchPayload"

    move-object/from16 v39, v2

    const/16 v2, 0x23

    invoke-direct {v1, v8, v2, v0, v3}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;IIZ)V

    sput-object v1, Lorg/jf/dexlib2/Format;->SparseSwitchPayload:Lorg/jf/dexlib2/Format;

    .line 71
    new-instance v2, Lorg/jf/dexlib2/Format;

    const-string v3, "UnresolvedOdexInstruction"

    const/16 v8, 0x24

    invoke-direct {v2, v3, v8, v0}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/jf/dexlib2/Format;->UnresolvedOdexInstruction:Lorg/jf/dexlib2/Format;

    move-object/from16 v3, v36

    move-object/from16 v36, v1

    move-object/from16 v1, v21

    move-object/from16 v21, v27

    move-object/from16 v27, v33

    move-object/from16 v33, v17

    move-object/from16 v17, v24

    move-object/from16 v24, v30

    move-object/from16 v30, v3

    move-object/from16 v3, v31

    move-object/from16 v31, v18

    move-object/from16 v18, v25

    move-object/from16 v25, v3

    move-object v8, v4

    move-object/from16 v3, v20

    move-object/from16 v4, v38

    move-object/from16 v20, v19

    move-object/from16 v19, v26

    move-object/from16 v26, v32

    move-object/from16 v32, v37

    move-object/from16 v37, v2

    move-object/from16 v2, v22

    move-object/from16 v22, v28

    move-object/from16 v28, v34

    move-object/from16 v34, v16

    move-object/from16 v16, v23

    move-object/from16 v23, v29

    move-object/from16 v29, v35

    move-object/from16 v35, v39

    .line 34
    filled-new-array/range {v1 .. v37}, [Lorg/jf/dexlib2/Format;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/Format;->$VALUES:[Lorg/jf/dexlib2/Format;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/jf/dexlib2/Format;-><init>(Ljava/lang/String;IIZ)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 81
    iput p3, p0, Lorg/jf/dexlib2/Format;->size:I

    .line 82
    iput-boolean p4, p0, Lorg/jf/dexlib2/Format;->isPayloadFormat:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jf/dexlib2/Format;
    .locals 1

    .line 34
    const-class v0, Lorg/jf/dexlib2/Format;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/Format;

    return-object p0
.end method

.method public static values()[Lorg/jf/dexlib2/Format;
    .locals 1

    .line 34
    sget-object v0, Lorg/jf/dexlib2/Format;->$VALUES:[Lorg/jf/dexlib2/Format;

    invoke-virtual {v0}, [Lorg/jf/dexlib2/Format;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jf/dexlib2/Format;

    return-object v0
.end method
