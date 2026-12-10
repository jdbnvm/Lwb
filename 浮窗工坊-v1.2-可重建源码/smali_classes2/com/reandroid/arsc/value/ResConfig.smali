.class public Lcom/reandroid/arsc/value/ResConfig;
.super Lcom/reandroid/arsc/value/ResConfigBase;
.source "ResConfig.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/value/ResConfig$QualifierParser;,
        Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;,
        Lcom/reandroid/arsc/value/ResConfig$Flag;,
        Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;,
        Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;,
        Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;,
        Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;,
        Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;,
        Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;,
        Lcom/reandroid/arsc/value/ResConfig$UiModeNight;,
        Lcom/reandroid/arsc/value/ResConfig$UiModeType;,
        Lcom/reandroid/arsc/value/ResConfig$Gender;,
        Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;,
        Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;,
        Lcom/reandroid/arsc/value/ResConfig$Navigation;,
        Lcom/reandroid/arsc/value/ResConfig$Keyboard;,
        Lcom/reandroid/arsc/value/ResConfig$Density;,
        Lcom/reandroid/arsc/value/ResConfig$Touchscreen;,
        Lcom/reandroid/arsc/value/ResConfig$Orientation;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/value/ResConfigBase;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/value/ResConfig;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/reandroid/arsc/value/ResConfig;

.field private static final POSTFIX_locale:C = '#'


# instance fields
.field private mQualifiers:Ljava/lang/String;

.field private mQualifiersStamp:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1942
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/value/ResConfig;-><init>(I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig;->DEFAULT_INSTANCE:Lcom/reandroid/arsc/value/ResConfig;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x40

    .line 34
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;-><init>(I)V

    return-void
.end method

.method private constructor <init>(I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;-><init>(I)V

    const/4 p1, 0x0

    .line 38
    iput p1, p0, Lcom/reandroid/arsc/value/ResConfig;->mQualifiersStamp:I

    return-void
.end method

.method public static getDefault()Lcom/reandroid/arsc/value/ResConfig;
    .locals 2

    .line 619
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig;->DEFAULT_INSTANCE:Lcom/reandroid/arsc/value/ResConfig;

    .line 620
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 623
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->resetValueBytes()V

    const/16 v1, 0x10

    .line 624
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->setConfigSize(I)V

    return-object v0
.end method

.method private getLocaleScriptInternal()Ljava/lang/String;
    .locals 1

    .line 250
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleScriptChars()[C

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 254
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method private getLocaleVariantInternal()Ljava/lang/String;
    .locals 1

    .line 286
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleVariantChars()[C

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 290
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method private static packLanguage([C)[B
    .locals 1

    const/16 v0, 0x61

    .line 656
    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->packLanguageOrRegion([CC)[B

    move-result-object p0

    return-object p0
.end method

.method private static packLanguageOrRegion([CC)[B
    .locals 6

    const/4 v0, 0x2

    .line 662
    new-array v1, v0, [B

    if-eqz p0, :cond_1

    .line 663
    array-length v2, p0

    if-lt v2, v0, :cond_1

    .line 666
    array-length v2, p0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v2, v0, :cond_0

    aget-char v2, p0, v0

    if-eqz v2, :cond_0

    const/16 v5, 0x2d

    if-eq v2, v5, :cond_0

    .line 670
    aget-char v5, p0, v4

    sub-int/2addr v5, p1

    and-int/lit8 v5, v5, 0x7f

    int-to-byte v5, v5

    .line 671
    aget-char p0, p0, v3

    sub-int/2addr p0, p1

    and-int/lit8 p0, p0, 0x7f

    int-to-byte p0, p0

    sub-int/2addr v2, p1

    and-int/lit8 v2, v2, 0x7f

    int-to-byte p1, v2

    shl-int/2addr p1, v0

    or-int/lit16 p1, p1, 0x80

    shr-int/lit8 v0, p0, 0x3

    or-int/2addr p1, v0

    int-to-byte p1, p1

    .line 674
    aput-byte p1, v1, v4

    shl-int/lit8 p0, p0, 0x5

    or-int/2addr p0, v5

    int-to-byte p0, p0

    .line 675
    aput-byte p0, v1, v3

    return-object v1

    .line 667
    :cond_0
    aget-char p1, p0, v4

    int-to-byte p1, p1

    aput-byte p1, v1, v4

    .line 668
    aget-char p0, p0, v3

    int-to-byte p0, p0

    aput-byte p0, v1, v3

    :cond_1
    return-object v1
.end method

.method private static packRegion([C)[B
    .locals 1

    const/16 v0, 0x30

    .line 659
    invoke-static {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->packLanguageOrRegion([CC)[B

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig;
    .locals 1

    .line 614
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig;

    invoke-direct {v0}, Lcom/reandroid/arsc/value/ResConfig;-><init>()V

    .line 615
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/value/ResConfig;->parseQualifiers(Ljava/lang/String;)[Ljava/lang/String;

    return-object v0
.end method

.method private setLocaleVariantInternal(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x23

    .line 276
    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig;->trimPostfix(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 278
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 280
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleVariant([C)V

    return-void
.end method

.method private static unPackLanguage(BB)[C
    .locals 1

    const/16 v0, 0x61

    .line 630
    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/value/ResConfig;->unpackLanguageOrRegion(BBC)[C

    move-result-object p0

    return-object p0
.end method

.method private static unPackRegion(BB)[C
    .locals 1

    const/16 v0, 0x30

    .line 633
    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/value/ResConfig;->unpackLanguageOrRegion(BBC)[C

    move-result-object p0

    return-object p0
.end method

.method private static unpackLanguageOrRegion(BBC)[C
    .locals 7

    and-int/lit16 v0, p0, 0x80

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    .line 638
    new-array v4, v0, [C

    and-int/lit8 v5, p1, 0x1f

    int-to-byte v5, v5

    and-int/lit16 p1, p1, 0xe0

    shr-int/lit8 p1, p1, 0x5

    and-int/lit8 v6, p0, 0x3

    shl-int/2addr v6, v0

    add-int/2addr p1, v6

    int-to-byte p1, p1

    and-int/lit8 p0, p0, 0x7c

    shr-int/2addr p0, v3

    int-to-byte p0, p0

    add-int/2addr v5, p2

    int-to-char v0, v5

    .line 643
    aput-char v0, v4, v2

    add-int/2addr p1, p2

    int-to-char p1, p1

    .line 644
    aput-char p1, v4, v1

    add-int/2addr p0, p2

    int-to-char p0, p0

    .line 645
    aput-char p0, v4, v3

    return-object v4

    :cond_0
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 647
    new-array p2, v3, [C

    int-to-char p0, p0

    .line 648
    aput-char p0, p2, v2

    int-to-char p0, p1

    .line 649
    aput-char p0, p2, v1

    return-object p2

    .line 651
    :cond_1
    new-array p0, v3, [C

    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/value/ResConfig;)I
    .locals 2

    .line 530
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getMnc()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getMnc()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 534
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getMcc()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getMcc()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 538
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->compareLocale(Lcom/reandroid/arsc/value/ResConfigBase;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 542
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getGenderValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getGenderValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_3

    return v0

    .line 546
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getDensityValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getDensityValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_4

    return v0

    .line 550
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getTouchscreenValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getTouchscreenValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_5

    return v0

    .line 554
    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getOrientationValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getOrientationValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_6

    return v0

    .line 558
    :cond_6
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getNavigationValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getNavigationValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_7

    return v0

    .line 562
    :cond_7
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getKeyboardValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getKeyboardValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_8

    return v0

    .line 566
    :cond_8
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_9

    return v0

    .line 570
    :cond_9
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidth()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_a

    return v0

    .line 574
    :cond_a
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeight()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_b

    return v0

    .line 578
    :cond_b
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getSdkVersion()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getSdkVersion()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_c

    return v0

    .line 582
    :cond_c
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_d

    return v0

    .line 586
    :cond_d
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout2()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout2()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_e

    return v0

    .line 590
    :cond_e
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getColorMode()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getColorMode()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 594
    :cond_f
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUiMode()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getUiMode()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_10

    return v0

    .line 598
    :cond_10
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getSmallestScreenWidthDp()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getSmallestScreenWidthDp()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_11

    return v0

    .line 602
    :cond_11
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeightDp()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeightDp()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v0

    if-eqz v0, :cond_12

    return v0

    .line 606
    :cond_12
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidthDp()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidthDp()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    if-eqz p0, :cond_13

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->compareTo(Lcom/reandroid/arsc/value/ResConfig;)I

    move-result p0

    return p0
.end method

.method public copyFrom(Lcom/reandroid/arsc/value/ResConfig;)V
    .locals 0

    if-eq p1, p0, :cond_0

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getValueBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setValueBytes([B)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 512
    :cond_1
    instance-of v1, p1, Lcom/reandroid/arsc/value/ResConfig;

    if-eqz v1, :cond_2

    .line 513
    check-cast p1, Lcom/reandroid/arsc/value/ResConfig;

    .line 514
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getValueBytes()[B

    move-result-object p0

    .line 515
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getValueBytes()[B

    move-result-object p1

    .line 516
    invoke-static {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->equalsIgnoreTrailZero([B[B)Z

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 28
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 458
    invoke-virtual {p1}, Lcom/reandroid/json/JSONObject;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 459
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->resetValueBytes()V

    return-void

    .line 462
    :cond_0
    const-string v0, "config_size"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x40

    .line 466
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->trimToSize(I)Z

    .line 468
    const-string v0, "mcc"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setMcc(I)V

    .line 469
    const-string v0, "mnc"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setMnc(I)V

    .line 470
    const-string v0, "language"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setLanguage(Ljava/lang/String;)V

    .line 471
    const-string v0, "region"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    .line 472
    const-string v0, "orientation"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$Orientation;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Orientation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setOrientation(Lcom/reandroid/arsc/value/ResConfig$Orientation;)V

    .line 473
    const-string v0, "touchscreen"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setTouchscreen(Lcom/reandroid/arsc/value/ResConfig$Touchscreen;)V

    .line 474
    const-string v0, "density"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$Density;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setDensity(Lcom/reandroid/arsc/value/ResConfig$Density;)V

    .line 475
    const-string v0, "keyboard"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setKeyboard(Lcom/reandroid/arsc/value/ResConfig$Keyboard;)V

    .line 476
    const-string v0, "navigation"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$Navigation;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Navigation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setNavigation(Lcom/reandroid/arsc/value/ResConfig$Navigation;)V

    .line 477
    const-string v0, "input_flags_keys_hidden"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setInputFlagsKeysHidden(Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;)V

    .line 478
    const-string v0, "input_flags_nav_hidden"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setInputFlagsNavHidden(Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;)V

    .line 479
    const-string v0, "gender"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$Gender;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Gender;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setGender(Lcom/reandroid/arsc/value/ResConfig$Gender;)V

    .line 480
    const-string v0, "screenWidth"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenWidth(I)V

    .line 481
    const-string v0, "screenHeight"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenHeight(I)V

    .line 482
    const-string v0, "sdkVersion"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setSdkVersion(I)V

    .line 483
    const-string v0, "minorVersion"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setMinorVersion(I)V

    .line 484
    const-string v0, "screen_layout_size"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutSize(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;)V

    .line 485
    const-string v0, "screen_layout_long"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutLong(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;)V

    .line 486
    const-string v0, "screen_layout_dir"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutDir(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;)V

    .line 487
    const-string v0, "ui_mode_type"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setUiModeType(Lcom/reandroid/arsc/value/ResConfig$UiModeType;)V

    .line 488
    const-string v0, "ui_mode_night"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setUiModeNight(Lcom/reandroid/arsc/value/ResConfig$UiModeNight;)V

    .line 489
    const-string v0, "smallestScreenWidthDp"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setSmallestScreenWidthDp(I)V

    .line 490
    const-string v0, "screenWidthDp"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenWidthDp(I)V

    .line 491
    const-string v0, "screenHeightDp"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenHeightDp(I)V

    .line 492
    const-string v0, "localeScript"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleScript(Ljava/lang/String;)V

    .line 493
    const-string v0, "localeVariant"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleVariantInternal(Ljava/lang/String;)V

    .line 494
    const-string v0, "screen_layout_round"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutRound(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;)V

    .line 495
    const-string v0, "color_mode_wide"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setColorModeWide(Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;)V

    .line 496
    const-string v0, "color_mode_hdr"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setColorModeHdr(Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;)V

    .line 497
    const-string v0, "unknown_bytes"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setUnknownBytes(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic getColorMode()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getColorMode()I

    move-result p0

    return p0
.end method

.method public getColorModeHdr()Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;
    .locals 0

    .line 313
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getColorMode()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;

    move-result-object p0

    return-object p0
.end method

.method public getColorModeWide()Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;
    .locals 0

    .line 307
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getColorMode()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigSize()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getConfigSize()I

    move-result p0

    return p0
.end method

.method public getDensity()Lcom/reandroid/arsc/value/ResConfig$Density;
    .locals 0

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getDensityValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$Density;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDensityValue()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getDensityValue()I

    move-result p0

    return p0
.end method

.method public getGender()Lcom/reandroid/arsc/value/ResConfig$Gender;
    .locals 0

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getGenderValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$Gender;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Gender;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getGenderValue()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getGenderValue()I

    move-result p0

    return p0
.end method

.method public getInputFlagsKeysHidden()Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;
    .locals 0

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    move-result-object p0

    return-object p0
.end method

.method public getInputFlagsNavHidden()Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;
    .locals 0

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getInputFlagsValue()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getInputFlagsValue()I

    move-result p0

    return p0
.end method

.method public getKeyboard()Lcom/reandroid/arsc/value/ResConfig$Keyboard;
    .locals 0

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getKeyboardValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKeyboardValue()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getKeyboardValue()I

    move-result p0

    return p0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLanguageChars()[C

    move-result-object p0

    .line 122
    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->isNullChars([C)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 125
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public bridge synthetic getLanguageBytes()[B
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getLanguageBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getLanguageChars()[C
    .locals 2

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLanguageBytes()[B

    move-result-object p0

    const/4 v0, 0x0

    .line 108
    aget-byte v0, p0, v0

    const/4 v1, 0x1

    aget-byte p0, p0, v1

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig;->unPackLanguage(BB)[C

    move-result-object p0

    return-object p0
.end method

.method public getLocale()Ljava/lang/String;
    .locals 4

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLanguage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 82
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getRegion()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2d

    if-eqz v1, :cond_2

    .line 86
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-eqz v3, :cond_1

    .line 87
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 89
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    :cond_2
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleScriptInternal()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 93
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_3

    .line 94
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 96
    :cond_3
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLocaleScript()Ljava/lang/String;
    .locals 2

    .line 257
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleScriptInternal()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x3

    const/16 v1, 0x23

    .line 261
    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->ensureLength(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getLocaleScriptBytes()[B
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getLocaleScriptBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getLocaleScriptChars()[C
    .locals 0

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleScriptBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->toCharArray([B)[C

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->trimEndingZero([C)[C

    move-result-object p0

    return-object p0
.end method

.method public getLocaleVariant()Ljava/lang/String;
    .locals 2

    .line 293
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleVariantInternal()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x5

    const/16 v1, 0x23

    .line 297
    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->ensureLength(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object p0

    .line 298
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getLocaleVariantBytes()[B
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getLocaleVariantBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getLocaleVariantChars()[C
    .locals 0

    .line 283
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleVariantBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->toCharArray([B)[C

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->trimEndingZero([C)[C

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getMcc()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getMcc()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getMinorVersion()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getMinorVersion()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getMnc()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getMnc()I

    move-result p0

    return p0
.end method

.method public getNavigation()Lcom/reandroid/arsc/value/ResConfig$Navigation;
    .locals 0

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getNavigationValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$Navigation;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Navigation;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getNavigationValue()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getNavigationValue()I

    move-result p0

    return p0
.end method

.method public getOrientation()Lcom/reandroid/arsc/value/ResConfig$Orientation;
    .locals 0

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getOrientationValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$Orientation;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Orientation;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOrientationValue()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getOrientationValue()I

    move-result p0

    return p0
.end method

.method public getQualifiers()Ljava/lang/String;
    .locals 3

    .line 361
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->hashCode()I

    move-result v0

    .line 362
    iget-object v1, p0, Lcom/reandroid/arsc/value/ResConfig;->mQualifiers:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget v2, p0, Lcom/reandroid/arsc/value/ResConfig;->mQualifiersStamp:I

    if-ne v2, v0, :cond_0

    return-object v1

    .line 363
    :cond_0
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;-><init>(Lcom/reandroid/arsc/value/ResConfig;)V

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResConfig$QualifierBuilder;->build()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/reandroid/arsc/value/ResConfig;->mQualifiers:Ljava/lang/String;

    .line 364
    iput v0, p0, Lcom/reandroid/arsc/value/ResConfig;->mQualifiersStamp:I

    return-object v1
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getRegionChars()[C

    move-result-object p0

    .line 146
    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->isNullChars([C)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 149
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public bridge synthetic getRegionBytes()[B
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getRegionBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getRegionChars()[C
    .locals 2

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getRegionBytes()[B

    move-result-object p0

    const/4 v0, 0x0

    .line 129
    aget-byte v0, p0, v0

    const/4 v1, 0x1

    aget-byte p0, p0, v1

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/ResConfig;->unPackRegion(BB)[C

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getReservedColorModePadding()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getReservedColorModePadding()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getScreenHeight()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getScreenHeight()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getScreenHeightDp()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getScreenHeightDp()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getScreenLayout()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getScreenLayout()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getScreenLayout2()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getScreenLayout2()I

    move-result p0

    return p0
.end method

.method public getScreenLayoutDir()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;
    .locals 0

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    move-result-object p0

    return-object p0
.end method

.method public getScreenLayoutLong()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;
    .locals 0

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    move-result-object p0

    return-object p0
.end method

.method public getScreenLayoutRound()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;
    .locals 0

    .line 301
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout2()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    move-result-object p0

    return-object p0
.end method

.method public getScreenLayoutSize()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;
    .locals 0

    .line 204
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getScreenWidth()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getScreenWidth()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getScreenWidthDp()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getScreenWidthDp()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getSdkVersion()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getSdkVersion()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getSmallestScreenWidthDp()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getSmallestScreenWidthDp()I

    move-result p0

    return p0
.end method

.method public getTouchscreen()Lcom/reandroid/arsc/value/ResConfig$Touchscreen;
    .locals 0

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getTouchscreenValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getTouchscreenValue()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getTouchscreenValue()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getUiMode()I
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getUiMode()I

    move-result p0

    return p0
.end method

.method public getUiModeNight()Lcom/reandroid/arsc/value/ResConfig$UiModeNight;
    .locals 0

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUiMode()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    move-result-object p0

    return-object p0
.end method

.method public getUiModeType()Lcom/reandroid/arsc/value/ResConfig$UiModeType;
    .locals 0

    .line 222
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUiMode()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->valueOf(I)Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getUnknownBytes()[B
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->getUnknownBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getUnknownHexBytes()Ljava/lang/String;
    .locals 1

    const/16 v0, 0x8

    .line 319
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->getUnknownHexBytes(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getUnknownHexBytes(I)Ljava/lang/String;
    .locals 3

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUnknownBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->trimEndingZero([B)[B

    move-result-object p0

    .line 323
    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->isNullBytes([B)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    if-gez p1, :cond_1

    .line 328
    array-length p1, p0

    .line 330
    :cond_1
    array-length v0, p0

    if-ge v0, p1, :cond_2

    .line 331
    array-length p1, p0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_3

    .line 334
    aget-byte v2, p0, v0

    invoke-static {v1, v2}, Lcom/reandroid/utils/HexUtil;->toHex2(Ljava/lang/String;B)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public hashCode()I
    .locals 0

    .line 501
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getValueBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/ByteArray;->trimTrailZeros([B)[B

    move-result-object p0

    .line 502
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public isDefault()Z
    .locals 0

    .line 373
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getValueBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->isNullBytes([B)Z

    move-result p0

    return p0
.end method

.method public isEqualOrMoreSpecificThan(Lcom/reandroid/arsc/value/ResConfig;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-eq p1, p0, :cond_3

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v2

    if-nez v2, :cond_3

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getValueBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/item/ByteArray;->trimTrailZeros([B)[B

    move-result-object p0

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getValueBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/item/ByteArray;->trimTrailZeros([B)[B

    move-result-object p1

    .line 49
    array-length v2, p1

    .line 50
    array-length v3, p0

    if-le v2, v3, :cond_1

    return v0

    :cond_1
    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    .line 54
    aget-byte v4, p1, v3

    if-eqz v4, :cond_2

    .line 58
    aget-byte v5, p0, v3

    if-eq v5, v4, :cond_2

    return v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public isEqualQualifiers(Ljava/lang/String;)Z
    .locals 0

    .line 370
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig;->parse(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfigBase;->onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public parseLocale(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 101
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;-><init>(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)V

    .line 102
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLocale()V

    .line 103
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->getErrors()[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public parseQualifiers(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 74
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;-><init>(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parse()V

    .line 76
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->getErrors()[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setColorMode(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setColorMode(I)V

    return-void
.end method

.method public setColorModeHdr(Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;)V
    .locals 1

    .line 316
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getColorMode()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;->update(Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setColorMode(I)V

    return-void
.end method

.method public setColorModeWide(Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;)V
    .locals 1

    .line 310
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getColorMode()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->update(Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setColorMode(I)V

    return-void
.end method

.method public bridge synthetic setConfigSize(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setConfigSize(I)V

    return-void
.end method

.method public bridge synthetic setDensity(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setDensity(I)V

    return-void
.end method

.method public setDensity(Lcom/reandroid/arsc/value/ResConfig$Density;)V
    .locals 1

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getDensityValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$Density;->update(Lcom/reandroid/arsc/value/ResConfig$Density;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setDensity(I)V

    return-void
.end method

.method public setGender(Lcom/reandroid/arsc/value/ResConfig$Gender;)V
    .locals 1

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getGenderValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$Gender;->update(Lcom/reandroid/arsc/value/ResConfig$Gender;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setGenderValue(I)V

    return-void
.end method

.method public bridge synthetic setGenderValue(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setGenderValue(I)V

    return-void
.end method

.method public bridge synthetic setInputFlags(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setInputFlags(I)V

    return-void
.end method

.method public setInputFlagsKeysHidden(Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;)V
    .locals 1

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->update(Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setInputFlags(I)V

    return-void
.end method

.method public setInputFlagsNavHidden(Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;)V
    .locals 1

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->update(Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setInputFlags(I)V

    return-void
.end method

.method public bridge synthetic setKeyboard(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setKeyboard(I)V

    return-void
.end method

.method public setKeyboard(Lcom/reandroid/arsc/value/ResConfig$Keyboard;)V
    .locals 1

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getKeyboardValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->update(Lcom/reandroid/arsc/value/ResConfig$Keyboard;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setKeyboard(I)V

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 116
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 118
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLanguage([C)V

    return-void
.end method

.method public setLanguage([C)V
    .locals 0

    .line 111
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig;->packLanguage([C)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLanguageBytes([B)V

    return-void
.end method

.method public bridge synthetic setLanguageBytes([B)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setLanguageBytes([B)V

    return-void
.end method

.method public setLocaleScript(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x23

    .line 240
    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig;->trimPostfix(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 242
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 244
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleScript([C)V

    return-void
.end method

.method public bridge synthetic setLocaleScript([B)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setLocaleScript([B)V

    return-void
.end method

.method public setLocaleScript([C)V
    .locals 1

    const/4 v0, 0x4

    .line 235
    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig;->toByteArray([CI)[B

    move-result-object p1

    .line 236
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleScript([B)V

    return-void
.end method

.method public setLocaleVariant(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 270
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 272
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleVariantInternal(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setLocaleVariant([B)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setLocaleVariant([B)V

    return-void
.end method

.method public setLocaleVariant([C)V
    .locals 1

    const/16 v0, 0x8

    .line 265
    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig;->toByteArray([CI)[B

    move-result-object p1

    .line 266
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleVariant([B)V

    return-void
.end method

.method public bridge synthetic setMcc(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setMcc(I)V

    return-void
.end method

.method public bridge synthetic setMinorVersion(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setMinorVersion(I)V

    return-void
.end method

.method public bridge synthetic setMnc(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setMnc(I)V

    return-void
.end method

.method public bridge synthetic setNavigation(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setNavigation(I)V

    return-void
.end method

.method public setNavigation(Lcom/reandroid/arsc/value/ResConfig$Navigation;)V
    .locals 1

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getNavigationValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$Navigation;->update(Lcom/reandroid/arsc/value/ResConfig$Navigation;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setNavigation(I)V

    return-void
.end method

.method public bridge synthetic setOrientation(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setOrientation(I)V

    return-void
.end method

.method public setOrientation(Lcom/reandroid/arsc/value/ResConfig$Orientation;)V
    .locals 1

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getOrientationValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$Orientation;->update(Lcom/reandroid/arsc/value/ResConfig$Orientation;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setOrientation(I)V

    return-void
.end method

.method public setRegion(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 137
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x72

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 138
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 140
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 142
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setRegion([C)V

    return-void
.end method

.method public setRegion([C)V
    .locals 0

    .line 132
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig;->packRegion([C)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setRegionBytes([B)V

    return-void
.end method

.method public bridge synthetic setRegionBytes([B)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setRegionBytes([B)V

    return-void
.end method

.method public bridge synthetic setReservedColorModePadding(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setReservedColorModePadding(I)V

    return-void
.end method

.method public bridge synthetic setScreenHeight(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setScreenHeight(I)V

    return-void
.end method

.method public bridge synthetic setScreenHeightDp(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setScreenHeightDp(I)V

    return-void
.end method

.method public bridge synthetic setScreenLayout(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setScreenLayout(I)V

    return-void
.end method

.method public bridge synthetic setScreenLayout2(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setScreenLayout2(I)V

    return-void
.end method

.method public setScreenLayoutDir(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;)V
    .locals 1

    .line 219
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayout(I)V

    return-void
.end method

.method public setScreenLayoutLong(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;)V
    .locals 1

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayout(I)V

    return-void
.end method

.method public setScreenLayoutRound(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;)V
    .locals 1

    .line 304
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout2()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayout2(I)V

    return-void
.end method

.method public setScreenLayoutSize(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;)V
    .locals 1

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayout()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->update(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayout(I)V

    return-void
.end method

.method public setScreenSize(II)V
    .locals 0

    .line 200
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenWidth(I)V

    .line 201
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/ResConfig;->setScreenHeight(I)V

    return-void
.end method

.method public bridge synthetic setScreenWidth(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setScreenWidth(I)V

    return-void
.end method

.method public bridge synthetic setScreenWidthDp(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setScreenWidthDp(I)V

    return-void
.end method

.method public bridge synthetic setSdkVersion(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setSdkVersion(I)V

    return-void
.end method

.method public bridge synthetic setSmallestScreenWidthDp(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setSmallestScreenWidthDp(I)V

    return-void
.end method

.method public bridge synthetic setTouchscreen(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setTouchscreen(I)V

    return-void
.end method

.method public setTouchscreen(Lcom/reandroid/arsc/value/ResConfig$Touchscreen;)V
    .locals 1

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getTouchscreenValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->update(Lcom/reandroid/arsc/value/ResConfig$Touchscreen;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setTouchscreen(I)V

    return-void
.end method

.method public bridge synthetic setUiMode(I)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setUiMode(I)V

    return-void
.end method

.method public setUiModeNight(Lcom/reandroid/arsc/value/ResConfig$UiModeNight;)V
    .locals 1

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUiMode()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->update(Lcom/reandroid/arsc/value/ResConfig$UiModeNight;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setUiMode(I)V

    return-void
.end method

.method public setUiModeType(Lcom/reandroid/arsc/value/ResConfig$UiModeType;)V
    .locals 1

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUiMode()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->update(Lcom/reandroid/arsc/value/ResConfig$UiModeType;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setUiMode(I)V

    return-void
.end method

.method public setUnknownBytes(Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_1

    .line 339
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    .line 342
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    .line 343
    rem-int/2addr v0, v1

    if-nez v0, :cond_1

    .line 346
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    .line 347
    array-length v0, p1

    .line 348
    div-int/lit8 v2, v0, 0x2

    new-array v2, v2, [B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 351
    :try_start_0
    div-int/lit8 v4, v3, 0x2

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, p1, v3, v1}, Ljava/lang/String;-><init>([CII)V

    invoke-static {v5}, Lcom/reandroid/utils/HexUtil;->parseHex(Ljava/lang/String;)I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v2, v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    .line 356
    :cond_0
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setUnknownBytes([B)V

    :catch_0
    :cond_1
    return-void
.end method

.method public bridge synthetic setUnknownBytes([B)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->setUnknownBytes([B)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 377
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 378
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v1

    if-nez v1, :cond_d

    .line 381
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getMcc()I

    move-result v1

    if-eqz v1, :cond_0

    .line 383
    const-string v2, "mcc"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 385
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getMnc()I

    move-result v1

    if-eqz v1, :cond_1

    .line 387
    const-string v2, "mnc"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 389
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLanguage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 391
    const-string v2, "language"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 393
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getRegion()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 395
    const-string v2, "region"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 397
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getOrientation()Lcom/reandroid/arsc/value/ResConfig$Orientation;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "orientation"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 398
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getTouchscreen()Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "touchscreen"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 399
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getDensity()Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "density"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 400
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getKeyboard()Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "keyboard"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 401
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getNavigation()Lcom/reandroid/arsc/value/ResConfig$Navigation;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "navigation"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 402
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsKeysHidden()Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "input_flags_keys_hidden"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 403
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getInputFlagsNavHidden()Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "input_flags_nav_hidden"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 404
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getGender()Lcom/reandroid/arsc/value/ResConfig$Gender;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "gender"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 405
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidth()I

    move-result v1

    if-eqz v1, :cond_4

    .line 407
    const-string v2, "screenWidth"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 409
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeight()I

    move-result v1

    if-eqz v1, :cond_5

    .line 411
    const-string v2, "screenHeight"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 413
    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getSdkVersion()I

    move-result v1

    if-eqz v1, :cond_6

    .line 415
    const-string v2, "sdkVersion"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 417
    :cond_6
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getMinorVersion()I

    move-result v1

    if-eqz v1, :cond_7

    .line 419
    const-string v2, "minorVersion"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 421
    :cond_7
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutSize()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screen_layout_size"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 422
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutLong()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screen_layout_long"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 423
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutDir()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screen_layout_dir"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 424
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUiModeType()Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ui_mode_type"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 425
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getUiModeNight()Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ui_mode_night"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 426
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getSmallestScreenWidthDp()I

    move-result v1

    if-eqz v1, :cond_8

    .line 428
    const-string v2, "smallestScreenWidthDp"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 430
    :cond_8
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenWidthDp()I

    move-result v1

    if-eqz v1, :cond_9

    .line 432
    const-string v2, "screenWidthDp"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 434
    :cond_9
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenHeightDp()I

    move-result v1

    if-eqz v1, :cond_a

    .line 436
    const-string v2, "screenHeightDp"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 438
    :cond_a
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleScriptInternal()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 440
    const-string v2, "localeScript"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 442
    :cond_b
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig;->getLocaleVariantInternal()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 444
    const-string v2, "localeVariant"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 446
    :cond_c
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getScreenLayoutRound()Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screen_layout_round"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 447
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getColorModeWide()Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "color_mode_wide"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 448
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getColorModeHdr()Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "color_mode_hdr"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    const/4 v1, -0x1

    .line 449
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/value/ResConfig;->getUnknownHexBytes(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 451
    const-string v2, "unknown_bytes"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 452
    const-string v1, "config_size"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getConfigSize()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    :cond_d
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 522
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p0

    .line 523
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 524
    const-string p0, "[DEFAULT]"

    return-object p0

    .line 526
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic trimToMinimumSize()V
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/reandroid/arsc/value/ResConfigBase;->trimToMinimumSize()V

    return-void
.end method

.method public bridge synthetic trimToSize(I)Z
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ResConfigBase;->trimToSize(I)Z

    move-result p0

    return p0
.end method
