.class public Lcom/reandroid/json/CDL;
.super Ljava/lang/Object;
.source "CDL.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getValue(Lcom/reandroid/json/JSONTokener;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 15
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_6

    const/16 v1, 0x22

    if-eq v0, v1, :cond_2

    const/16 v2, 0x27

    if-eq v0, v2, :cond_2

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_1

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 48
    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONTokener;->nextTo(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 44
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 45
    const-string p0, ""

    return-object p0

    .line 23
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 25
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v3

    if-ne v3, v0, :cond_4

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v4

    if-eq v4, v1, :cond_4

    if-lez v4, :cond_3

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 42
    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    if-eqz v3, :cond_5

    const/16 v4, 0xa

    if-eq v3, v4, :cond_5

    const/16 v4, 0xd

    if-eq v3, v4, :cond_5

    .line 40
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 38
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing close quote \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_6
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rowToJSONArray(Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 55
    :cond_0
    invoke-static {p0}, Lcom/reandroid/json/CDL;->getValue(Lcom/reandroid/json/JSONTokener;)Ljava/lang/String;

    move-result-object v1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v2

    if-eqz v1, :cond_4

    .line 58
    invoke-virtual {v0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0x2c

    if-nez v3, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    if-ne v2, v4, :cond_4

    .line 61
    :cond_1
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    :goto_0
    if-eq v2, v4, :cond_0

    const/16 v1, 0x20

    if-eq v2, v1, :cond_3

    const/16 v1, 0xa

    if-eq v2, v1, :cond_2

    const/16 v1, 0xd

    if-eq v2, v1, :cond_2

    if-eqz v2, :cond_2

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bad character \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_2
    return-object v0

    .line 73
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v2

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rowToJSONObject(Lcom/reandroid/json/JSONArray;Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 80
    invoke-static {p1}, Lcom/reandroid/json/CDL;->rowToJSONArray(Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 81
    invoke-virtual {p1, p0}, Lcom/reandroid/json/JSONArray;->toJSONObject(Lcom/reandroid/json/JSONArray;)Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rowToString(Lcom/reandroid/json/JSONArray;)Ljava/lang/String;
    .locals 9

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 86
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0xa

    if-ge v2, v3, :cond_6

    const/16 v3, 0x2c

    if-lez v2, :cond_0

    .line 88
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 90
    :cond_0
    invoke-virtual {p0, v2}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 92
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 93
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    invoke-virtual {v5, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/16 v6, 0x22

    if-gez v3, :cond_1

    .line 94
    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_1

    const/16 v3, 0xd

    invoke-virtual {v5, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_1

    .line 95
    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_1

    invoke-virtual {v5, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v6, :cond_4

    .line 96
    :cond_1
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 97
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_3

    .line 99
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x20

    if-lt v7, v8, :cond_2

    if-eq v7, v6, :cond_2

    .line 101
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 104
    :cond_3
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 106
    :cond_4
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 110
    :cond_6
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONArray(Lcom/reandroid/json/JSONArray;Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    if-eqz v1, :cond_2

    .line 132
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 134
    :goto_0
    invoke-static {p0, p1}, Lcom/reandroid/json/CDL;->rowToJSONObject(Lcom/reandroid/json/JSONArray;Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    .line 140
    invoke-virtual {v1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    return-object v1

    .line 138
    :cond_1
    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toJSONArray(Lcom/reandroid/json/JSONArray;Ljava/lang/String;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 124
    new-instance v0, Lcom/reandroid/json/JSONTokener;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/reandroid/json/CDL;->toJSONArray(Lcom/reandroid/json/JSONArray;Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONArray(Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 119
    invoke-static {p0}, Lcom/reandroid/json/CDL;->rowToJSONArray(Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/reandroid/json/CDL;->toJSONArray(Lcom/reandroid/json/JSONArray;Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 115
    new-instance v0, Lcom/reandroid/json/JSONTokener;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/reandroid/json/CDL;->toJSONArray(Lcom/reandroid/json/JSONTokener;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/json/JSONArray;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 146
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONArray;->optJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {v0}, Lcom/reandroid/json/JSONObject;->names()Lcom/reandroid/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/reandroid/json/CDL;->rowToString(Lcom/reandroid/json/JSONArray;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0, p0}, Lcom/reandroid/json/CDL;->toString(Lcom/reandroid/json/JSONArray;Lcom/reandroid/json/JSONArray;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/json/JSONArray;Lcom/reandroid/json/JSONArray;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_2

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-eqz v0, :cond_2

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 162
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 163
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->optJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 165
    invoke-virtual {v2, p0}, Lcom/reandroid/json/JSONObject;->toJSONArray(Lcom/reandroid/json/JSONArray;)Lcom/reandroid/json/JSONArray;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/json/CDL;->rowToString(Lcom/reandroid/json/JSONArray;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 168
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method
