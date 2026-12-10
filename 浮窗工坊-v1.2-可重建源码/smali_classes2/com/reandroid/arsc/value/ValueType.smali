.class public final enum Lcom/reandroid/arsc/value/ValueType;
.super Ljava/lang/Enum;
.source "ValueType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/value/ValueType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/value/ValueType;

.field public static final enum ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum DEC:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum DIMENSION:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum DYNAMIC_ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum DYNAMIC_REFERENCE:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum FLOAT:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum FRACTION:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum HEX:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum NULL:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum REFERENCE:Lcom/reandroid/arsc/value/ValueType;

.field public static final enum STRING:Lcom/reandroid/arsc/value/ValueType;

.field private static sortedValues:[Lcom/reandroid/arsc/value/ValueType;

.field private static valueTypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/arsc/value/ValueType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mByte:B

.field private final typeName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 21

    .line 26
    new-instance v1, Lcom/reandroid/arsc/value/ValueType;

    const/4 v0, 0x0

    const-string v2, ""

    const-string v3, "NULL"

    invoke-direct {v1, v3, v0, v0, v2}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v1, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    .line 27
    new-instance v2, Lcom/reandroid/arsc/value/ValueType;

    const-string v0, "REFERENCE"

    const/4 v3, 0x1

    const-string v4, "reference"

    invoke-direct {v2, v0, v3, v3, v4}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v2, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    .line 28
    new-instance v3, Lcom/reandroid/arsc/value/ValueType;

    const-string v0, "ATTRIBUTE"

    const/4 v5, 0x2

    invoke-direct {v3, v0, v5, v5, v4}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v3, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    .line 29
    new-instance v0, Lcom/reandroid/arsc/value/ValueType;

    const-string v5, "float"

    const-string v6, "FLOAT"

    const/4 v7, 0x3

    const/4 v8, 0x4

    invoke-direct {v0, v6, v7, v8, v5}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v0, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    .line 30
    new-instance v5, Lcom/reandroid/arsc/value/ValueType;

    const-string v6, "dimension"

    const-string v9, "DIMENSION"

    const/4 v10, 0x5

    invoke-direct {v5, v9, v8, v10, v6}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v5, Lcom/reandroid/arsc/value/ValueType;->DIMENSION:Lcom/reandroid/arsc/value/ValueType;

    .line 31
    new-instance v6, Lcom/reandroid/arsc/value/ValueType;

    const-string v8, "fraction"

    const-string v9, "FRACTION"

    const/4 v11, 0x6

    invoke-direct {v6, v9, v10, v11, v8}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v6, Lcom/reandroid/arsc/value/ValueType;->FRACTION:Lcom/reandroid/arsc/value/ValueType;

    .line 32
    new-instance v8, Lcom/reandroid/arsc/value/ValueType;

    const-string v9, "DEC"

    const/16 v10, 0x10

    const-string v12, "integer"

    invoke-direct {v8, v9, v11, v10, v12}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v8, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    move-object v9, v8

    .line 33
    new-instance v8, Lcom/reandroid/arsc/value/ValueType;

    const/16 v10, 0x11

    const-string v11, "HEX"

    const/4 v13, 0x7

    invoke-direct {v8, v11, v13, v10, v12}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v8, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    move-object v10, v9

    .line 34
    new-instance v9, Lcom/reandroid/arsc/value/ValueType;

    const/16 v11, 0x12

    const-string v12, "bool"

    const-string v14, "BOOLEAN"

    const/16 v15, 0x8

    invoke-direct {v9, v14, v15, v11, v12}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v9, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    move-object v11, v10

    .line 35
    new-instance v10, Lcom/reandroid/arsc/value/ValueType;

    const-string v12, "COLOR_ARGB8"

    const/16 v14, 0x9

    const/16 v15, 0x1c

    const-string v13, "color"

    invoke-direct {v10, v12, v14, v15, v13}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v10, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    move-object v12, v11

    .line 36
    new-instance v11, Lcom/reandroid/arsc/value/ValueType;

    const/16 v14, 0xa

    const/16 v15, 0x1d

    const-string v7, "COLOR_RGB8"

    invoke-direct {v11, v7, v14, v15, v13}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v11, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    move-object v7, v12

    .line 37
    new-instance v12, Lcom/reandroid/arsc/value/ValueType;

    const/16 v14, 0xb

    const/16 v15, 0x1e

    move-object/from16 v18, v0

    const-string v0, "COLOR_ARGB4"

    invoke-direct {v12, v0, v14, v15, v13}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    .line 38
    new-instance v0, Lcom/reandroid/arsc/value/ValueType;

    const/16 v14, 0xc

    const/16 v15, 0x1f

    move-object/from16 v19, v1

    const-string v1, "COLOR_RGB4"

    invoke-direct {v0, v1, v14, v15, v13}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    .line 39
    new-instance v14, Lcom/reandroid/arsc/value/ValueType;

    const/16 v1, 0xd

    const-string v13, "string"

    const-string v15, "STRING"

    move-object/from16 v20, v0

    const/4 v0, 0x3

    invoke-direct {v14, v15, v1, v0, v13}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v14, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    .line 40
    new-instance v15, Lcom/reandroid/arsc/value/ValueType;

    const-string v0, "DYNAMIC_REFERENCE"

    const/16 v1, 0xe

    const/4 v13, 0x7

    invoke-direct {v15, v0, v1, v13, v4}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v15, Lcom/reandroid/arsc/value/ValueType;->DYNAMIC_REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    .line 41
    new-instance v0, Lcom/reandroid/arsc/value/ValueType;

    const-string v1, "DYNAMIC_ATTRIBUTE"

    const/16 v13, 0xf

    move-object/from16 v17, v2

    const/16 v2, 0x8

    invoke-direct {v0, v1, v13, v2, v4}, Lcom/reandroid/arsc/value/ValueType;-><init>(Ljava/lang/String;IBLjava/lang/String;)V

    sput-object v0, Lcom/reandroid/arsc/value/ValueType;->DYNAMIC_ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    move-object/from16 v16, v0

    move-object/from16 v2, v17

    move-object/from16 v4, v18

    move-object/from16 v1, v19

    move-object/from16 v13, v20

    .line 24
    filled-new-array/range {v1 .. v16}, [Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ValueType;->$VALUES:[Lcom/reandroid/arsc/value/ValueType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IBLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 46
    iput-byte p3, p0, Lcom/reandroid/arsc/value/ValueType;->mByte:B

    .line 47
    iput-object p4, p0, Lcom/reandroid/arsc/value/ValueType;->typeName:Ljava/lang/String;

    return-void
.end method

.method public static colorType(Lcom/reandroid/graphics/AndroidColor$Type;)Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 104
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne p0, v0, :cond_0

    .line 105
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    return-object p0

    .line 107
    :cond_0
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne p0, v0, :cond_1

    .line 108
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    return-object p0

    .line 110
    :cond_1
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne p0, v0, :cond_2

    .line 111
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    return-object p0

    .line 113
    :cond_2
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne p0, v0, :cond_3

    .line 114
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static colorType(Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/graphics/AndroidColor$Type;
    .locals 1

    .line 89
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_0

    .line 90
    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    .line 92
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_1

    .line 93
    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    .line 95
    :cond_1
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_2

    .line 96
    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    .line 98
    :cond_2
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v0, :cond_3

    .line 99
    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static fromName(Ljava/lang/String;)Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 86
    invoke-static {}, Lcom/reandroid/arsc/value/ValueType;->getValueTypeMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method

.method private static getSortedValues()[Lcom/reandroid/arsc/value/ValueType;
    .locals 7

    .line 119
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->sortedValues:[Lcom/reandroid/arsc/value/ValueType;

    if-eqz v0, :cond_0

    return-object v0

    .line 122
    :cond_0
    const-class v0, Lcom/reandroid/arsc/value/ValueType;

    monitor-enter v0

    const/16 v1, 0x20

    .line 123
    :try_start_0
    new-array v1, v1, [Lcom/reandroid/arsc/value/ValueType;

    .line 124
    invoke-static {}, Lcom/reandroid/arsc/value/ValueType;->values()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v2

    .line 125
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 126
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/ValueType;->getByte()B

    move-result v6

    and-int/lit16 v6, v6, 0xff

    aput-object v5, v1, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 128
    :cond_1
    sput-object v1, Lcom/reandroid/arsc/value/ValueType;->sortedValues:[Lcom/reandroid/arsc/value/ValueType;

    .line 129
    monitor-exit v0

    return-object v1

    .line 130
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_1
.end method

.method private static getValueTypeMap()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/arsc/value/ValueType;",
            ">;"
        }
    .end annotation

    .line 133
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->valueTypeMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    return-object v0

    .line 136
    :cond_0
    const-class v0, Lcom/reandroid/arsc/value/ValueType;

    monitor-enter v0

    .line 137
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 138
    invoke-static {}, Lcom/reandroid/arsc/value/ValueType;->values()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v2

    .line 139
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 140
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/ValueType;->name()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 142
    :cond_1
    sput-object v1, Lcom/reandroid/arsc/value/ValueType;->valueTypeMap:Ljava/util/Map;

    .line 143
    monitor-exit v0

    return-object v1

    .line 144
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_1
.end method

.method public static valueOf(B)Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    and-int/lit16 p0, p0, 0xff

    .line 73
    invoke-static {p0}, Lcom/reandroid/arsc/value/ValueType;->valueOf(I)Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ValueType;
    .locals 3

    const/4 v0, 0x0

    if-gez p0, :cond_0

    return-object v0

    .line 79
    :cond_0
    invoke-static {}, Lcom/reandroid/arsc/value/ValueType;->getSortedValues()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    .line 80
    array-length v2, v1

    if-ge p0, v2, :cond_1

    .line 81
    aget-object p0, v1, p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 24
    const-class v0, Lcom/reandroid/arsc/value/ValueType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 24
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->$VALUES:[Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/value/ValueType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/value/ValueType;

    return-object v0
.end method


# virtual methods
.method public getByte()B
    .locals 0

    .line 50
    iget-byte p0, p0, Lcom/reandroid/arsc/value/ValueType;->mByte:B

    return p0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/arsc/value/ValueType;->typeName:Ljava/lang/String;

    return-object p0
.end method

.method public isColor()Z
    .locals 1

    .line 56
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isInteger()Z
    .locals 1

    .line 62
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isReference()Z
    .locals 1

    .line 66
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DYNAMIC_REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DYNAMIC_ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
