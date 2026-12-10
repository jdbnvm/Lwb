.class Lcom/reandroid/apkeditor/refactor/HtmlColor;
.super Ljava/lang/Object;
.source "HtmlColor.java"


# static fields
.field private static final PATTERN_LINE:Ljava/util/regex/Pattern;

.field private static final RES_NAME_PREFIX:Ljava/lang/String; = "col_"

.field private static knownColors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/reandroid/apkeditor/refactor/HtmlColor;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final alpha:I

.field private final blue:I

.field private final green:I

.field private mSplitName:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final red:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 259
    const-string v0, "^\\s*(#[A-fa-f0-9]{6,8})\\s*,\\s*([^\\s]+.*[^\\s]+)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->PATTERN_LINE:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, v0, p1}, Lcom/reandroid/apkeditor/refactor/HtmlColor;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 44
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 48
    :cond_0
    iput-object p1, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->name:Ljava/lang/String;

    shr-int/lit8 p1, p2, 0x18

    and-int/lit16 p1, p1, 0xff

    .line 49
    iput p1, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->alpha:I

    shr-int/lit8 p1, p2, 0x10

    and-int/lit16 p1, p1, 0xff

    .line 50
    iput p1, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->red:I

    shr-int/lit8 p1, p2, 0x8

    and-int/lit16 p1, p1, 0xff

    .line 51
    iput p1, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->green:I

    and-int/lit16 p2, p2, 0xff

    .line 52
    iput p2, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->blue:I

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-static {p2}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->parseHex(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/refactor/HtmlColor;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static getBestMatch(Lcom/reandroid/apkeditor/refactor/HtmlColor;D)Lcom/reandroid/apkeditor/refactor/HtmlColor;
    .locals 10

    .line 182
    invoke-static {}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getKnownColors()Ljava/util/Map;

    move-result-object v0

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getRGBValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apkeditor/refactor/HtmlColor;

    if-eqz v1, :cond_0

    return-object v1

    .line 188
    :cond_0
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v2, 0x0

    move-wide v4, v2

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/reandroid/apkeditor/refactor/HtmlColor;

    .line 189
    invoke-virtual {v6, p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getDistance(Lcom/reandroid/apkeditor/refactor/HtmlColor;)D

    move-result-wide v7

    cmpl-double v9, v7, p1

    if-gtz v9, :cond_1

    if-eqz v1, :cond_2

    cmpg-double v9, v7, v4

    if-gez v9, :cond_1

    cmpl-double v1, v7, v2

    if-nez v1, :cond_2

    return-object v6

    :cond_2
    move-object v1, v6

    move-wide v4, v7

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method private getBlue()I
    .locals 0

    .line 103
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->blue:I

    return p0
.end method

.method private static getColorNamesResource()Ljava/io/InputStream;
    .locals 2

    .line 244
    :try_start_0
    const-class v0, Lcom/reandroid/apkeditor/refactor/HtmlColor;

    const-string v1, "/color_names.txt"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getGreen()I
    .locals 0

    .line 100
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->green:I

    return p0
.end method

.method private static getKnownColors()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/reandroid/apkeditor/refactor/HtmlColor;",
            ">;"
        }
    .end annotation

    .line 209
    sget-object v0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->knownColors:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 210
    invoke-static {}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->loadColorNames()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->knownColors:Ljava/util/Map;

    :cond_0
    return-object v0
.end method

.method private getRed()I
    .locals 0

    .line 97
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->red:I

    return p0
.end method

.method private getSplitName()Ljava/lang/String;
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->mSplitName:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 75
    const-string v0, "col_"

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->splitByUpperCase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->mSplitName:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method private static loadColorNames()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/reandroid/apkeditor/refactor/HtmlColor;",
            ">;"
        }
    .end annotation

    .line 216
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 217
    invoke-static {}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getColorNamesResource()Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 221
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 222
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 225
    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 226
    invoke-static {v2}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->parseLine(Ljava/lang/String;)Lcom/reandroid/apkeditor/refactor/HtmlColor;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 230
    invoke-virtual {v2}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getRGBValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 231
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 236
    :catch_0
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_2
    return-object v0
.end method

.method private static parseHex(Ljava/lang/String;)I
    .locals 4

    .line 164
    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 167
    :cond_0
    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 168
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 171
    :goto_0
    const-string v0, "0x"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    .line 172
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 174
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    .line 175
    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v2

    if-eqz v1, :cond_3

    neg-long v2, v2

    :cond_3
    long-to-int p0, v2

    return p0
.end method

.method private static parseLine(Ljava/lang/String;)Lcom/reandroid/apkeditor/refactor/HtmlColor;
    .locals 2

    .line 250
    sget-object v0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->PATTERN_LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 251
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x1

    .line 254
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    .line 255
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 256
    new-instance v1, Lcom/reandroid/apkeditor/refactor/HtmlColor;

    invoke-direct {v1, p0, v0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static splitByUpperCase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 124
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 125
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    .line 126
    array-length v0, p1

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_1

    .line 130
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const/4 p0, 0x0

    move v2, p0

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_5

    .line 133
    aget-char v4, p1, v2

    const/16 v5, 0x20

    .line 134
    const-string v6, "_"

    const/4 v7, 0x1

    if-ne v4, v5, :cond_2

    if-nez v3, :cond_4

    .line 136
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    move v3, v7

    goto :goto_2

    :cond_2
    if-lez v2, :cond_3

    .line 142
    invoke-static {v4}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v5

    if-eqz v5, :cond_3

    if-nez v3, :cond_3

    .line 143
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    .line 145
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 150
    :cond_3
    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    .line 151
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, p0

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 154
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toARgbHex(I)Ljava/lang/String;
    .locals 1

    .line 160
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%08x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toRgbHex(I)Ljava/lang/String;
    .locals 1

    .line 157
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%06x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method getARGBHex()Ljava/lang/String;
    .locals 0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getARGBValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->toARgbHex(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getARGBValue()I
    .locals 2

    .line 58
    iget v0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->alpha:I

    shl-int/lit8 v0, v0, 0x18

    iget v1, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->red:I

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    iget v1, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->green:I

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    iget p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->blue:I

    add-int/2addr v0, p0

    return v0
.end method

.method getAlpha()I
    .locals 0

    .line 94
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->alpha:I

    return p0
.end method

.method getDistance(Lcom/reandroid/apkeditor/refactor/HtmlColor;)D
    .locals 4

    .line 80
    iget v0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->red:I

    iget v1, p1, Lcom/reandroid/apkeditor/refactor/HtmlColor;->red:I

    sub-int/2addr v0, v1

    int-to-double v0, v0

    mul-double/2addr v0, v0

    .line 82
    iget v2, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->green:I

    iget v3, p1, Lcom/reandroid/apkeditor/refactor/HtmlColor;->green:I

    sub-int/2addr v2, v3

    int-to-double v2, v2

    mul-double/2addr v2, v2

    .line 84
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->blue:I

    iget p1, p1, Lcom/reandroid/apkeditor/refactor/HtmlColor;->blue:I

    sub-int/2addr p0, p1

    int-to-double p0, p0

    mul-double/2addr p0, p0

    add-double/2addr v0, v2

    add-double/2addr v0, p0

    .line 86
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    return-wide p0
.end method

.method getName()Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->name:Ljava/lang/String;

    return-object p0
.end method

.method getRGBHex()Ljava/lang/String;
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getRGBValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->toRgbHex(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getRGBValue()I
    .locals 2

    .line 61
    iget v0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->red:I

    shl-int/lit8 v0, v0, 0x10

    iget v1, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->green:I

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    iget p0, p0, Lcom/reandroid/apkeditor/refactor/HtmlColor;->blue:I

    add-int/2addr v0, p0

    return v0
.end method

.method isEqualRGB(Lcom/reandroid/apkeditor/refactor/HtmlColor;D)Z
    .locals 0

    .line 90
    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getDistance(Lcom/reandroid/apkeditor/refactor/HtmlColor;)D

    move-result-wide p0

    cmpg-double p0, p0, p2

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method toResourceName()Ljava/lang/String;
    .locals 0

    .line 71
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getSplitName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getRGBHex()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 111
    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    const-string v1, ", @color/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/HtmlColor;->getSplitName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
