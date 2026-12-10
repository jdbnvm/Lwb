.class public Lcom/reandroid/dex/common/RegisterFormat;
.super Ljava/lang/Object;
.source "RegisterFormat.java"


# static fields
.field public static final NONE:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final OUT:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final OUT_RANGE:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final READ16:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final READ4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final READ4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final READ8:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final READ8W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final READ8W_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final READ8_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final RW4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final RW4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final RW4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE16W_READ16W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE16_READ16:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE4:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE4_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8W_READ16W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8W_READ8W_READ8:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8W_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8W_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8_READ16:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

.field public static final WRITE8_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;


# instance fields
.field private final limits:[I

.field private final name:Ljava/lang/String;

.field private final types:[Lcom/reandroid/dex/common/RegisterType;

.field private final wide:[Z


# direct methods
.method static constructor <clinit>()V
    .locals 26

    const/4 v0, 0x1

    .line 61
    new-array v1, v0, [Lcom/reandroid/dex/common/RegisterType;

    sget-object v2, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x2

    .line 62
    new-array v4, v2, [Lcom/reandroid/dex/common/RegisterType;

    sget-object v5, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v5, v4, v3

    sget-object v5, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v5, v4, v0

    const/4 v5, 0x3

    .line 63
    new-array v6, v5, [Lcom/reandroid/dex/common/RegisterType;

    sget-object v7, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v7, v6, v3

    sget-object v7, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v7, v6, v0

    sget-object v7, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v7, v6, v2

    .line 65
    new-array v7, v2, [Lcom/reandroid/dex/common/RegisterType;

    sget-object v8, Lcom/reandroid/dex/common/RegisterType;->RW:Lcom/reandroid/dex/common/RegisterType;

    aput-object v8, v7, v3

    sget-object v8, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v8, v7, v0

    .line 67
    new-array v8, v0, [Lcom/reandroid/dex/common/RegisterType;

    sget-object v9, Lcom/reandroid/dex/common/RegisterType;->WRITE:Lcom/reandroid/dex/common/RegisterType;

    aput-object v9, v8, v3

    .line 68
    new-array v9, v2, [Lcom/reandroid/dex/common/RegisterType;

    sget-object v10, Lcom/reandroid/dex/common/RegisterType;->WRITE:Lcom/reandroid/dex/common/RegisterType;

    aput-object v10, v9, v3

    sget-object v10, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v10, v9, v0

    .line 69
    new-array v10, v5, [Lcom/reandroid/dex/common/RegisterType;

    sget-object v11, Lcom/reandroid/dex/common/RegisterType;->WRITE:Lcom/reandroid/dex/common/RegisterType;

    aput-object v11, v10, v3

    sget-object v11, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v11, v10, v0

    sget-object v11, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    aput-object v11, v10, v2

    const/16 v11, 0xf

    .line 71
    filled-new-array {v11}, [I

    move-result-object v12

    const/16 v13, 0xff

    .line 72
    filled-new-array {v13}, [I

    move-result-object v14

    .line 73
    filled-new-array {v11, v11}, [I

    move-result-object v11

    .line 74
    filled-new-array {v13, v13}, [I

    move-result-object v15

    move/from16 v16, v3

    const v3, 0xffff

    .line 75
    filled-new-array {v13, v3}, [I

    move-result-object v5

    .line 76
    filled-new-array {v3, v3}, [I

    move-result-object v2

    .line 77
    filled-new-array {v13, v13, v13}, [I

    move-result-object v13

    move/from16 v19, v3

    .line 79
    new-array v3, v0, [Z

    aput-boolean v0, v3, v16

    move-object/from16 v16, v10

    const/4 v0, 0x2

    .line 80
    new-array v10, v0, [Z

    fill-array-data v10, :array_0

    move-object/from16 v18, v2

    .line 81
    new-array v2, v0, [Z

    fill-array-data v2, :array_1

    .line 82
    new-array v0, v0, [Z

    fill-array-data v0, :array_2

    move-object/from16 v20, v5

    move-object/from16 v17, v15

    const/4 v5, 0x3

    .line 83
    new-array v15, v5, [Z

    fill-array-data v15, :array_3

    move-object/from16 v21, v15

    .line 84
    new-array v15, v5, [Z

    fill-array-data v15, :array_4

    move-object/from16 v22, v2

    .line 85
    new-array v2, v5, [Z

    fill-array-data v2, :array_5

    .line 86
    new-array v5, v5, [Z

    fill-array-data v5, :array_6

    move-object/from16 v23, v5

    .line 88
    new-instance v5, Lcom/reandroid/dex/common/RegisterFormat;

    move-object/from16 v24, v2

    const-string v2, "NONE"

    move-object/from16 v25, v9

    const/4 v9, 0x0

    invoke-direct {v5, v2, v9, v9}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v5, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    .line 89
    new-instance v2, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v5, "READ8"

    invoke-direct {v2, v5, v1, v14}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v2, Lcom/reandroid/dex/common/RegisterFormat;->READ8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 90
    new-instance v2, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v5, "READ8W"

    invoke-direct {v2, v5, v1, v14, v3}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v2, Lcom/reandroid/dex/common/RegisterFormat;->READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 91
    new-instance v2, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v5, "READ16"

    filled-new-array/range {v19 .. v19}, [I

    move-result-object v9

    invoke-direct {v2, v5, v1, v9}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v2, Lcom/reandroid/dex/common/RegisterFormat;->READ16:Lcom/reandroid/dex/common/RegisterFormat;

    .line 92
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE4"

    invoke-direct {v1, v2, v8, v12}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4:Lcom/reandroid/dex/common/RegisterFormat;

    .line 93
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE8"

    invoke-direct {v1, v2, v8, v14}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 94
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE8W"

    invoke-direct {v1, v2, v8, v14, v3}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 96
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "READ4_READ4"

    invoke-direct {v1, v2, v4, v11}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->READ4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    .line 97
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "READ4W_READ4"

    invoke-direct {v1, v2, v4, v11, v10}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->READ4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    .line 98
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "READ8_READ8_READ8"

    invoke-direct {v1, v2, v6, v13}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->READ8_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 99
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "READ8W_READ8_READ8"

    invoke-direct {v1, v2, v6, v13, v15}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->READ8W_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 102
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "RW4_READ4"

    invoke-direct {v1, v2, v7, v11}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->RW4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    .line 103
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "RW4W_READ4"

    invoke-direct {v1, v2, v7, v11, v10}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->RW4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    .line 104
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "RW4W_READ4W"

    invoke-direct {v1, v2, v7, v11, v0}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->RW4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 106
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE4_READ4"

    move-object/from16 v3, v25

    invoke-direct {v1, v2, v3, v11}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    .line 107
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE4_READ4W"

    move-object/from16 v4, v22

    invoke-direct {v1, v2, v3, v11, v4}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 108
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE4W_READ4"

    invoke-direct {v1, v2, v3, v11, v10}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    .line 109
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE4W_READ4W"

    invoke-direct {v1, v2, v3, v11, v0}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4W_READ4W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 111
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE8_READ8"

    move-object/from16 v4, v17

    invoke-direct {v1, v2, v3, v4}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 112
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE8_READ16"

    move-object/from16 v4, v20

    invoke-direct {v1, v2, v3, v4}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ16:Lcom/reandroid/dex/common/RegisterFormat;

    .line 113
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE8W_READ16W"

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ16W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 115
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE16_READ16"

    move-object/from16 v4, v18

    invoke-direct {v1, v2, v3, v4}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE16_READ16:Lcom/reandroid/dex/common/RegisterFormat;

    .line 116
    new-instance v1, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v2, "WRITE16W_READ16W"

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v1, Lcom/reandroid/dex/common/RegisterFormat;->WRITE16W_READ16W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 119
    new-instance v0, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v1, "WRITE8_READ8_READ8"

    move-object/from16 v2, v16

    invoke-direct {v0, v1, v2, v13}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 120
    new-instance v0, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v1, "WRITE8_READ8W_READ8W"

    move-object/from16 v3, v21

    invoke-direct {v0, v1, v2, v13, v3}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 122
    new-instance v0, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v1, "WRITE8W_READ8_READ8"

    invoke-direct {v0, v1, v2, v13, v15}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 124
    new-instance v0, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v1, "WRITE8W_READ8W_READ8"

    move-object/from16 v3, v24

    invoke-direct {v0, v1, v2, v13, v3}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8W_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    .line 126
    new-instance v0, Lcom/reandroid/dex/common/RegisterFormat;

    const-string v1, "WRITE8W_READ8W_READ8W"

    move-object/from16 v3, v23

    invoke-direct {v0, v1, v2, v13, v3}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8W_READ8W_READ8W:Lcom/reandroid/dex/common/RegisterFormat;

    .line 129
    new-instance v0, Lcom/reandroid/dex/common/RegisterFormat$1;

    const-string v1, "OUT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/reandroid/dex/common/RegisterFormat$1;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterFormat;->OUT:Lcom/reandroid/dex/common/RegisterFormat;

    .line 147
    new-instance v0, Lcom/reandroid/dex/common/RegisterFormat$2;

    const-string v1, "OUT_RANGE"

    invoke-direct {v0, v1, v2, v2}, Lcom/reandroid/dex/common/RegisterFormat$2;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterFormat;->OUT_RANGE:Lcom/reandroid/dex/common/RegisterFormat;

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x0t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x1t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x0t
        0x1t
        0x1t
    .end array-data

    :array_4
    .array-data 1
        0x1t
        0x0t
        0x0t
    .end array-data

    :array_5
    .array-data 1
        0x1t
        0x1t
        0x0t
    .end array-data

    :array_6
    .array-data 1
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V
    .locals 1

    const/4 v0, 0x0

    .line 177
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I[Z)V
    .locals 0

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput-object p1, p0, Lcom/reandroid/dex/common/RegisterFormat;->name:Ljava/lang/String;

    .line 181
    iput-object p2, p0, Lcom/reandroid/dex/common/RegisterFormat;->types:[Lcom/reandroid/dex/common/RegisterType;

    .line 182
    iput-object p3, p0, Lcom/reandroid/dex/common/RegisterFormat;->limits:[I

    .line 183
    iput-object p4, p0, Lcom/reandroid/dex/common/RegisterFormat;->wide:[Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public get(I)Lcom/reandroid/dex/common/RegisterType;
    .locals 1

    .line 187
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterFormat;->types:[Lcom/reandroid/dex/common/RegisterType;

    if-eqz p0, :cond_0

    if-ltz p1, :cond_0

    .line 188
    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 189
    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 227
    iget-object v0, p0, Lcom/reandroid/dex/common/RegisterFormat;->types:[Lcom/reandroid/dex/common/RegisterType;

    const/16 v1, 0x1f

    if-eqz v0, :cond_0

    const/16 v2, 0x3c1

    .line 229
    array-length v0, v0

    add-int/2addr v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    mul-int/2addr v2, v1

    .line 231
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterFormat;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr v2, p0

    return v2
.end method

.method public isOut()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isRange()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isWide(I)Z
    .locals 1

    .line 214
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterFormat;->wide:[Z

    if-eqz p0, :cond_0

    if-ltz p1, :cond_0

    .line 215
    array-length v0, p0

    if-gt p1, v0, :cond_0

    .line 216
    aget-boolean p0, p0, p1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public limit(I)I
    .locals 1

    .line 207
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterFormat;->limits:[I

    if-eqz p0, :cond_0

    if-ltz p1, :cond_0

    .line 208
    array-length v0, p0

    if-gt p1, v0, :cond_0

    .line 209
    aget p0, p0, p1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public size()I
    .locals 0

    .line 194
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterFormat;->types:[Lcom/reandroid/dex/common/RegisterType;

    if-eqz p0, :cond_0

    .line 196
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 237
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterFormat;->name:Ljava/lang/String;

    return-object p0
.end method
