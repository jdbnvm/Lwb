.class Lcom/reandroid/arsc/value/ResConfigBase;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "ResConfigBase.java"

# interfaces
.implements Lcom/reandroid/arsc/io/BlockLoad;


# static fields
.field static final LEN_localeScript:I = 0x4

.field static final LEN_localeVariant:I = 0x8

.field public static final NAME_color_mode_hdr:Ljava/lang/String; = "color_mode_hdr"

.field public static final NAME_color_mode_wide:Ljava/lang/String; = "color_mode_wide"

.field public static final NAME_config_size:Ljava/lang/String; = "config_size"

.field public static final NAME_density:Ljava/lang/String; = "density"

.field public static final NAME_gender:Ljava/lang/String; = "gender"

.field public static final NAME_input_flags_keys_hidden:Ljava/lang/String; = "input_flags_keys_hidden"

.field public static final NAME_input_flags_nav_hidden:Ljava/lang/String; = "input_flags_nav_hidden"

.field public static final NAME_keyboard:Ljava/lang/String; = "keyboard"

.field public static final NAME_language:Ljava/lang/String; = "language"

.field public static final NAME_localeScript:Ljava/lang/String; = "localeScript"

.field public static final NAME_localeVariant:Ljava/lang/String; = "localeVariant"

.field public static final NAME_mcc:Ljava/lang/String; = "mcc"

.field public static final NAME_minorVersion:Ljava/lang/String; = "minorVersion"

.field public static final NAME_mnc:Ljava/lang/String; = "mnc"

.field public static final NAME_navigation:Ljava/lang/String; = "navigation"

.field public static final NAME_orientation:Ljava/lang/String; = "orientation"

.field public static final NAME_region:Ljava/lang/String; = "region"

.field public static final NAME_screenHeight:Ljava/lang/String; = "screenHeight"

.field public static final NAME_screenHeightDp:Ljava/lang/String; = "screenHeightDp"

.field public static final NAME_screenWidth:Ljava/lang/String; = "screenWidth"

.field public static final NAME_screenWidthDp:Ljava/lang/String; = "screenWidthDp"

.field public static final NAME_screen_layout_dir:Ljava/lang/String; = "screen_layout_dir"

.field public static final NAME_screen_layout_long:Ljava/lang/String; = "screen_layout_long"

.field public static final NAME_screen_layout_round:Ljava/lang/String; = "screen_layout_round"

.field public static final NAME_screen_layout_size:Ljava/lang/String; = "screen_layout_size"

.field public static final NAME_sdkVersion:Ljava/lang/String; = "sdkVersion"

.field public static final NAME_smallestScreenWidthDp:Ljava/lang/String; = "smallestScreenWidthDp"

.field public static final NAME_touchscreen:Ljava/lang/String; = "touchscreen"

.field public static final NAME_ui_mode_night:Ljava/lang/String; = "ui_mode_night"

.field public static final NAME_ui_mode_type:Ljava/lang/String; = "ui_mode_type"

.field public static final NAME_unknownBytes:Ljava/lang/String; = "unknown_bytes"

.field private static final OFFSET_colorMode:I = 0x2d

.field private static final OFFSET_density:I = 0xa

.field private static final OFFSET_gender:I = 0xf

.field private static final OFFSET_inputFlags:I = 0xe

.field private static final OFFSET_keyboard:I = 0xc

.field private static final OFFSET_language:I = 0x4

.field private static final OFFSET_localeScript:I = 0x20

.field private static final OFFSET_localeVariant:I = 0x24

.field private static final OFFSET_mcc:I = 0x0

.field private static final OFFSET_minorVersion:I = 0x16

.field private static final OFFSET_mnc:I = 0x2

.field private static final OFFSET_navigation:I = 0xd

.field private static final OFFSET_orientation:I = 0x8

.field private static final OFFSET_region:I = 0x6

.field private static final OFFSET_reservedColorModePadding:I = 0x2e

.field private static final OFFSET_screenHeight:I = 0x12

.field private static final OFFSET_screenHeightDp:I = 0x1e

.field private static final OFFSET_screenLayout:I = 0x18

.field private static final OFFSET_screenLayout2:I = 0x2c

.field private static final OFFSET_screenWidth:I = 0x10

.field private static final OFFSET_screenWidthDp:I = 0x1c

.field private static final OFFSET_sdkVersion:I = 0x14

.field private static final OFFSET_smallestScreenWidthDp:I = 0x1a

.field private static final OFFSET_touchscreen:I = 0x9

.field private static final OFFSET_uiMode:I = 0x19

.field private static final OFFSET_unknown:I = 0x30

.field public static final SIZE_16:I = 0x10

.field public static final SIZE_28:I = 0x1c

.field public static final SIZE_32:I = 0x20

.field public static final SIZE_36:I = 0x24

.field public static final SIZE_48:I = 0x30

.field public static final SIZE_52:I = 0x34

.field public static final SIZE_56:I = 0x38

.field public static final SIZE_64:I = 0x40

.field public static final UNKNOWN_BYTES:Ljava/lang/String; = "unknown_bytes"


# instance fields
.field private final configSize:Lcom/reandroid/arsc/item/IntegerItem;

.field private final mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    const/4 v0, 0x2

    .line 36
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 37
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    .line 38
    new-instance v1, Lcom/reandroid/arsc/value/ResConfigValueContainer;

    add-int/lit8 p1, p1, -0x4

    invoke-direct {v1, p1, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;-><init>(ILcom/reandroid/arsc/item/IntegerItem;)V

    iput-object v1, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 p1, 0x0

    .line 40
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/value/ResConfigBase;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 41
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/arsc/value/ResConfigBase;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 42
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V

    return-void
.end method

.method static ensureLength(Ljava/lang/String;IC)Ljava/lang/String;
    .locals 2

    .line 440
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, p1, :cond_0

    return-object p0

    .line 444
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 445
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr p1, v0

    const/4 p0, 0x0

    :goto_0
    if-ge p0, p1, :cond_1

    .line 448
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 450
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isNullBytes([B)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 432
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 433
    aget-byte v3, p0, v2

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method static isNullChars([C)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 421
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 422
    aget-char v3, p0, v2

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static isValidSize(I)Z
    .locals 2

    const/16 v0, 0x10

    const/4 v1, 0x1

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x20

    if-eq p0, v0, :cond_1

    const/16 v0, 0x24

    if-eq p0, v0, :cond_1

    const/16 v0, 0x30

    if-eq p0, v0, :cond_1

    const/16 v0, 0x34

    if-eq p0, v0, :cond_1

    const/16 v0, 0x38

    if-eq p0, v0, :cond_1

    const/16 v0, 0x40

    if-eq p0, v0, :cond_1

    if-le p0, v0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public static nearestSize(I)I
    .locals 1

    const/16 v0, 0x10

    if-gt p0, v0, :cond_0

    return v0

    :cond_0
    const/16 v0, 0x1c

    if-gt p0, v0, :cond_1

    return v0

    :cond_1
    const/16 v0, 0x20

    if-gt p0, v0, :cond_2

    return v0

    :cond_2
    const/16 v0, 0x24

    if-gt p0, v0, :cond_3

    return v0

    :cond_3
    const/16 v0, 0x30

    if-gt p0, v0, :cond_4

    return v0

    :cond_4
    const/16 v0, 0x34

    if-gt p0, v0, :cond_5

    return v0

    :cond_5
    const/16 v0, 0x38

    if-gt p0, v0, :cond_6

    return v0

    :cond_6
    const/16 v0, 0x40

    if-gt p0, v0, :cond_7

    return v0

    .line 333
    :cond_7
    rem-int/lit8 v0, p0, 0x4

    rsub-int/lit8 v0, v0, 0x4

    rem-int/2addr v0, p0

    add-int/2addr p0, v0

    return p0
.end method

.method static toByteArray([CI)[B
    .locals 3

    .line 353
    new-array p1, p1, [B

    if-eqz p0, :cond_0

    .line 357
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 359
    aget-char v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method static toCharArray([B)[C
    .locals 4

    .line 364
    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->isNullBytes([B)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 367
    :cond_0
    array-length v0, p0

    .line 368
    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 370
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    .line 371
    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method static trimEndingZero([B)[B
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, -0x1

    const/4 v2, 0x0

    move v4, v1

    move v3, v2

    .line 401
    :goto_0
    array-length v5, p0

    if-ge v3, v5, :cond_2

    .line 402
    aget-byte v5, p0, v3

    if-eqz v5, :cond_1

    move v4, v3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-ne v4, v1, :cond_3

    return-object v0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 410
    array-length v0, p0

    if-ne v4, v0, :cond_4

    return-object p0

    .line 413
    :cond_4
    new-array v0, v4, [B

    .line 414
    invoke-static {p0, v2, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method static trimEndingZero([C)[C
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, -0x1

    const/4 v2, 0x0

    move v4, v1

    move v3, v2

    .line 380
    :goto_0
    array-length v5, p0

    if-ge v3, v5, :cond_2

    .line 381
    aget-char v5, p0, v3

    if-eqz v5, :cond_1

    move v4, v3

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-ne v4, v1, :cond_3

    return-object v0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 389
    array-length v0, p0

    if-ne v4, v0, :cond_4

    return-object p0

    .line 392
    :cond_4
    new-array v0, v4, [C

    .line 393
    invoke-static {p0, v2, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method static trimPostfix(Ljava/lang/String;C)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 456
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    add-int/lit8 v1, v0, -0x1

    if-lez v0, :cond_1

    .line 458
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_1

    const/4 v0, 0x0

    .line 459
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 460
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :cond_1
    return-object p0
.end method


# virtual methods
.method compareLocale(Lcom/reandroid/arsc/value/ResConfigBase;)I
    .locals 3

    .line 285
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v1, 0x6

    .line 286
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result v0

    iget-object v2, p1, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    .line 287
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result v1

    .line 285
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-nez v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v1, 0x4

    .line 291
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result v0

    iget-object v2, p1, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    .line 292
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result v1

    .line 290
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    :cond_0
    if-nez v0, :cond_1

    .line 296
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v1, 0x20

    .line 297
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getIntValue(I)I

    move-result v0

    iget-object v2, p1, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    .line 298
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getIntValue(I)I

    move-result v1

    .line 296
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    :cond_1
    if-nez v0, :cond_2

    .line 302
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x24

    .line 303
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getLongValue(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    iget-object p1, p1, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    .line 304
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getLongValue(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 302
    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public getColorMode()I
    .locals 1

    .line 244
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x2d

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getConfigSize()I
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getDensityValue()I
    .locals 1

    .line 142
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getGenderValue()I
    .locals 1

    .line 166
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getInputFlagsValue()I
    .locals 1

    .line 160
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getKeyboardValue()I
    .locals 1

    .line 148
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getLanguageBytes()[B
    .locals 3

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getConfigSize()I

    move-result v0

    const/16 v1, 0x10

    const/4 v2, 0x2

    if-ge v0, v1, :cond_0

    .line 113
    new-array p0, v2, [B

    return-object p0

    .line 115
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x4

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteArrayValue(II)[B

    move-result-object p0

    return-object p0
.end method

.method public getLocaleScriptBytes()[B
    .locals 2

    .line 226
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x20

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteArrayValue(II)[B

    move-result-object p0

    return-object p0
.end method

.method public getLocaleVariantBytes()[B
    .locals 2

    .line 232
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x24

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteArrayValue(II)[B

    move-result-object p0

    return-object p0
.end method

.method public getMcc()I
    .locals 1

    .line 102
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getMinorVersion()I
    .locals 1

    .line 190
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getMnc()I
    .locals 1

    .line 108
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getNavigationValue()I
    .locals 1

    .line 154
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getOrientationValue()I
    .locals 1

    .line 130
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getRegionBytes()[B
    .locals 2

    .line 121
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x6

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteArrayValue(II)[B

    move-result-object p0

    return-object p0
.end method

.method public getReservedColorModePadding()I
    .locals 1

    .line 251
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getScreenHeight()I
    .locals 1

    .line 178
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getScreenHeightDp()I
    .locals 1

    .line 220
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getScreenLayout()I
    .locals 1

    .line 196
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getScreenLayout2()I
    .locals 1

    .line 238
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x2c

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getScreenWidth()I
    .locals 1

    .line 172
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getScreenWidthDp()I
    .locals 1

    .line 214
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x1c

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getSdkVersion()I
    .locals 1

    .line 184
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getSmallestScreenWidthDp()I
    .locals 1

    .line 208
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getShortValue(I)I

    move-result p0

    return p0
.end method

.method public getTouchscreenValue()I
    .locals 1

    .line 136
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getUiMode()I
    .locals 1

    .line 202
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x19

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteValue(I)I

    move-result p0

    return p0
.end method

.method public getUnknownBytes()[B
    .locals 2

    .line 262
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getConfigSize()I

    move-result p0

    add-int/lit8 p0, p0, -0x34

    const/16 v1, 0x30

    .line 262
    invoke-virtual {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteArrayValue(II)[B

    move-result-object p0

    return-object p0
.end method

.method getValueBytes()[B
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    iget-object p1, p0, Lcom/reandroid/arsc/value/ResConfigBase;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    if-ne p2, p1, :cond_0

    .line 280
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p1

    add-int/lit8 p1, p1, -0x4

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setSize(I)V

    :cond_0
    return-void
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->countBytes()I

    move-result v0

    .line 272
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method resetValueBytes()V
    .locals 1

    .line 87
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->fill(B)V

    return-void
.end method

.method public setColorMode(I)V
    .locals 1

    .line 241
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x2d

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setConfigSize(I)V
    .locals 2

    .line 75
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfigBase;->isValidSize(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 78
    rem-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_0

    rsub-int/lit8 v0, v0, 0x4

    add-int/2addr p1, v0

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->configSize:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    add-int/lit8 p1, p1, -0x4

    .line 83
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setSize(I)V

    return-void

    .line 76
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid config size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setDensity(I)V
    .locals 1

    .line 139
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setGenderValue(I)V
    .locals 1

    .line 163
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xf

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setInputFlags(I)V
    .locals 1

    .line 157
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xe

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setKeyboard(I)V
    .locals 1

    .line 145
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xc

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setLanguageBytes([B)V
    .locals 2

    .line 118
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x4

    const/4 v1, 0x2

    invoke-virtual {p0, v0, p1, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteArrayValue(I[BI)V

    return-void
.end method

.method public setLocaleScript([B)V
    .locals 2

    .line 223
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x20

    const/4 v1, 0x4

    invoke-virtual {p0, v0, p1, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteArrayValue(I[BI)V

    return-void
.end method

.method public setLocaleVariant([B)V
    .locals 2

    .line 229
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x24

    const/16 v1, 0x8

    invoke-virtual {p0, v0, p1, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteArrayValue(I[BI)V

    return-void
.end method

.method public setMcc(I)V
    .locals 1

    .line 99
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setMinorVersion(I)V
    .locals 1

    .line 187
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x16

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setMnc(I)V
    .locals 1

    .line 105
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setNavigation(I)V
    .locals 1

    .line 151
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0xd

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setOrientation(I)V
    .locals 1

    .line 127
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setRegionBytes([B)V
    .locals 2

    .line 124
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x6

    const/4 v1, 0x2

    invoke-virtual {p0, v0, p1, v1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteArrayValue(I[BI)V

    return-void
.end method

.method public setReservedColorModePadding(I)V
    .locals 1

    .line 247
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x2e

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setScreenHeight(I)V
    .locals 1

    .line 175
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setScreenHeightDp(I)V
    .locals 1

    .line 217
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x1e

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setScreenLayout(I)V
    .locals 1

    .line 193
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x18

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setScreenLayout2(I)V
    .locals 1

    .line 235
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x2c

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setScreenWidth(I)V
    .locals 1

    .line 169
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x10

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setScreenWidthDp(I)V
    .locals 1

    .line 211
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x1c

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setSdkVersion(I)V
    .locals 1

    .line 181
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x14

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setSmallestScreenWidthDp(I)V
    .locals 1

    .line 205
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x1a

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setShortValue(II)V

    return-void
.end method

.method public setTouchscreen(I)V
    .locals 1

    .line 133
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x9

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setUiMode(I)V
    .locals 1

    .line 199
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v0, 0x19

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteValue(II)V

    return-void
.end method

.method public setUnknownBytes([B)V
    .locals 2

    .line 254
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getConfigSize()I

    move-result v0

    add-int/lit8 v0, v0, -0x34

    .line 255
    array-length v1, p1

    if-le v1, v0, :cond_0

    .line 256
    array-length v0, p1

    .line 258
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/16 v1, 0x30

    invoke-virtual {p0, v1, p1, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->setByteArrayValue(I[BI)V

    return-void
.end method

.method setValueBytes([B)V
    .locals 1

    .line 90
    array-length v0, p1

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigBase;->setConfigSize(I)V

    .line 91
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->putByteArray(I[B)V

    return-void
.end method

.method public trimToMinimumSize()V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/item/ByteArray;->trimTrailZeros([B)[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x4

    .line 71
    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfigBase;->nearestSize(I)I

    move-result v0

    .line 72
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfigBase;->trimToSize(I)Z

    return-void
.end method

.method public trimToSize(I)Z
    .locals 5

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getConfigSize()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p1, :cond_0

    return v1

    .line 53
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfigBase;->isValidSize(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    return v3

    :cond_1
    if-ge v0, p1, :cond_2

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setConfigSize(I)V

    return v1

    :cond_2
    add-int/lit8 v2, p1, -0x4

    add-int/lit8 v0, v0, -0x4

    sub-int/2addr v0, v2

    .line 62
    iget-object v4, p0, Lcom/reandroid/arsc/value/ResConfigBase;->mValuesContainer:Lcom/reandroid/arsc/value/ResConfigValueContainer;

    invoke-virtual {v4, v2, v0}, Lcom/reandroid/arsc/value/ResConfigValueContainer;->getByteArray(II)[B

    move-result-object v0

    .line 63
    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfigBase;->isNullBytes([B)Z

    move-result v0

    if-nez v0, :cond_3

    return v3

    .line 66
    :cond_3
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setConfigSize(I)V

    return v1
.end method
