.class public Lcom/reandroid/app/AndroidApiLevel;
.super Ljava/lang/Object;
.source "AndroidApiLevel.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/app/AndroidApiLevel;",
        ">;"
    }
.end annotation


# static fields
.field public static final ANDROID_PLATFORM:Lcom/reandroid/app/AndroidApiLevel;

.field public static final B:Lcom/reandroid/app/AndroidApiLevel;

.field public static final BAKLAVA:Lcom/reandroid/app/AndroidApiLevel;

.field public static final B_1_1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final C:Lcom/reandroid/app/AndroidApiLevel;

.field public static final D:Lcom/reandroid/app/AndroidApiLevel;

.field public static final E:Lcom/reandroid/app/AndroidApiLevel;

.field public static final E_0_1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final E_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final F:Lcom/reandroid/app/AndroidApiLevel;

.field public static final G:Lcom/reandroid/app/AndroidApiLevel;

.field public static final G_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final H:Lcom/reandroid/app/AndroidApiLevel;

.field public static final H_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final H_MR2:Lcom/reandroid/app/AndroidApiLevel;

.field public static final I:Lcom/reandroid/app/AndroidApiLevel;

.field public static final I_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final J:Lcom/reandroid/app/AndroidApiLevel;

.field public static final J_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final J_MR2:Lcom/reandroid/app/AndroidApiLevel;

.field public static final K:Lcom/reandroid/app/AndroidApiLevel;

.field public static final K_WATCH:Lcom/reandroid/app/AndroidApiLevel;

.field public static final L:Lcom/reandroid/app/AndroidApiLevel;

.field public static final LATEST:Lcom/reandroid/app/AndroidApiLevel;

.field public static final L_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final M:Lcom/reandroid/app/AndroidApiLevel;

.field public static final N:Lcom/reandroid/app/AndroidApiLevel;

.field public static final N_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final O:Lcom/reandroid/app/AndroidApiLevel;

.field public static final O_MR1:Lcom/reandroid/app/AndroidApiLevel;

.field public static final P:Lcom/reandroid/app/AndroidApiLevel;

.field public static final Q:Lcom/reandroid/app/AndroidApiLevel;

.field public static final R:Lcom/reandroid/app/AndroidApiLevel;

.field public static final S:Lcom/reandroid/app/AndroidApiLevel;

.field public static final S_V2:Lcom/reandroid/app/AndroidApiLevel;

.field public static final TIRAMISU:Lcom/reandroid/app/AndroidApiLevel;

.field public static final UPSIDE_DOWN_CAKE:Lcom/reandroid/app/AndroidApiLevel;

.field private static final VALUES:[Lcom/reandroid/app/AndroidApiLevel;

.field public static final VANILLA_ICE_CREAM:Lcom/reandroid/app/AndroidApiLevel;


# instance fields
.field private final api:I

.field private final description:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final version:Ljava/lang/String;

.field private final versionMax:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 40

    .line 65
    new-instance v1, Lcom/reandroid/app/AndroidApiLevel;

    const-string v0, "1.0"

    const-string v2, "Android 1.0"

    const-string v3, "B"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v0, v2}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/app/AndroidApiLevel;->B:Lcom/reandroid/app/AndroidApiLevel;

    .line 66
    new-instance v2, Lcom/reandroid/app/AndroidApiLevel;

    const-string v0, "1.1"

    const-string v3, "Petit Four"

    const-string v4, "B_1_1"

    const/4 v5, 0x2

    invoke-direct {v2, v4, v5, v0, v3}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/reandroid/app/AndroidApiLevel;->B_1_1:Lcom/reandroid/app/AndroidApiLevel;

    .line 67
    new-instance v3, Lcom/reandroid/app/AndroidApiLevel;

    const-string v0, "1.5"

    const-string v4, "Cupcake"

    const-string v5, "C"

    const/4 v6, 0x3

    invoke-direct {v3, v5, v6, v0, v4}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcom/reandroid/app/AndroidApiLevel;->C:Lcom/reandroid/app/AndroidApiLevel;

    .line 68
    new-instance v4, Lcom/reandroid/app/AndroidApiLevel;

    const-string v0, "1.6"

    const-string v5, "Donut"

    const-string v6, "D"

    const/4 v7, 0x4

    invoke-direct {v4, v6, v7, v0, v5}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lcom/reandroid/app/AndroidApiLevel;->D:Lcom/reandroid/app/AndroidApiLevel;

    .line 69
    new-instance v5, Lcom/reandroid/app/AndroidApiLevel;

    const-string v0, "E"

    const/4 v6, 0x5

    const-string v7, "2.0"

    const-string v8, "Eclair"

    invoke-direct {v5, v0, v6, v7, v8}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lcom/reandroid/app/AndroidApiLevel;->E:Lcom/reandroid/app/AndroidApiLevel;

    .line 70
    new-instance v6, Lcom/reandroid/app/AndroidApiLevel;

    const/4 v0, 0x6

    const-string v7, "2.0.1"

    const-string v9, "E_0_1"

    invoke-direct {v6, v9, v0, v7, v8}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/reandroid/app/AndroidApiLevel;->E_0_1:Lcom/reandroid/app/AndroidApiLevel;

    .line 71
    new-instance v7, Lcom/reandroid/app/AndroidApiLevel;

    const/4 v0, 0x7

    const-string v9, "2.1"

    const-string v10, "E_MR1"

    invoke-direct {v7, v10, v0, v9, v8}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lcom/reandroid/app/AndroidApiLevel;->E_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 72
    new-instance v8, Lcom/reandroid/app/AndroidApiLevel;

    const-string v15, "2.2.3"

    const-string v16, "Froyo"

    const-string v12, "F"

    const/16 v13, 0x8

    const-string v14, "2.2"

    move-object v11, v8

    invoke-direct/range {v11 .. v16}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v8, Lcom/reandroid/app/AndroidApiLevel;->F:Lcom/reandroid/app/AndroidApiLevel;

    .line 73
    new-instance v9, Lcom/reandroid/app/AndroidApiLevel;

    const-string v13, "2.3.2"

    const-string v14, "Gingerbread"

    const-string v10, "G"

    const/16 v11, 0x9

    const-string v12, "2.3"

    invoke-direct/range {v9 .. v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lcom/reandroid/app/AndroidApiLevel;->G:Lcom/reandroid/app/AndroidApiLevel;

    .line 74
    new-instance v10, Lcom/reandroid/app/AndroidApiLevel;

    const-string v14, "2.3.7"

    const-string v15, "Gingerbread"

    const-string v11, "G_MR1"

    const/16 v12, 0xa

    const-string v13, "2.3.3"

    invoke-direct/range {v10 .. v15}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v10, Lcom/reandroid/app/AndroidApiLevel;->G_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 75
    new-instance v11, Lcom/reandroid/app/AndroidApiLevel;

    const-string v0, "H"

    const/16 v12, 0xb

    const-string v13, "3.0"

    const-string v14, "Honeycomb"

    invoke-direct {v11, v0, v12, v13, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v11, Lcom/reandroid/app/AndroidApiLevel;->H:Lcom/reandroid/app/AndroidApiLevel;

    .line 76
    new-instance v12, Lcom/reandroid/app/AndroidApiLevel;

    const/16 v0, 0xc

    const-string v13, "3.1"

    const-string v15, "H_MR1"

    invoke-direct {v12, v15, v0, v13, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v12, Lcom/reandroid/app/AndroidApiLevel;->H_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 77
    new-instance v16, Lcom/reandroid/app/AndroidApiLevel;

    const-string v20, "3.2.6"

    const-string v21, "Honeycomb"

    const-string v17, "H_MR2"

    const/16 v18, 0xd

    const-string v19, "3.2"

    invoke-direct/range {v16 .. v21}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v16, Lcom/reandroid/app/AndroidApiLevel;->H_MR2:Lcom/reandroid/app/AndroidApiLevel;

    .line 78
    new-instance v17, Lcom/reandroid/app/AndroidApiLevel;

    const-string v21, "4.0.2"

    const-string v22, "Ice Cream Sandwich"

    const-string v18, "I"

    const/16 v19, 0xe

    const-string v20, "4.0"

    invoke-direct/range {v17 .. v22}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v17, Lcom/reandroid/app/AndroidApiLevel;->I:Lcom/reandroid/app/AndroidApiLevel;

    .line 79
    new-instance v18, Lcom/reandroid/app/AndroidApiLevel;

    const-string v22, "4.0.4"

    const-string v23, "Ice Cream Sandwich"

    const-string v19, "I_MR1"

    const/16 v20, 0xf

    const-string v21, "4.0.3"

    invoke-direct/range {v18 .. v23}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v18, Lcom/reandroid/app/AndroidApiLevel;->I_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 80
    new-instance v19, Lcom/reandroid/app/AndroidApiLevel;

    const-string v23, "4.1.2"

    const-string v24, "Jelly Bean"

    const-string v20, "J"

    const/16 v21, 0x10

    const-string v22, "4.1"

    invoke-direct/range {v19 .. v24}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v19, Lcom/reandroid/app/AndroidApiLevel;->J:Lcom/reandroid/app/AndroidApiLevel;

    .line 81
    new-instance v20, Lcom/reandroid/app/AndroidApiLevel;

    const-string v24, "4.2.2"

    const-string v25, "Jelly Bean"

    const-string v21, "J_MR1"

    const/16 v22, 0x11

    const-string v23, "4.2"

    invoke-direct/range {v20 .. v25}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v20, Lcom/reandroid/app/AndroidApiLevel;->J_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 82
    new-instance v21, Lcom/reandroid/app/AndroidApiLevel;

    const-string v25, "4.3.1"

    const-string v26, "Jelly Bean"

    const-string v22, "J_MR2"

    const/16 v23, 0x12

    const-string v24, "4.3"

    invoke-direct/range {v21 .. v26}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v21, Lcom/reandroid/app/AndroidApiLevel;->J_MR2:Lcom/reandroid/app/AndroidApiLevel;

    .line 83
    new-instance v22, Lcom/reandroid/app/AndroidApiLevel;

    const-string v26, "4.4.4"

    const-string v27, "Key Lime Pie"

    const-string v23, "K"

    const/16 v24, 0x13

    const-string v25, "4.4"

    invoke-direct/range {v22 .. v27}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v22, Lcom/reandroid/app/AndroidApiLevel;->K:Lcom/reandroid/app/AndroidApiLevel;

    .line 84
    new-instance v23, Lcom/reandroid/app/AndroidApiLevel;

    const-string v27, "4.4.2"

    const-string v28, "Key Lime Pie"

    const-string v24, "K_WATCH"

    const/16 v25, 0x14

    const-string v26, "4.4"

    invoke-direct/range {v23 .. v28}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v23, Lcom/reandroid/app/AndroidApiLevel;->K_WATCH:Lcom/reandroid/app/AndroidApiLevel;

    .line 85
    new-instance v24, Lcom/reandroid/app/AndroidApiLevel;

    const-string v28, "5.0.2"

    const-string v29, "Lemon Meringue Pie"

    const-string v25, "L"

    const/16 v26, 0x15

    const-string v27, "5.0"

    invoke-direct/range {v24 .. v29}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v24, Lcom/reandroid/app/AndroidApiLevel;->L:Lcom/reandroid/app/AndroidApiLevel;

    .line 86
    new-instance v25, Lcom/reandroid/app/AndroidApiLevel;

    const-string v29, "5.1.1"

    const-string v30, "Lemon Meringue Pie"

    const-string v26, "L_MR1"

    const/16 v27, 0x16

    const-string v28, "5.1"

    invoke-direct/range {v25 .. v30}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v25, Lcom/reandroid/app/AndroidApiLevel;->L_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 87
    new-instance v26, Lcom/reandroid/app/AndroidApiLevel;

    const-string v30, "6.0.1"

    const-string v31, "Macadamia Nut Cookie"

    const-string v27, "M"

    const/16 v28, 0x17

    const-string v29, "6.0"

    invoke-direct/range {v26 .. v31}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v26, Lcom/reandroid/app/AndroidApiLevel;->M:Lcom/reandroid/app/AndroidApiLevel;

    .line 88
    new-instance v0, Lcom/reandroid/app/AndroidApiLevel;

    const-string v13, "7.0"

    const-string v14, "New York Cheesecake"

    const-string v15, "N"

    move-object/from16 v27, v1

    const/16 v1, 0x18

    invoke-direct {v0, v15, v1, v13, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->N:Lcom/reandroid/app/AndroidApiLevel;

    .line 89
    new-instance v28, Lcom/reandroid/app/AndroidApiLevel;

    const-string v32, "7.1.2"

    const-string v33, "New York Cheesecake"

    const-string v29, "N_MR1"

    const/16 v30, 0x19

    const-string v31, "7.1"

    invoke-direct/range {v28 .. v33}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v28, Lcom/reandroid/app/AndroidApiLevel;->N_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 90
    new-instance v1, Lcom/reandroid/app/AndroidApiLevel;

    const-string v13, "O"

    const/16 v14, 0x1a

    const-string v15, "8.0"

    move-object/from16 v29, v0

    const-string v0, "Oatmeal Cookie"

    invoke-direct {v1, v13, v14, v15, v0}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/app/AndroidApiLevel;->O:Lcom/reandroid/app/AndroidApiLevel;

    .line 91
    new-instance v13, Lcom/reandroid/app/AndroidApiLevel;

    const/16 v14, 0x1b

    const-string v15, "8.1"

    move-object/from16 v30, v1

    const-string v1, "O_MR1"

    invoke-direct {v13, v1, v14, v15, v0}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v13, Lcom/reandroid/app/AndroidApiLevel;->O_MR1:Lcom/reandroid/app/AndroidApiLevel;

    .line 92
    new-instance v0, Lcom/reandroid/app/AndroidApiLevel;

    const-string v1, "9"

    const-string v14, "Pistachio Ice Cream"

    const-string v15, "P"

    move-object/from16 v31, v2

    const/16 v2, 0x1c

    invoke-direct {v0, v15, v2, v1, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->P:Lcom/reandroid/app/AndroidApiLevel;

    .line 93
    new-instance v1, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "10"

    const-string v14, "Quince Tart"

    const-string v15, "Q"

    move-object/from16 v32, v0

    const/16 v0, 0x1d

    invoke-direct {v1, v15, v0, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/app/AndroidApiLevel;->Q:Lcom/reandroid/app/AndroidApiLevel;

    .line 94
    new-instance v0, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "11"

    const-string v14, "Red Velvet Cake"

    const-string v15, "R"

    move-object/from16 v33, v1

    const/16 v1, 0x1e

    invoke-direct {v0, v15, v1, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->R:Lcom/reandroid/app/AndroidApiLevel;

    .line 95
    new-instance v1, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "12"

    const-string v14, "Snow Cone"

    const-string v15, "S"

    move-object/from16 v34, v0

    const/16 v0, 0x1f

    invoke-direct {v1, v15, v0, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/app/AndroidApiLevel;->S:Lcom/reandroid/app/AndroidApiLevel;

    .line 96
    new-instance v0, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "12.1"

    const-string v14, "Snow Cone v2"

    const-string v15, "S_V2"

    move-object/from16 v35, v1

    const/16 v1, 0x20

    invoke-direct {v0, v15, v1, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->S_V2:Lcom/reandroid/app/AndroidApiLevel;

    .line 97
    new-instance v1, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "13"

    const-string v14, "Tiramisu"

    const-string v15, "TIRAMISU"

    move-object/from16 v36, v0

    const/16 v0, 0x21

    invoke-direct {v1, v15, v0, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/app/AndroidApiLevel;->TIRAMISU:Lcom/reandroid/app/AndroidApiLevel;

    .line 98
    new-instance v0, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "14"

    const-string v14, "Upside Down Cake"

    const-string v15, "UPSIDE_DOWN_CAKE"

    move-object/from16 v37, v1

    const/16 v1, 0x22

    invoke-direct {v0, v15, v1, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->UPSIDE_DOWN_CAKE:Lcom/reandroid/app/AndroidApiLevel;

    .line 99
    new-instance v1, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "15"

    const-string v14, "Vanilla Ice Cream"

    const-string v15, "VANILLA_ICE_CREAM"

    move-object/from16 v38, v0

    const/16 v0, 0x23

    invoke-direct {v1, v15, v0, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/app/AndroidApiLevel;->VANILLA_ICE_CREAM:Lcom/reandroid/app/AndroidApiLevel;

    .line 100
    new-instance v0, Lcom/reandroid/app/AndroidApiLevel;

    const-string v2, "16"

    const-string v14, "Baklava"

    const-string v15, "BAKLAVA"

    move-object/from16 v39, v1

    const/16 v1, 0x24

    invoke-direct {v0, v15, v1, v2, v14}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->BAKLAVA:Lcom/reandroid/app/AndroidApiLevel;

    .line 102
    new-instance v1, Lcom/reandroid/app/AndroidApiLevel;

    const/16 v2, 0x2710

    const-string v14, "10000"

    const-string v15, "ANDROID_PLATFORM"

    invoke-direct {v1, v15, v2, v14, v15}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/app/AndroidApiLevel;->ANDROID_PLATFORM:Lcom/reandroid/app/AndroidApiLevel;

    .line 104
    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->LATEST:Lcom/reandroid/app/AndroidApiLevel;

    move-object/from16 v14, v17

    move-object/from16 v15, v18

    move-object/from16 v17, v20

    move-object/from16 v18, v21

    move-object/from16 v20, v23

    move-object/from16 v21, v24

    move-object/from16 v23, v26

    move-object/from16 v24, v29

    move-object/from16 v26, v30

    move-object/from16 v2, v31

    move-object/from16 v29, v33

    move-object/from16 v30, v34

    move-object/from16 v31, v35

    move-object/from16 v33, v37

    move-object/from16 v34, v38

    move-object/from16 v35, v39

    move-object/from16 v37, v1

    move-object/from16 v1, v27

    move-object/from16 v27, v13

    move-object/from16 v13, v16

    move-object/from16 v16, v19

    move-object/from16 v19, v22

    move-object/from16 v22, v25

    move-object/from16 v25, v28

    move-object/from16 v28, v32

    move-object/from16 v32, v36

    move-object/from16 v36, v0

    .line 106
    filled-new-array/range {v1 .. v37}, [Lcom/reandroid/app/AndroidApiLevel;

    move-result-object v0

    sput-object v0, Lcom/reandroid/app/AndroidApiLevel;->VALUES:[Lcom/reandroid/app/AndroidApiLevel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 162
    invoke-direct/range {v0 .. v5}, Lcom/reandroid/app/AndroidApiLevel;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    iput-object p1, p0, Lcom/reandroid/app/AndroidApiLevel;->name:Ljava/lang/String;

    .line 156
    iput p2, p0, Lcom/reandroid/app/AndroidApiLevel;->api:I

    .line 157
    iput-object p3, p0, Lcom/reandroid/app/AndroidApiLevel;->version:Ljava/lang/String;

    .line 158
    iput-object p4, p0, Lcom/reandroid/app/AndroidApiLevel;->versionMax:Ljava/lang/String;

    .line 159
    iput-object p5, p0, Lcom/reandroid/app/AndroidApiLevel;->description:Ljava/lang/String;

    return-void
.end method

.method public static forApi(I)Lcom/reandroid/app/AndroidApiLevel;
    .locals 5

    .line 202
    sget-object v0, Lcom/reandroid/app/AndroidApiLevel;->VALUES:[Lcom/reandroid/app/AndroidApiLevel;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 203
    invoke-virtual {v3}, Lcom/reandroid/app/AndroidApiLevel;->getApi()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMinAndroidApiLevelForDex(I)Lcom/reandroid/app/AndroidApiLevel;
    .locals 0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/4 p0, 0x0

    return-object p0

    .line 222
    :pswitch_1
    sget-object p0, Lcom/reandroid/app/AndroidApiLevel;->ANDROID_PLATFORM:Lcom/reandroid/app/AndroidApiLevel;

    return-object p0

    .line 220
    :pswitch_2
    sget-object p0, Lcom/reandroid/app/AndroidApiLevel;->R:Lcom/reandroid/app/AndroidApiLevel;

    return-object p0

    .line 218
    :pswitch_3
    sget-object p0, Lcom/reandroid/app/AndroidApiLevel;->P:Lcom/reandroid/app/AndroidApiLevel;

    return-object p0

    .line 216
    :pswitch_4
    sget-object p0, Lcom/reandroid/app/AndroidApiLevel;->O:Lcom/reandroid/app/AndroidApiLevel;

    return-object p0

    .line 214
    :pswitch_5
    sget-object p0, Lcom/reandroid/app/AndroidApiLevel;->N:Lcom/reandroid/app/AndroidApiLevel;

    return-object p0

    .line 212
    :pswitch_6
    sget-object p0, Lcom/reandroid/app/AndroidApiLevel;->B:Lcom/reandroid/app/AndroidApiLevel;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x23
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static values()[Lcom/reandroid/app/AndroidApiLevel;
    .locals 1

    .line 229
    sget-object v0, Lcom/reandroid/app/AndroidApiLevel;->VALUES:[Lcom/reandroid/app/AndroidApiLevel;

    invoke-virtual {v0}, [Lcom/reandroid/app/AndroidApiLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/app/AndroidApiLevel;

    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/app/AndroidApiLevel;)I
    .locals 0

    .line 183
    iget p0, p0, Lcom/reandroid/app/AndroidApiLevel;->api:I

    iget p1, p1, Lcom/reandroid/app/AndroidApiLevel;->api:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 18
    check-cast p1, Lcom/reandroid/app/AndroidApiLevel;

    invoke-virtual {p0, p1}, Lcom/reandroid/app/AndroidApiLevel;->compareTo(Lcom/reandroid/app/AndroidApiLevel;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getApi()I
    .locals 0

    .line 166
    iget p0, p0, Lcom/reandroid/app/AndroidApiLevel;->api:I

    return p0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 0

    .line 178
    iget-object p0, p0, Lcom/reandroid/app/AndroidApiLevel;->description:Ljava/lang/String;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/reandroid/app/AndroidApiLevel;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 0

    .line 172
    iget-object p0, p0, Lcom/reandroid/app/AndroidApiLevel;->version:Ljava/lang/String;

    return-object p0
.end method

.method public getVersionMax()Ljava/lang/String;
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/reandroid/app/AndroidApiLevel;->versionMax:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 193
    iget p0, p0, Lcom/reandroid/app/AndroidApiLevel;->api:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/app/AndroidApiLevel;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/reandroid/app/AndroidApiLevel;->api:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/app/AndroidApiLevel;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/app/AndroidApiLevel;->version:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
