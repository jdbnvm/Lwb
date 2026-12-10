.class public Lcom/reandroid/jcommand/utils/CommandUtil;
.super Ljava/lang/Object;
.source "CommandUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static asString([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    if-eqz v2, :cond_0

    .line 53
    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    :cond_0
    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x5d

    .line 57
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static containsIgnoreCase([Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 40
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 41
    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static ensureNunNull([[Ljava/lang/String;)V
    .locals 7

    .line 128
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p0, v2

    .line 129
    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_1

    .line 131
    aget-object v6, v3, v5

    if-nez v6, :cond_0

    .line 132
    const-string v6, "null"

    aput-object v6, v3, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static fillSpace(Ljava/lang/StringBuilder;I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    const/16 v1, 0x20

    .line 124
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static isEmpty(Ljava/lang/String;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 61
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static needsQuote(Ljava/lang/String;)Z
    .locals 6

    .line 27
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    .line 32
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_1

    const/16 v5, 0xa

    if-eq v4, v5, :cond_1

    const/16 v5, 0x9

    if-eq v4, v5, :cond_1

    const/16 v5, 0x22

    if-eq v4, v5, :cond_1

    const/16 v5, 0x27

    if-eq v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    return v2
.end method

.method public static of(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p0
.end method

.method private static printRow(ZLjava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 85
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_0

    .line 87
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    :cond_0
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v0

    sub-int v0, p3, v0

    invoke-static {p1, v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->fillSpace(Ljava/lang/StringBuilder;I)V

    if-nez p0, :cond_1

    .line 91
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    :cond_1
    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {p7}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 p5, 0x0

    move p7, p5

    move v0, p7

    move v1, v0

    .line 97
    :goto_0
    array-length v2, p0

    if-ge p7, v2, :cond_7

    .line 98
    aget-char v2, p0, p7

    if-nez p7, :cond_2

    .line 100
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    const/16 v3, 0xa

    if-eq v2, v3, :cond_3

    if-lez v0, :cond_4

    .line 104
    rem-int v4, v0, p4

    if-nez v4, :cond_4

    .line 105
    :cond_3
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 106
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p3

    invoke-static {p1, v0}, Lcom/reandroid/jcommand/utils/CommandUtil;->fillSpace(Ljava/lang/StringBuilder;I)V

    move v0, p5

    move v1, v0

    :cond_4
    if-eq v2, v3, :cond_6

    if-nez v0, :cond_5

    const/16 v3, 0x20

    if-ne v2, v3, :cond_5

    if-nez v1, :cond_5

    const/4 v1, 0x1

    goto :goto_2

    .line 114
    :cond_5
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_6
    :goto_2
    add-int/lit8 p7, p7, 0x1

    goto :goto_0

    :cond_7
    return-void
.end method

.method public static printTwoColumns(Ljava/lang/StringBuilder;Ljava/lang/String;I[[Ljava/lang/String;)V
    .locals 1

    .line 64
    const-string v0, "  "

    invoke-static {p0, p1, v0, p2, p3}, Lcom/reandroid/jcommand/utils/CommandUtil;->printTwoColumns(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I[[Ljava/lang/String;)V

    return-void
.end method

.method public static printTwoColumns(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I[[Ljava/lang/String;)V
    .locals 11

    .line 67
    invoke-static {p4}, Lcom/reandroid/jcommand/utils/CommandUtil;->ensureNunNull([[Ljava/lang/String;)V

    .line 69
    array-length v0, p4

    const/4 v1, 0x0

    move v2, v1

    move v6, v2

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p4, v2

    .line 70
    aget-object v3, v3, v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v6, :cond_0

    move v6, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sub-int v7, p3, v6

    move p3, v1

    .line 76
    :goto_1
    array-length v0, p4

    if-ge p3, v0, :cond_3

    .line 77
    aget-object v0, p4, p3

    if-eqz p3, :cond_2

    .line 79
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    :cond_2
    aget-object v8, v0, v1

    const/4 v2, 0x1

    aget-object v10, v0, v2

    const/4 v3, 0x1

    move-object v4, p0

    move-object v5, p1

    move-object v9, p2

    invoke-static/range {v3 .. v10}, Lcom/reandroid/jcommand/utils/CommandUtil;->printRow(ZLjava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static quoteString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 21
    invoke-static {p0}, Lcom/reandroid/jcommand/utils/CommandUtil;->needsQuote(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method
