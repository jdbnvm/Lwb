.class public Lcom/reandroid/arsc/value/LocaleData;
.super Ljava/lang/Object;
.source "LocaleData.java"


# static fields
.field public static final ENGLISH_CHARS:[C

.field public static final ENGLISH_STOP_LIST:[I

.field public static LATIN_AMERICAN_SPANISH:I

.field public static final LATIN_CHARS:[C

.field public static MEXICAN_SPANISH:I

.field static final PACKED_ROOT:I

.field public static SCRIPT_LENGTH:I

.field static final SCRIPT_PARENTS_COUNT:I

.field public static US_SPANISH:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/high16 v0, 0x656e0000

    const v1, 0x656e8400

    .line 204
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/LocaleData;->ENGLISH_STOP_LIST:[I

    const/4 v0, 0x2

    .line 208
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/arsc/value/LocaleData;->ENGLISH_CHARS:[C

    const/4 v0, 0x4

    .line 209
    new-array v1, v0, [C

    fill-array-data v1, :array_1

    sput-object v1, Lcom/reandroid/arsc/value/LocaleData;->LATIN_CHARS:[C

    .line 211
    sput v0, Lcom/reandroid/arsc/value/LocaleData;->SCRIPT_LENGTH:I

    const v0, 0x65735553

    .line 213
    sput v0, Lcom/reandroid/arsc/value/LocaleData;->US_SPANISH:I

    const v0, 0x65734d58

    .line 214
    sput v0, Lcom/reandroid/arsc/value/LocaleData;->MEXICAN_SPANISH:I

    const v0, 0x6573a424

    .line 215
    sput v0, Lcom/reandroid/arsc/value/LocaleData;->LATIN_AMERICAN_SPANISH:I

    .line 217
    sget-object v0, Lcom/reandroid/arsc/value/LocaleDataTables;->SCRIPT_PARENTS:[Lcom/reandroid/arsc/value/LocaleDataTables$ScriptParent;

    array-length v0, v0

    sput v0, Lcom/reandroid/arsc/value/LocaleData;->SCRIPT_PARENTS_COUNT:I

    return-void

    :array_0
    .array-data 2
        0x65s
        0x6es
    .end array-data

    :array_1
    .array-data 2
        0x4cs
        0x61s
        0x74s
        0x6es
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dropRegion(I)I
    .locals 1

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    return p0
.end method

.method public static findAncestors([I[II[C[II)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    if-eqz p0, :cond_1

    .line 60
    aput p2, p0, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    move v2, v0

    :goto_0
    if-ge v2, p5, :cond_3

    .line 64
    aget v3, p4, v2

    if-ne v3, p2, :cond_2

    .line 65
    aput v2, p1, v0

    return v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 69
    :cond_3
    invoke-static {p2, p3}, Lcom/reandroid/arsc/value/LocaleData;->findParent(I[C)I

    move-result p2

    if-nez p2, :cond_0

    const/4 p0, -0x1

    .line 71
    aput p0, p1, v0

    return v1
.end method

.method public static findDistance(I[C[II)I
    .locals 7

    const/4 v0, 0x1

    .line 79
    new-array v2, v0, [I

    const/4 v1, 0x0

    move v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    .line 80
    invoke-static/range {v1 .. v6}, Lcom/reandroid/arsc/value/LocaleData;->findAncestors([I[II[C[II)I

    move-result p0

    const/4 p1, 0x0

    .line 84
    aget p1, v2, p1

    add-int/2addr p0, p1

    sub-int/2addr p0, v0

    return p0
.end method

.method public static findParent(I[C)I
    .locals 3

    .line 38
    sget-object v0, Lcom/reandroid/arsc/value/LocaleDataTables;->SCRIPT_PARENTS:[Lcom/reandroid/arsc/value/LocaleDataTables$ScriptParent;

    .line 39
    invoke-static {p0}, Lcom/reandroid/arsc/value/LocaleData;->hasRegion(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 40
    :goto_0
    sget v1, Lcom/reandroid/arsc/value/LocaleData;->SCRIPT_PARENTS_COUNT:I

    if-ge v2, v1, :cond_1

    .line 41
    aget-object v1, v0, v2

    iget-object v1, v1, Lcom/reandroid/arsc/value/LocaleDataTables$ScriptParent;->script:[C

    invoke-static {p1, v1}, Ljava/util/Arrays;->equals([C[C)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 42
    aget-object p1, v0, v2

    iget-object p1, p1, Lcom/reandroid/arsc/value/LocaleDataTables$ScriptParent;->map:[[I

    invoke-static {p1, p0}, Lcom/reandroid/arsc/value/LocaleUtil;->find([[II)[I

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 p0, 0x1

    .line 44
    aget p0, p1, p0

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 49
    :cond_1
    invoke-static {p0}, Lcom/reandroid/arsc/value/LocaleData;->dropRegion(I)I

    move-result p0

    return p0

    :cond_2
    return v2
.end method

.method public static hasRegion(I)Z
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isRepresentative(I[C)Z
    .locals 4

    int-to-long v0, p0

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    const/4 p0, 0x0

    .line 88
    aget-char p0, p1, p0

    int-to-long v2, p0

    const/16 p0, 0x18

    shl-long/2addr v2, p0

    or-long/2addr v0, v2

    const/4 p0, 0x1

    aget-char p0, p1, p0

    int-to-long v2, p0

    const/16 p0, 0x10

    shl-long/2addr v2, p0

    or-long/2addr v0, v2

    const/4 p0, 0x2

    aget-char p0, p1, p0

    int-to-long v2, p0

    const/16 p0, 0x8

    shl-long/2addr v2, p0

    or-long/2addr v0, v2

    const/4 p0, 0x3

    aget-char p0, p1, p0

    int-to-long p0, p0

    or-long/2addr v0, p0

    .line 95
    sget-object p0, Lcom/reandroid/arsc/value/LocaleDataTables;->REPRESENTATIVE_LOCALES:[J

    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/value/LocaleUtil;->contains([JJ)Z

    move-result p0

    return p0
.end method

.method public static isSpecialSpanish(I)Z
    .locals 1

    .line 98
    sget v0, Lcom/reandroid/arsc/value/LocaleData;->US_SPANISH:I

    if-eq p0, v0, :cond_0

    sget v0, Lcom/reandroid/arsc/value/LocaleData;->MEXICAN_SPANISH:I

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static localeDataCompareRegions([C[C[C[C[C)I
    .locals 10

    const/4 v0, 0x0

    .line 106
    aget-char v1, p0, v0

    aget-char v2, p1, v0

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    aget-char v1, p0, v3

    aget-char v2, p1, v3

    if-ne v1, v2, :cond_0

    return v0

    .line 109
    :cond_0
    invoke-static {p2, p0}, Lcom/reandroid/arsc/value/LocaleData;->packLocale([C[C)I

    move-result p0

    .line 110
    invoke-static {p2, p1}, Lcom/reandroid/arsc/value/LocaleData;->packLocale([C[C)I

    move-result p1

    .line 111
    invoke-static {p2, p4}, Lcom/reandroid/arsc/value/LocaleData;->packLocale([C[C)I

    move-result v6

    .line 117
    invoke-static {p0}, Lcom/reandroid/arsc/value/LocaleData;->isSpecialSpanish(I)Z

    move-result p2

    .line 118
    invoke-static {p1}, Lcom/reandroid/arsc/value/LocaleData;->isSpecialSpanish(I)Z

    move-result p4

    if-eqz p2, :cond_1

    if-nez p4, :cond_1

    .line 119
    sget v1, Lcom/reandroid/arsc/value/LocaleData;->LATIN_AMERICAN_SPANISH:I

    if-eq p1, v1, :cond_1

    move p0, v1

    goto :goto_0

    :cond_1
    if-eqz p4, :cond_2

    if-nez p2, :cond_2

    .line 121
    sget p2, Lcom/reandroid/arsc/value/LocaleData;->LATIN_AMERICAN_SPANISH:I

    if-eq p0, p2, :cond_2

    move p1, p2

    :cond_2
    :goto_0
    const/4 p2, 0x4

    .line 125
    new-array v4, p2, [I

    .line 126
    new-array v5, v0, [I

    .line 128
    filled-new-array {p0, p1}, [I

    move-result-object p2

    filled-new-array {p2}, [[I

    move-result-object p2

    .line 129
    aget-object v8, p2, v0

    const/4 v9, 0x1

    move-object v7, p3

    invoke-static/range {v4 .. v9}, Lcom/reandroid/arsc/value/LocaleData;->findAncestors([I[II[C[II)I

    move-result p2

    .line 133
    aget p3, v5, v0

    if-nez p3, :cond_3

    return v3

    :cond_3
    if-ne p3, v3, :cond_4

    const/4 p0, -0x1

    return p0

    .line 144
    :cond_4
    invoke-static {p0, v7, v4, p2}, Lcom/reandroid/arsc/value/LocaleData;->findDistance(I[C[II)I

    move-result p3

    .line 146
    invoke-static {p1, v7, v4, p2}, Lcom/reandroid/arsc/value/LocaleData;->findDistance(I[C[II)I

    move-result p2

    if-ne p3, p2, :cond_5

    .line 154
    invoke-static {p0, v7}, Lcom/reandroid/arsc/value/LocaleData;->isRepresentative(I[C)Z

    move-result p2

    .line 155
    invoke-static {p1, v7}, Lcom/reandroid/arsc/value/LocaleData;->isRepresentative(I[C)Z

    move-result p3

    if-eq p2, p3, :cond_6

    :cond_5
    sub-int/2addr p2, p3

    return p2

    :cond_6
    int-to-long p1, p1

    const-wide p3, -0x100000000L

    and-long/2addr p1, p3

    int-to-long v0, p0

    and-long/2addr v0, p3

    sub-long/2addr p1, v0

    long-to-int p0, p1

    return p0
.end method

.method public static localeDataComputeScript([C[C[C)V
    .locals 3

    const/4 v0, 0x0

    .line 168
    aget-char v1, p1, v0

    if-nez v1, :cond_0

    .line 169
    sget p1, Lcom/reandroid/arsc/value/LocaleData;->SCRIPT_LENGTH:I

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/value/LocaleUtil;->memset([CCI)V

    return-void

    .line 172
    :cond_0
    invoke-static {p1, p2}, Lcom/reandroid/arsc/value/LocaleData;->packLocale([C[C)I

    move-result p1

    .line 173
    sget-object v1, Lcom/reandroid/arsc/value/LocaleDataTables;->LIKELY_SCRIPTS:[[I

    invoke-static {v1, p1}, Lcom/reandroid/arsc/value/LocaleUtil;->find([[II)[I

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    .line 176
    aget-char p2, p2, v0

    if-eqz p2, :cond_1

    .line 177
    invoke-static {p1}, Lcom/reandroid/arsc/value/LocaleData;->dropRegion(I)I

    move-result p1

    .line 178
    sget-object p2, Lcom/reandroid/arsc/value/LocaleDataTables;->LIKELY_SCRIPTS:[[I

    invoke-static {p2, p1}, Lcom/reandroid/arsc/value/LocaleUtil;->find([[II)[I

    move-result-object p1

    if-eqz p1, :cond_1

    .line 180
    sget-object p2, Lcom/reandroid/arsc/value/LocaleDataTables;->SCRIPT_CODES:[[B

    aget p1, p1, v2

    aget-object p1, p2, p1

    sget p2, Lcom/reandroid/arsc/value/LocaleData;->SCRIPT_LENGTH:I

    invoke-static {p0, p1, p2}, Lcom/reandroid/arsc/value/LocaleUtil;->memcpy([C[BI)V

    return-void

    .line 186
    :cond_1
    sget p1, Lcom/reandroid/arsc/value/LocaleData;->SCRIPT_LENGTH:I

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/value/LocaleUtil;->memset([CCI)V

    return-void

    .line 190
    :cond_2
    sget-object p1, Lcom/reandroid/arsc/value/LocaleDataTables;->SCRIPT_CODES:[[B

    aget p2, v1, v2

    aget-object p1, p1, p2

    sget p2, Lcom/reandroid/arsc/value/LocaleData;->SCRIPT_LENGTH:I

    invoke-static {p0, p1, p2}, Lcom/reandroid/arsc/value/LocaleUtil;->memcpy([C[BI)V

    return-void
.end method

.method public static localeDataIsCloseToUsEnglish([C)Z
    .locals 7

    .line 194
    sget-object v0, Lcom/reandroid/arsc/value/LocaleData;->ENGLISH_CHARS:[C

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/LocaleData;->packLocale([C[C)I

    move-result v3

    const/4 p0, 0x1

    .line 195
    new-array v2, p0, [I

    .line 196
    sget-object v4, Lcom/reandroid/arsc/value/LocaleData;->LATIN_CHARS:[C

    sget-object v5, Lcom/reandroid/arsc/value/LocaleData;->ENGLISH_STOP_LIST:[I

    const/4 v6, 0x2

    const/4 v1, 0x0

    invoke-static/range {v1 .. v6}, Lcom/reandroid/arsc/value/LocaleData;->findAncestors([I[II[C[II)I

    const/4 v0, 0x0

    .line 198
    aget v1, v2, v0

    if-nez v1, :cond_0

    return p0

    :cond_0
    return v0
.end method

.method public static packLocale([C[C)I
    .locals 3

    const/4 v0, 0x0

    .line 28
    aget-char v1, p0, v0

    shl-int/lit8 v1, v1, 0x18

    const/4 v2, 0x1

    aget-char p0, p0, v2

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr v1, p0

    aget-char p0, p1, v0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr v1, p0

    aget-char p0, p1, v2

    or-int/2addr v1, p0

    return v1
.end method
