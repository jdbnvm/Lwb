.class public Lcom/reandroid/arsc/coder/CommonType;
.super Ljava/lang/Object;
.source "CommonType.java"


# static fields
.field public static final ANIM:Lcom/reandroid/arsc/coder/CommonType;

.field public static final ANIMATOR:Lcom/reandroid/arsc/coder/CommonType;

.field public static final BOOL:Lcom/reandroid/arsc/coder/CommonType;

.field public static final COLOR:Lcom/reandroid/arsc/coder/CommonType;

.field private static final COMPLEX_TYPES:[Ljava/lang/String;

.field public static final DIMEN:Lcom/reandroid/arsc/coder/CommonType;

.field public static final DRAWABLE:Lcom/reandroid/arsc/coder/CommonType;

.field public static final FONT:Lcom/reandroid/arsc/coder/CommonType;

.field public static final FRACTION:Lcom/reandroid/arsc/coder/CommonType;

.field public static final ID:Lcom/reandroid/arsc/coder/CommonType;

.field public static final INTEGER:Lcom/reandroid/arsc/coder/CommonType;

.field public static final INTERPOLATOR:Lcom/reandroid/arsc/coder/CommonType;

.field public static final LAYOUT:Lcom/reandroid/arsc/coder/CommonType;

.field public static final MENU:Lcom/reandroid/arsc/coder/CommonType;

.field public static final MIPMAP:Lcom/reandroid/arsc/coder/CommonType;

.field public static final NAVIGATION:Lcom/reandroid/arsc/coder/CommonType;

.field public static final RAW:Lcom/reandroid/arsc/coder/CommonType;

.field public static final STRING:Lcom/reandroid/arsc/coder/CommonType;

.field public static final TRANSITION:Lcom/reandroid/arsc/coder/CommonType;

.field private static final TYPE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/arsc/coder/CommonType;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALUES:[Lcom/reandroid/arsc/coder/CommonType;

.field public static final XML:Lcom/reandroid/arsc/coder/CommonType;


# instance fields
.field private final hash:I

.field private final name:Ljava/lang/String;

.field private final valueTypes:[Lcom/reandroid/arsc/value/ValueType;


# direct methods
.method static constructor <clinit>()V
    .locals 27

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 51
    sput-object v0, Lcom/reandroid/arsc/coder/CommonType;->TYPE_MAP:Ljava/util/Map;

    .line 52
    new-instance v1, Lcom/reandroid/arsc/coder/CommonType;

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v4, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const/16 v20, 0x0

    aput-object v4, v3, v20

    const-string v4, "anim"

    invoke-direct {v1, v4, v3}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 55
    iget-object v3, v1, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sput-object v1, Lcom/reandroid/arsc/coder/CommonType;->ANIM:Lcom/reandroid/arsc/coder/CommonType;

    .line 57
    new-instance v3, Lcom/reandroid/arsc/coder/CommonType;

    new-array v4, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v5, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v5, v4, v20

    const-string v5, "animator"

    invoke-direct {v3, v5, v4}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 60
    iget-object v4, v3, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sput-object v3, Lcom/reandroid/arsc/coder/CommonType;->ANIMATOR:Lcom/reandroid/arsc/coder/CommonType;

    move-object v4, v3

    .line 62
    new-instance v3, Lcom/reandroid/arsc/coder/CommonType;

    new-array v5, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v6, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    aput-object v6, v5, v20

    const-string v6, "bool"

    invoke-direct {v3, v6, v5}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 65
    iget-object v5, v3, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sput-object v3, Lcom/reandroid/arsc/coder/CommonType;->BOOL:Lcom/reandroid/arsc/coder/CommonType;

    move-object v5, v4

    .line 67
    new-instance v4, Lcom/reandroid/arsc/coder/CommonType;

    const/4 v6, 0x4

    new-array v7, v6, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v8, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v8, v7, v20

    sget-object v8, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v8, v7, v2

    sget-object v8, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    const/4 v9, 0x2

    aput-object v8, v7, v9

    sget-object v8, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    const/16 v21, 0x3

    aput-object v8, v7, v21

    const-string v8, "color"

    invoke-direct {v4, v8, v7}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 73
    iget-object v7, v4, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sput-object v4, Lcom/reandroid/arsc/coder/CommonType;->COLOR:Lcom/reandroid/arsc/coder/CommonType;

    move-object v7, v5

    .line 75
    new-instance v5, Lcom/reandroid/arsc/coder/CommonType;

    new-array v8, v6, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v10, Lcom/reandroid/arsc/value/ValueType;->DIMENSION:Lcom/reandroid/arsc/value/ValueType;

    aput-object v10, v8, v20

    sget-object v10, Lcom/reandroid/arsc/value/ValueType;->FRACTION:Lcom/reandroid/arsc/value/ValueType;

    aput-object v10, v8, v2

    sget-object v10, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    aput-object v10, v8, v9

    sget-object v10, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    aput-object v10, v8, v21

    const-string v10, "dimen"

    invoke-direct {v5, v10, v8}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 81
    iget-object v8, v5, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sput-object v5, Lcom/reandroid/arsc/coder/CommonType;->DIMEN:Lcom/reandroid/arsc/coder/CommonType;

    move v8, v6

    .line 83
    new-instance v6, Lcom/reandroid/arsc/coder/CommonType;

    const/4 v10, 0x5

    new-array v11, v10, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v11, v20

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v11, v2

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v11, v9

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v11, v21

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v11, v8

    const-string v12, "drawable"

    invoke-direct {v6, v12, v11}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 90
    iget-object v11, v6, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v11, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sput-object v6, Lcom/reandroid/arsc/coder/CommonType;->DRAWABLE:Lcom/reandroid/arsc/coder/CommonType;

    move-object v11, v7

    .line 92
    new-instance v7, Lcom/reandroid/arsc/coder/CommonType;

    new-array v12, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v13, Lcom/reandroid/arsc/value/ValueType;->FRACTION:Lcom/reandroid/arsc/value/ValueType;

    aput-object v13, v12, v20

    const-string v13, "fraction"

    invoke-direct {v7, v13, v12}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 95
    iget-object v12, v7, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v12, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sput-object v7, Lcom/reandroid/arsc/coder/CommonType;->FRACTION:Lcom/reandroid/arsc/coder/CommonType;

    move v12, v8

    .line 97
    new-instance v8, Lcom/reandroid/arsc/coder/CommonType;

    new-array v13, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v14, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v14, v13, v20

    const-string v14, "font"

    invoke-direct {v8, v14, v13}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 100
    iget-object v13, v8, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v13, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sput-object v8, Lcom/reandroid/arsc/coder/CommonType;->FONT:Lcom/reandroid/arsc/coder/CommonType;

    .line 102
    new-instance v13, Lcom/reandroid/arsc/coder/CommonType;

    new-array v14, v9, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v15, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    aput-object v15, v14, v20

    sget-object v15, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v15, v14, v2

    const-string v15, "id"

    invoke-direct {v13, v15, v14}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 106
    iget-object v14, v13, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sput-object v13, Lcom/reandroid/arsc/coder/CommonType;->ID:Lcom/reandroid/arsc/coder/CommonType;

    .line 108
    new-instance v14, Lcom/reandroid/arsc/coder/CommonType;

    new-array v15, v9, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v16, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    aput-object v16, v15, v20

    sget-object v16, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    aput-object v16, v15, v2

    move/from16 v16, v9

    const-string v9, "integer"

    invoke-direct {v14, v9, v15}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 112
    iget-object v9, v14, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sput-object v14, Lcom/reandroid/arsc/coder/CommonType;->INTEGER:Lcom/reandroid/arsc/coder/CommonType;

    move-object v9, v11

    .line 114
    new-instance v11, Lcom/reandroid/arsc/coder/CommonType;

    new-array v15, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v17, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v17, v15, v20

    move/from16 v17, v12

    const-string v12, "interpolator"

    invoke-direct {v11, v12, v15}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 117
    iget-object v12, v11, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sput-object v11, Lcom/reandroid/arsc/coder/CommonType;->INTERPOLATOR:Lcom/reandroid/arsc/coder/CommonType;

    .line 119
    new-instance v12, Lcom/reandroid/arsc/coder/CommonType;

    new-array v15, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v18, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v18, v15, v20

    const-string v10, "layout"

    invoke-direct {v12, v10, v15}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 122
    iget-object v10, v12, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sput-object v12, Lcom/reandroid/arsc/coder/CommonType;->LAYOUT:Lcom/reandroid/arsc/coder/CommonType;

    move-object v10, v9

    move-object v9, v13

    .line 124
    new-instance v13, Lcom/reandroid/arsc/coder/CommonType;

    new-array v15, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v19, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v19, v15, v20

    move/from16 v19, v2

    const-string v2, "menu"

    invoke-direct {v13, v2, v15}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 127
    iget-object v2, v13, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v2, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sput-object v13, Lcom/reandroid/arsc/coder/CommonType;->MENU:Lcom/reandroid/arsc/coder/CommonType;

    move-object v2, v10

    move-object v10, v14

    .line 129
    new-instance v14, Lcom/reandroid/arsc/coder/CommonType;

    const/4 v15, 0x5

    new-array v15, v15, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v18, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v18, v15, v20

    sget-object v18, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v18, v15, v19

    sget-object v18, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    aput-object v18, v15, v16

    sget-object v18, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    aput-object v18, v15, v21

    sget-object v18, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v18, v15, v17

    move-object/from16 v18, v1

    const-string v1, "mipmap"

    invoke-direct {v14, v1, v15}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 136
    iget-object v1, v14, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    sput-object v14, Lcom/reandroid/arsc/coder/CommonType;->MIPMAP:Lcom/reandroid/arsc/coder/CommonType;

    .line 138
    new-instance v15, Lcom/reandroid/arsc/coder/CommonType;

    move/from16 v1, v19

    move-object/from16 v19, v2

    new-array v2, v1, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v22, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v22, v2, v20

    const-string v1, "navigation"

    invoke-direct {v15, v1, v2}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 141
    iget-object v1, v15, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    sput-object v15, Lcom/reandroid/arsc/coder/CommonType;->NAVIGATION:Lcom/reandroid/arsc/coder/CommonType;

    .line 143
    new-instance v1, Lcom/reandroid/arsc/coder/CommonType;

    move-object/from16 v22, v3

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v23, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v23, v3, v20

    const-string v2, "raw"

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 146
    iget-object v2, v1, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    sput-object v1, Lcom/reandroid/arsc/coder/CommonType;->RAW:Lcom/reandroid/arsc/coder/CommonType;

    .line 148
    new-instance v2, Lcom/reandroid/arsc/coder/CommonType;

    move-object/from16 v23, v1

    const/4 v3, 0x1

    new-array v1, v3, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v24, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v24, v1, v20

    const-string v3, "string"

    invoke-direct {v2, v3, v1}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 151
    iget-object v1, v2, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sput-object v2, Lcom/reandroid/arsc/coder/CommonType;->STRING:Lcom/reandroid/arsc/coder/CommonType;

    .line 153
    new-instance v1, Lcom/reandroid/arsc/coder/CommonType;

    move-object/from16 v24, v2

    const/4 v3, 0x1

    new-array v2, v3, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v25, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v25, v2, v20

    const-string v3, "transition"

    invoke-direct {v1, v3, v2}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 156
    iget-object v2, v1, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sput-object v1, Lcom/reandroid/arsc/coder/CommonType;->TRANSITION:Lcom/reandroid/arsc/coder/CommonType;

    .line 158
    new-instance v2, Lcom/reandroid/arsc/coder/CommonType;

    move-object/from16 v25, v1

    const/4 v3, 0x1

    new-array v1, v3, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v26, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v26, v1, v20

    const-string v3, "xml"

    invoke-direct {v2, v3, v1}, Lcom/reandroid/arsc/coder/CommonType;-><init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V

    .line 161
    iget-object v1, v2, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    sput-object v2, Lcom/reandroid/arsc/coder/CommonType;->XML:Lcom/reandroid/arsc/coder/CommonType;

    move-object/from16 v0, v19

    move-object/from16 v19, v2

    move-object v2, v0

    move-object/from16 v0, v23

    move/from16 v23, v16

    move-object/from16 v16, v0

    move/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v3, v22

    move-object/from16 v17, v24

    move-object/from16 v18, v25

    const/16 v22, 0x1

    .line 164
    filled-new-array/range {v1 .. v19}, [Lcom/reandroid/arsc/coder/CommonType;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/coder/CommonType;->VALUES:[Lcom/reandroid/arsc/coder/CommonType;

    .line 186
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "attr"

    aput-object v1, v0, v20

    const-string v1, "array"

    aput-object v1, v0, v22

    const-string v1, "plurals"

    aput-object v1, v0, v23

    const-string v1, "style"

    aput-object v1, v0, v21

    sput-object v0, Lcom/reandroid/arsc/coder/CommonType;->COMPLEX_TYPES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)V
    .locals 0

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 199
    iput-object p1, p0, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    .line 200
    iput-object p2, p0, Lcom/reandroid/arsc/coder/CommonType;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    .line 201
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    mul-int/lit8 p2, p1, 0x1f

    add-int/2addr p2, p1

    .line 203
    iput p2, p0, Lcom/reandroid/arsc/coder/CommonType;->hash:I

    return-void
.end method

.method public static getExpectedTypes(Ljava/lang/String;)[Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 260
    invoke-static {p0}, Lcom/reandroid/arsc/coder/CommonType;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/coder/CommonType;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CommonType;->valueTypes()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getValues()[Lcom/reandroid/arsc/coder/CommonType;
    .locals 1

    .line 254
    sget-object v0, Lcom/reandroid/arsc/coder/CommonType;->VALUES:[Lcom/reandroid/arsc/coder/CommonType;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/coder/CommonType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/coder/CommonType;

    return-object v0
.end method

.method public static isCommonTypeName(Ljava/lang/String;)Z
    .locals 1

    .line 267
    sget-object v0, Lcom/reandroid/arsc/coder/CommonType;->TYPE_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 268
    invoke-static {p0}, Lcom/reandroid/arsc/coder/CommonType;->isComplexTypeName(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isComplexTypeName(Ljava/lang/String;)Z
    .locals 5

    .line 271
    sget-object v0, Lcom/reandroid/arsc/coder/CommonType;->COMPLEX_TYPES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 272
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/coder/CommonType;
    .locals 1

    .line 257
    sget-object v0, Lcom/reandroid/arsc/coder/CommonType;->TYPE_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/coder/CommonType;

    return-object p0
.end method


# virtual methods
.method public contains(Lcom/reandroid/arsc/value/ValueType;)Z
    .locals 4

    .line 222
    iget-object p0, p0, Lcom/reandroid/arsc/coder/CommonType;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    if-ne v3, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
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

.method public hashCode()I
    .locals 0

    .line 235
    iget p0, p0, Lcom/reandroid/arsc/coder/CommonType;->hash:I

    return p0
.end method

.method public isDifferent(Lcom/reandroid/arsc/value/ValueType;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 214
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-eq p1, v0, :cond_0

    .line 216
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    .line 219
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CommonType;->contains(Lcom/reandroid/arsc/value/ValueType;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public name()Ljava/lang/String;
    .locals 0

    .line 207
    iget-object p0, p0, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 240
    iget-object v1, p0, Lcom/reandroid/arsc/coder/CommonType;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    const-string v1, ", types = ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    iget-object p0, p0, Lcom/reandroid/arsc/coder/CommonType;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    const/4 v1, 0x0

    .line 243
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-eqz v1, :cond_0

    .line 245
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x5d

    .line 249
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 250
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public valueTypes()[Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/reandroid/arsc/coder/CommonType;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
