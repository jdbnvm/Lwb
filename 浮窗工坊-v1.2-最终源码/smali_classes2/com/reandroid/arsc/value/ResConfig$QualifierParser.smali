.class Lcom/reandroid/arsc/value/ResConfig$QualifierParser;
.super Ljava/lang/Object;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "QualifierParser"
.end annotation


# static fields
.field private static final PATTERN_DP:Ljava/util/regex/Pattern;

.field private static final PATTERN_LOCALE_NUMBERING_SYSTEM:Ljava/util/regex/Pattern;

.field private static final PATTERN_LOCALE_SCRIPT_VARIANT:Ljava/util/regex/Pattern;

.field private static final PATTERN_PREFIX_NUMBER:Ljava/util/regex/Pattern;

.field private static final PATTERN_WIDTH_HEIGHT:Ljava/util/regex/Pattern;


# instance fields
.field private final mConfig:Lcom/reandroid/arsc/value/ResConfig;

.field private mEmpty:Z

.field private mLanguageRegionParsed:Z

.field private mParseComplete:Z

.field private final mPreferredSize:I

.field private final mQualifiers:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1935
    const-string v0, "^([mcnv]+)([0-9]+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_PREFIX_NUMBER:Ljava/util/regex/Pattern;

    .line 1936
    const-string v0, "^([swh]+)([0-9]+)dp$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_DP:Ljava/util/regex/Pattern;

    .line 1937
    const-string v0, "^([0-9]+)[xX]([0-9]+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_WIDTH_HEIGHT:Ljava/util/regex/Pattern;

    .line 1938
    const-string v0, "^u\\+nu\\+(.{1,8})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_LOCALE_NUMBERING_SYSTEM:Ljava/util/regex/Pattern;

    .line 1939
    const-string v0, "^b(\\+[a-z]{2})?(\\+r?[A-Z0-9]{2,3})?(\\+[A-Z][a-z]{3})?(\\+[A-Z]{2,8})?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_LOCALE_SCRIPT_VARIANT:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/value/ResConfig;Ljava/lang/String;)V
    .locals 0

    .line 1465
    invoke-static {p2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->splitQualifiers(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;-><init>(Lcom/reandroid/arsc/value/ResConfig;[Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/value/ResConfig;[Ljava/lang/String;)V
    .locals 0

    .line 1459
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1460
    iput-object p1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1461
    iput-object p2, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    .line 1462
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getConfigSize()I

    move-result p1

    iput p1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mPreferredSize:I

    return-void
.end method

.method private static isAtoZLower(C)Z
    .locals 1

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_0

    const/16 v0, 0x61

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isAtoZUpper(C)Z
    .locals 1

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isDigit(C)Z
    .locals 1

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isEmpty()Z
    .locals 1

    .line 1819
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mEmpty:Z

    if-nez v0, :cond_0

    .line 1820
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty([Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mEmpty:Z

    :cond_0
    return v0
.end method

.method private static isEmpty([Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 1829
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 1830
    aget-object v3, p0, v2

    if-eqz v3, :cond_1

    .line 1834
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    const/4 v3, 0x0

    .line 1835
    aput-object v3, p0, v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    return v0
.end method

.method private static isLanguage(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1855
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 1856
    array-length v1, p0

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    return v0

    :cond_1
    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 1861
    aget-char v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isAtoZLower(C)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method private static isLocaleRegion(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1871
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1

    return v0

    .line 1875
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v3, 0x1

    if-ne v1, v2, :cond_4

    .line 1877
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-char v4, p0, v2

    .line 1878
    invoke-static {v4}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isAtoZUpper(C)Z

    move-result v4

    if-nez v4, :cond_2

    return v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v3

    .line 1884
    :cond_4
    array-length v1, p0

    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_6

    aget-char v4, p0, v2

    .line 1885
    invoke-static {v4}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_5

    return v0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    return v3
.end method

.method private static isRegion(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 1892
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_4

    .line 1895
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    move v1, v0

    move v2, v1

    .line 1897
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_3

    .line 1898
    aget-char v3, p0, v1

    if-nez v1, :cond_0

    const/16 v4, 0x72

    if-eq v3, v4, :cond_2

    .line 1903
    invoke-static {v3}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isDigit(C)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_0
    if-eqz v2, :cond_1

    .line 1910
    invoke-static {v3}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isDigit(C)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    .line 1913
    :cond_1
    invoke-static {v3}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isAtoZUpper(C)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    return v0
.end method

.method private onParseComplete()V
    .locals 2

    .line 1583
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    iget v1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mPreferredSize:I

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->trimToSize(I)Z

    const/4 v0, 0x1

    .line 1584
    iput-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mParseComplete:Z

    return-void
.end method

.method private parseDp()V
    .locals 3

    .line 1621
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1624
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1625
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1626
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseDp(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 1627
    aput-object v2, v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseDp(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1635
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_DP:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1636
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x1

    .line 1639
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    .line 1640
    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1641
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1642
    const-string v3, "sw"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1643
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setSmallestScreenWidthDp(I)V

    goto :goto_0

    .line 1644
    :cond_2
    const-string v3, "w"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1645
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenWidthDp(I)V

    goto :goto_0

    .line 1646
    :cond_3
    const-string v3, "h"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1647
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenHeightDp(I)V

    :goto_0
    return v1

    :cond_4
    return v0
.end method

.method private parseLanguage()V
    .locals 3

    .line 1749
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mLanguageRegionParsed:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1752
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1753
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1754
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLanguage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    .line 1755
    aput-object p0, v0, v1

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseLanguage(Ljava/lang/String;)Z
    .locals 1

    .line 1761
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isLanguage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1764
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLanguage(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private parseLocaleNumberingSystem()V
    .locals 3

    .line 1681
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1684
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1685
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1686
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLocaleNumberingSystem(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    .line 1687
    aput-object p0, v0, v1

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseLocaleNumberingSystem(Ljava/lang/String;)Z
    .locals 1

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 1708
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_LOCALE_NUMBERING_SYSTEM:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1709
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-nez p1, :cond_1

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private parseLocaleRegion()V
    .locals 3

    .line 1768
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mLanguageRegionParsed:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1771
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1772
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1773
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLocaleRegion(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    .line 1774
    aput-object p0, v0, v1

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseLocaleRegion(Ljava/lang/String;)Z
    .locals 1

    .line 1792
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isLocaleRegion(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1795
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private parseLocaleScriptVariant()V
    .locals 3

    .line 1716
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mLanguageRegionParsed:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1719
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1720
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1721
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLocaleScriptVariant(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 1722
    aput-object v2, v0, v1

    const/4 v0, 0x1

    .line 1723
    iput-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mLanguageRegionParsed:Z

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseLocaleScriptVariant(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1729
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 1732
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 1733
    aget-char v3, v1, v0

    const/16 v4, 0x62

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    aget-char v1, v1, v3

    const/16 v4, 0x2b

    if-ne v1, v4, :cond_0

    .line 1736
    sget-object v1, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_LOCALE_SCRIPT_VARIANT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1737
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1738
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1739
    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->trimPlus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setLanguage(Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 1740
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->trimPlus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 1741
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->trimPlus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleScript(Ljava/lang/String;)V

    .line 1742
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->trimPlus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleVariant(Ljava/lang/String;)V

    return v3

    :cond_0
    return v0
.end method

.method private parsePrefixedNumber()V
    .locals 3

    .line 1588
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1591
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1592
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1593
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parsePrefixedNumber(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 1594
    aput-object v2, v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parsePrefixedNumber(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1602
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_PREFIX_NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1603
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x1

    .line 1606
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    .line 1607
    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1608
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1609
    const-string v3, "mcc"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1610
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setMcc(I)V

    goto :goto_0

    .line 1611
    :cond_2
    const-string v3, "mnc"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1612
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setMnc(I)V

    goto :goto_0

    .line 1613
    :cond_3
    const-string v3, "v"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1614
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setSdkVersion(I)V

    :goto_0
    return v1

    :cond_4
    return v0
.end method

.method private parseRegion()V
    .locals 3

    .line 1780
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mLanguageRegionParsed:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1783
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1784
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1785
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseRegion(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    .line 1786
    aput-object p0, v0, v1

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseRegion(Ljava/lang/String;)Z
    .locals 1

    .line 1799
    invoke-static {p1}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isRegion(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1802
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private parseUnknownBytes()V
    .locals 3

    .line 1693
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1696
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1697
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1698
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseUnknownBytes(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    .line 1699
    aput-object p0, v0, v1

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseUnknownBytes(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1809
    :cond_0
    const-string v1, "unknown_bytes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    .line 1812
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1813
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setUnknownBytes(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private parseWidthHeight()V
    .locals 3

    .line 1654
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1657
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 1658
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 1659
    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseWidthHeight(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x0

    .line 1660
    aput-object p0, v0, v1

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private parseWidthHeight(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1669
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->PATTERN_WIDTH_HEIGHT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1670
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v0, 0x1

    .line 1673
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    .line 1674
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1675
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1676
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenWidth(I)V

    .line 1677
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->setScreenHeight(I)V

    return v0
.end method

.method private static splitQualifiers(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 1920
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1923
    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static trimPlus(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    .line 1843
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 1846
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 1847
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getErrors()[Ljava/lang/String;
    .locals 8

    .line 1554
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mParseComplete:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1557
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    .line 1558
    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty([Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v1

    .line 1561
    :cond_1
    array-length v0, p0

    .line 1562
    new-array v2, v0, [Ljava/lang/String;

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v0, :cond_3

    .line 1565
    aget-object v6, p0, v4

    if-eqz v6, :cond_2

    .line 1566
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_2

    .line 1569
    aput-object v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-nez v5, :cond_4

    return-object v1

    :cond_4
    if-ne v5, v0, :cond_5

    return-object v2

    .line 1578
    :cond_5
    new-array p0, v5, [Ljava/lang/String;

    .line 1579
    invoke-static {v2, v3, p0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0
.end method

.method public parse()V
    .locals 3

    .line 1469
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mParseComplete:Z

    if-eqz v0, :cond_0

    return-void

    .line 1472
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1473
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->onParseComplete()V

    return-void

    .line 1476
    :cond_1
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    const/16 v1, 0x40

    .line 1477
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->setConfigSize(I)V

    .line 1478
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parsePrefixedNumber()V

    .line 1479
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseDp()V

    .line 1480
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseWidthHeight()V

    .line 1481
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLocaleNumberingSystem()V

    .line 1482
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseUnknownBytes()V

    .line 1483
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1484
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->onParseComplete()V

    return-void

    .line 1487
    :cond_2
    iget-object v1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    .line 1488
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Orientation;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Orientation;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setOrientation(Lcom/reandroid/arsc/value/ResConfig$Orientation;)V

    .line 1489
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Touchscreen;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Touchscreen;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setTouchscreen(Lcom/reandroid/arsc/value/ResConfig$Touchscreen;)V

    .line 1490
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Density;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setDensity(Lcom/reandroid/arsc/value/ResConfig$Density;)V

    .line 1491
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Keyboard;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Keyboard;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setKeyboard(Lcom/reandroid/arsc/value/ResConfig$Keyboard;)V

    .line 1492
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Navigation;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Navigation;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setNavigation(Lcom/reandroid/arsc/value/ResConfig$Navigation;)V

    .line 1493
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1494
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->onParseComplete()V

    return-void

    .line 1497
    :cond_3
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setInputFlagsKeysHidden(Lcom/reandroid/arsc/value/ResConfig$InputFlagsKeysHidden;)V

    .line 1498
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setInputFlagsNavHidden(Lcom/reandroid/arsc/value/ResConfig$InputFlagsNavHidden;)V

    .line 1499
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$Gender;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Gender;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setGender(Lcom/reandroid/arsc/value/ResConfig$Gender;)V

    .line 1500
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutSize(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutSize;)V

    .line 1501
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutLong(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutLong;)V

    .line 1502
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutDir(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutDir;)V

    .line 1503
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1504
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->onParseComplete()V

    return-void

    .line 1507
    :cond_4
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$UiModeType;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeType;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setUiModeType(Lcom/reandroid/arsc/value/ResConfig$UiModeType;)V

    .line 1508
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$UiModeNight;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$UiModeNight;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setUiModeNight(Lcom/reandroid/arsc/value/ResConfig$UiModeNight;)V

    .line 1510
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setScreenLayoutRound(Lcom/reandroid/arsc/value/ResConfig$ScreenLayoutRound;)V

    .line 1512
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setColorModeWide(Lcom/reandroid/arsc/value/ResConfig$ColorModeWide;)V

    .line 1513
    invoke-static {v1}, Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/value/ResConfig;->setColorModeHdr(Lcom/reandroid/arsc/value/ResConfig$ColorModeHdr;)V

    .line 1514
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1515
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->onParseComplete()V

    return-void

    .line 1518
    :cond_5
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLocaleScriptVariant()V

    .line 1519
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLanguage()V

    .line 1520
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseRegion()V

    .line 1521
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->onParseComplete()V

    return-void
.end method

.method public parseLocale()V
    .locals 7

    .line 1524
    iget-boolean v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mParseComplete:Z

    if-eqz v0, :cond_0

    return-void

    .line 1527
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1528
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 1529
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setLanguage(Ljava/lang/String;)V

    .line 1530
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    .line 1531
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleScript(Ljava/lang/String;)V

    .line 1532
    iput-boolean v1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mParseComplete:Z

    return-void

    .line 1535
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLanguage()V

    .line 1536
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->parseLocaleRegion()V

    .line 1537
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mQualifiers:[Ljava/lang/String;

    if-eqz v0, :cond_3

    const/4 v3, 0x0

    .line 1540
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_3

    .line 1541
    aget-object v4, v0, v3

    if-eqz v4, :cond_2

    .line 1542
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x2

    if-lt v5, v6, :cond_2

    .line 1546
    aput-object v2, v0, v3

    move-object v2, v4

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1550
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mConfig:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/value/ResConfig;->setLocaleScript(Ljava/lang/String;)V

    .line 1551
    iput-boolean v1, p0, Lcom/reandroid/arsc/value/ResConfig$QualifierParser;->mParseComplete:Z

    return-void
.end method
