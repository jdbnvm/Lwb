.class public final enum Lcom/reandroid/arsc/value/AttributeDataFormat;
.super Ljava/lang/Enum;
.source "AttributeDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/value/AttributeDataFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum ANY:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field private static final BAG_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum BOOL:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum COLOR:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum DIMENSION:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum ENUM:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum FLAG:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum FLOAT:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum FRACTION:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum REFERENCE:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field public static final enum STRING:Lcom/reandroid/arsc/value/AttributeDataFormat;

.field private static final VALUE_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;


# instance fields
.field private final mask:I

.field private final valueTypes:[Lcom/reandroid/arsc/value/ValueType;


# direct methods
.method static constructor <clinit>()V
    .locals 18

    .line 22
    new-instance v0, Lcom/reandroid/arsc/value/AttributeDataFormat;

    const/4 v1, 0x5

    new-array v2, v1, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->DYNAMIC_REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->DYNAMIC_ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    const/4 v8, 0x4

    aput-object v3, v2, v8

    const-string v3, "REFERENCE"

    invoke-direct {v0, v3, v4, v5, v2}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->REFERENCE:Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 30
    new-instance v2, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v3, v6, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v9, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    aput-object v9, v3, v4

    sget-object v9, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    aput-object v9, v3, v5

    const-string v9, "INTEGER"

    invoke-direct {v2, v9, v5, v8, v3}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v2, Lcom/reandroid/arsc/value/AttributeDataFormat;->INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 34
    new-instance v3, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v9, v5, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v10, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    aput-object v10, v9, v4

    const-string v10, "BOOL"

    const/16 v11, 0x8

    invoke-direct {v3, v10, v6, v11, v9}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v3, Lcom/reandroid/arsc/value/AttributeDataFormat;->BOOL:Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-object v9, v2

    move-object v2, v3

    .line 37
    new-instance v3, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v10, v8, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v10, v4

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB8:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v10, v5

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v10, v6

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB4:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v10, v7

    const-string v12, "COLOR"

    const/16 v13, 0x10

    invoke-direct {v3, v12, v7, v13, v10}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v3, Lcom/reandroid/arsc/value/AttributeDataFormat;->COLOR:Lcom/reandroid/arsc/value/AttributeDataFormat;

    move v7, v4

    .line 43
    new-instance v4, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v10, v5, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v10, v7

    const-string v12, "FLOAT"

    const/16 v13, 0x20

    invoke-direct {v4, v12, v8, v13, v10}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v4, Lcom/reandroid/arsc/value/AttributeDataFormat;->FLOAT:Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 46
    new-instance v8, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v10, v5, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->DIMENSION:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v10, v7

    const-string v12, "DIMENSION"

    const/16 v13, 0x40

    invoke-direct {v8, v12, v1, v13, v10}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v8, Lcom/reandroid/arsc/value/AttributeDataFormat;->DIMENSION:Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 49
    new-instance v1, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v10, v5, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v12, Lcom/reandroid/arsc/value/ValueType;->FRACTION:Lcom/reandroid/arsc/value/ValueType;

    aput-object v12, v10, v7

    const-string v12, "FRACTION"

    const/4 v13, 0x6

    const/16 v14, 0x80

    invoke-direct {v1, v12, v13, v14, v10}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->FRACTION:Lcom/reandroid/arsc/value/AttributeDataFormat;

    move v10, v7

    .line 52
    new-instance v7, Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-static {}, Lcom/reandroid/arsc/value/ValueType;->values()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v12

    invoke-virtual {v12}, [Lcom/reandroid/arsc/value/ValueType;->clone()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Lcom/reandroid/arsc/value/ValueType;

    const-string v13, "ANY"

    const/4 v14, 0x7

    const v15, 0xffff

    invoke-direct {v7, v13, v14, v15, v12}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v7, Lcom/reandroid/arsc/value/AttributeDataFormat;->ANY:Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-object v12, v8

    .line 54
    new-instance v8, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v13, v6, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v14, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    aput-object v14, v13, v10

    sget-object v14, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    aput-object v14, v13, v5

    const-string v14, "ENUM"

    const/high16 v15, 0x10000

    invoke-direct {v8, v14, v11, v15, v13}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v8, Lcom/reandroid/arsc/value/AttributeDataFormat;->ENUM:Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-object v11, v1

    move-object v1, v9

    .line 58
    new-instance v9, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v13, v6, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v14, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    aput-object v14, v13, v10

    sget-object v14, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    aput-object v14, v13, v5

    const-string v14, "FLAG"

    const/16 v15, 0x9

    move/from16 v16, v10

    const/high16 v10, 0x20000

    invoke-direct {v9, v14, v15, v10, v13}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v9, Lcom/reandroid/arsc/value/AttributeDataFormat;->FLAG:Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 62
    new-instance v10, Lcom/reandroid/arsc/value/AttributeDataFormat;

    new-array v5, v5, [Lcom/reandroid/arsc/value/ValueType;

    sget-object v13, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v13, v5, v16

    const-string v13, "STRING"

    const/16 v14, 0xa

    invoke-direct {v10, v13, v14, v6, v5}, Lcom/reandroid/arsc/value/AttributeDataFormat;-><init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V

    sput-object v10, Lcom/reandroid/arsc/value/AttributeDataFormat;->STRING:Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-object v6, v11

    move-object v5, v12

    .line 20
    filled-new-array/range {v0 .. v10}, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v11

    move-object/from16 v17, v9

    move-object v9, v8

    move-object v8, v10

    move-object/from16 v10, v17

    sput-object v11, Lcom/reandroid/arsc/value/AttributeDataFormat;->$VALUES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-object/from16 v17, v2

    move-object v2, v1

    move-object v1, v8

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object/from16 v3, v17

    .line 265
    filled-new-array/range {v0 .. v8}, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->VALUE_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 277
    filled-new-array {v9, v10}, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->BAG_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II[Lcom/reandroid/arsc/value/ValueType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Lcom/reandroid/arsc/value/ValueType;",
            ")V"
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 70
    iput p3, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->mask:I

    .line 71
    iput-object p4, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    return-void
.end method

.method public static contains([Lcom/reandroid/arsc/value/AttributeDataFormat;Lcom/reandroid/arsc/value/ValueType;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 257
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    if-eqz v3, :cond_0

    .line 258
    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->contains(Lcom/reandroid/arsc/value/ValueType;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static decodeValueTypes(I)[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 6

    const v0, 0xffff

    and-int v1, p0, v0

    if-ne v1, v0, :cond_0

    .line 163
    sget-object p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->ANY:Lcom/reandroid/arsc/value/AttributeDataFormat;

    filled-new-array {p0}, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    return-object p0

    :cond_0
    and-int/lit16 p0, p0, 0xff

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 169
    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    new-array v0, v0, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 170
    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->VALUE_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 171
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_3

    and-int/lit8 v5, p0, 0x1

    if-eqz v5, :cond_2

    .line 175
    aget-object v5, v1, v3

    aput-object v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    :cond_2
    shr-int/lit8 p0, p0, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static fromBagTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 236
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 237
    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->BAG_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 238
    invoke-virtual {v4}, Lcom/reandroid/arsc/value/AttributeDataFormat;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 224
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 225
    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->VALUE_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 226
    invoke-virtual {v4}, Lcom/reandroid/arsc/value/AttributeDataFormat;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static getExpectedValueTypes(Ljava/lang/String;)[Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 246
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 248
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseValueTypes(Ljava/lang/String;)[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 186
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 187
    const-string v1, "\\s*\\|\\s*"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 188
    sget-object v1, Lcom/reandroid/arsc/value/AttributeDataFormat;->VALUE_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    array-length v1, v1

    new-array v1, v1, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 190
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v6, p0, v4

    .line 191
    invoke-static {v6}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromValueTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 193
    aput-object v6, v1, v5

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v5, :cond_3

    return-object v0

    .line 200
    :cond_3
    new-array p0, v5, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    .line 201
    invoke-static {v1, v3, p0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0
.end method

.method public static sum([Lcom/reandroid/arsc/value/AttributeDataFormat;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 152
    :cond_0
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_2

    aget-object v3, p0, v0

    if-eqz v3, :cond_1

    .line 156
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getMask()I

    move-result v3

    or-int/2addr v2, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public static toString([Lcom/reandroid/arsc/value/AttributeDataFormat;)Ljava/lang/String;
    .locals 8

    if-eqz p0, :cond_4

    .line 120
    array-length v0, p0

    if-eqz v0, :cond_4

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 127
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v5, p0, v2

    .line 128
    sget-object v6, Lcom/reandroid/arsc/value/AttributeDataFormat;->ENUM:Lcom/reandroid/arsc/value/AttributeDataFormat;

    if-eq v5, v6, :cond_2

    sget-object v6, Lcom/reandroid/arsc/value/AttributeDataFormat;->FLAG:Lcom/reandroid/arsc/value/AttributeDataFormat;

    if-eq v5, v6, :cond_2

    .line 131
    sget-object v6, Lcom/reandroid/arsc/value/AttributeDataFormat;->ANY:Lcom/reandroid/arsc/value/AttributeDataFormat;

    if-ne v5, v6, :cond_0

    .line 132
    invoke-virtual {v6}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :cond_0
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getMask()I

    move-result v6

    and-int v7, v3, v6

    if-eq v7, v6, :cond_2

    if-eqz v4, :cond_1

    const/16 v4, 0x7c

    .line 139
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 141
    :cond_1
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    or-int/2addr v3, v6

    const/4 v4, 0x1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 145
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static toStringValueTypes(I)Ljava/lang/String;
    .locals 0

    .line 117
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->decodeValueTypes(I)[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->toString([Lcom/reandroid/arsc/value/AttributeDataFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static typeOfBag(I)Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 5

    .line 213
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->BAG_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 214
    invoke-virtual {v3, p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->matches(I)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 5

    .line 205
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->VALUE_TYPES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 206
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getMask()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 1

    .line 20
    const-class v0, Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/AttributeDataFormat;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 1

    .line 20
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->$VALUES:[Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/value/AttributeDataFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    return-object v0
.end method


# virtual methods
.method public contains(Lcom/reandroid/arsc/value/ValueType;)Z
    .locals 3

    .line 89
    iget-object p0, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    const/4 v0, 0x0

    move v1, v0

    .line 90
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 91
    aget-object v2, p0, v1

    if-ne p1, v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getMask()I
    .locals 0

    .line 75
    iget p0, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->mask:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValueTypes()[Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0}, [Lcom/reandroid/arsc/value/ValueType;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method

.method public matches(I)Z
    .locals 0

    .line 78
    iget p0, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->mask:I

    and-int/2addr p1, p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    .line 104
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 105
    iget-object p0, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    const/4 v1, 0x0

    .line 106
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-eqz v1, :cond_0

    const/16 v2, 0x2c

    .line 108
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 110
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x7d

    .line 112
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 113
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public valueTypes()[Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes:[Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
