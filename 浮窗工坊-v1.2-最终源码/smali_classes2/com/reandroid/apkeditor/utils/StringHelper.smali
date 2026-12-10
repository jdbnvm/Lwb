.class public Lcom/reandroid/apkeditor/utils/StringHelper;
.super Ljava/lang/Object;
.source "StringHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static convertNameAndValue([[Ljava/lang/Object;)[[Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 74
    move-object p0, v0

    check-cast p0, [[Ljava/lang/String;

    return-object v0

    .line 76
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 77
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, p0, v4

    .line 78
    invoke-static {v5}, Lcom/reandroid/apkeditor/utils/StringHelper;->convertNameAndValueRow([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 80
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 83
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_3

    .line 84
    move-object p0, v0

    check-cast p0, [[Ljava/lang/String;

    return-object v0

    .line 86
    :cond_3
    new-array p0, v3, [[Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Ljava/lang/String;

    return-object p0
.end method

.method private static convertNameAndValueRow([Ljava/lang/Object;)[Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 92
    :cond_0
    array-length v1, p0

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    return-object v0

    :cond_1
    const/4 v2, 0x0

    .line 96
    aget-object v3, p0, v2

    if-eqz v3, :cond_2

    const/4 v4, 0x1

    aget-object v5, p0, v4

    if-eqz v5, :cond_2

    .line 99
    new-array v1, v1, [Ljava/lang/String;

    .line 100
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 101
    aget-object p0, p0, v4

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v4

    .line 102
    aget-object v2, v1, v2

    if-eqz v2, :cond_2

    if-eqz p0, :cond_2

    return-object v1

    :cond_2
    return-object v0
.end method

.method private static fillSpace(Ljava/lang/StringBuilder;I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    const/16 v1, 0x20

    .line 167
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static printNameAndValues(Ljava/lang/StringBuilder;Ljava/lang/String;I[[Ljava/lang/Object;)V
    .locals 1

    .line 47
    const-string v0, ""

    invoke-static {p0, p1, v0, p2, p3}, Lcom/reandroid/apkeditor/utils/StringHelper;->printNameAndValues(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I[[Ljava/lang/Object;)V

    return-void
.end method

.method public static printNameAndValues(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I[[Ljava/lang/Object;)V
    .locals 11

    .line 50
    invoke-static {p4}, Lcom/reandroid/apkeditor/utils/StringHelper;->convertNameAndValue([[Ljava/lang/Object;)[[Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_3

    .line 55
    array-length v0, p4

    const/4 v1, 0x0

    move v2, v1

    move v6, v2

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p4, v2

    .line 56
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

    .line 64
    :goto_1
    array-length v0, p4

    if-ge p3, v0, :cond_3

    .line 65
    aget-object v0, p4, p3

    if-eqz p3, :cond_2

    .line 67
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    :cond_2
    aget-object v8, v0, v1

    const/4 v2, 0x1

    aget-object v10, v0, v2

    const/4 v3, 0x0

    move-object v4, p0

    move-object v5, p1

    move-object v9, p2

    invoke-static/range {v3 .. v10}, Lcom/reandroid/apkeditor/utils/StringHelper;->printRow(ZLjava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static printRow(ZLjava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 128
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_0

    .line 130
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    :cond_0
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v0

    sub-int v0, p3, v0

    invoke-static {p1, v0}, Lcom/reandroid/apkeditor/utils/StringHelper;->fillSpace(Ljava/lang/StringBuilder;I)V

    if-nez p0, :cond_1

    .line 134
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    :cond_1
    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {p7}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 p5, 0x0

    move p7, p5

    move v0, p7

    move v1, v0

    .line 140
    :goto_0
    array-length v2, p0

    if-ge p7, v2, :cond_7

    .line 141
    aget-char v2, p0, p7

    if-nez p7, :cond_2

    .line 143
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    const/16 v3, 0xa

    if-eq v2, v3, :cond_3

    if-lez v0, :cond_4

    .line 147
    rem-int v4, v0, p4

    if-nez v4, :cond_4

    .line 148
    :cond_3
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 149
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p3

    invoke-static {p1, v0}, Lcom/reandroid/apkeditor/utils/StringHelper;->fillSpace(Ljava/lang/StringBuilder;I)V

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

    .line 157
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

    .line 108
    const-string v0, "  "

    invoke-static {p0, p1, v0, p2, p3}, Lcom/reandroid/apkeditor/utils/StringHelper;->printTwoColumns(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I[[Ljava/lang/String;)V

    return-void
.end method

.method public static printTwoColumns(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I[[Ljava/lang/String;)V
    .locals 11

    .line 112
    array-length v0, p4

    const/4 v1, 0x0

    move v2, v1

    move v6, v2

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p4, v2

    .line 113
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

    .line 119
    :goto_1
    array-length v0, p4

    if-ge p3, v0, :cond_3

    .line 120
    aget-object v0, p4, p3

    if-eqz p3, :cond_2

    .line 122
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    :cond_2
    aget-object v8, v0, v1

    const/4 v2, 0x1

    aget-object v10, v0, v2

    const/4 v3, 0x1

    move-object v4, p0

    move-object v5, p1

    move-object v9, p2

    invoke-static/range {v3 .. v10}, Lcom/reandroid/apkeditor/utils/StringHelper;->printRow(ZLjava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static sortAscending(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    new-instance v0, Lcom/reandroid/apkeditor/utils/StringHelper$1;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/utils/StringHelper$1;-><init>()V

    .line 43
    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method

.method public static trueOrNull(Ljava/lang/Boolean;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 28
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lcom/reandroid/apkeditor/utils/StringHelper;->trueOrNull(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static trueOrNull(Z)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 p0, 0x1

    .line 34
    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
