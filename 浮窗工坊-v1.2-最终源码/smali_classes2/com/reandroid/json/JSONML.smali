.class public Lcom/reandroid/json/JSONML;
.super Ljava/lang/Object;
.source "JSONML.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 32
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->more()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextContent()Ljava/lang/Object;

    move-result-object v0

    .line 36
    sget-object v1, Lcom/reandroid/json/XML;->LT:Ljava/lang/Character;

    if-ne v0, v1, :cond_21

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v0

    .line 38
    instance-of v1, v0, Ljava/lang/Character;

    const-string v2, "\'."

    const-string v3, "Misshaped tag"

    if-eqz v1, :cond_e

    .line 39
    sget-object v1, Lcom/reandroid/json/XML;->SLASH:Ljava/lang/Character;

    if-ne v0, v1, :cond_3

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object p1

    .line 44
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object p2

    sget-object p3, Lcom/reandroid/json/XML;->GT:Ljava/lang/Character;

    if-ne p2, p3, :cond_1

    return-object p1

    .line 50
    :cond_1
    const-string p1, "Misshaped close tag"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 45
    :cond_2
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Expected a closing name instead of \'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 53
    :cond_3
    sget-object v1, Lcom/reandroid/json/XML;->BANG:Ljava/lang/Character;

    if-ne v0, v1, :cond_c

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->next()C

    move-result v0

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_5

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->next()C

    move-result v0

    if-ne v0, v1, :cond_4

    .line 60
    const-string v0, "-->"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/XMLTokener;->skipPast(Ljava/lang/String;)V

    goto :goto_0

    .line 62
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->back()V

    goto :goto_0

    :cond_5
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_7

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v0

    .line 66
    const-string v2, "CDATA"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->next()C

    move-result v0

    if-ne v0, v1, :cond_6

    if-eqz p2, :cond_0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextCDATA()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto/16 :goto_0

    .line 71
    :cond_6
    const-string p1, "Expected \'CDATA[\'"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_7
    const/4 v0, 0x1

    .line 76
    :cond_8
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextMeta()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 79
    sget-object v2, Lcom/reandroid/json/XML;->LT:Ljava/lang/Character;

    if-ne v1, v2, :cond_9

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 81
    :cond_9
    sget-object v2, Lcom/reandroid/json/XML;->GT:Ljava/lang/Character;

    if-ne v1, v2, :cond_a

    add-int/lit8 v0, v0, -0x1

    :cond_a
    :goto_1
    if-gtz v0, :cond_8

    goto/16 :goto_0

    .line 78
    :cond_b
    const-string p1, "Missing \'>\' after \'<!\'."

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 86
    :cond_c
    sget-object v1, Lcom/reandroid/json/XML;->QUEST:Ljava/lang/Character;

    if-ne v0, v1, :cond_d

    .line 90
    const-string v0, "?>"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/XMLTokener;->skipPast(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 92
    :cond_d
    invoke-virtual {p0, v3}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 98
    :cond_e
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_20

    .line 101
    check-cast v0, Ljava/lang/String;

    .line 102
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 103
    new-instance v2, Lcom/reandroid/json/JSONObject;

    invoke-direct {v2}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 104
    const-string v4, "tagName"

    if-eqz p1, :cond_f

    .line 105
    invoke-virtual {v1, v0}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    if-eqz p2, :cond_10

    .line 107
    invoke-virtual {p2, v1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_2

    .line 110
    :cond_f
    invoke-virtual {v2, v4, v0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    if-eqz p2, :cond_10

    .line 112
    invoke-virtual {p2, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    :cond_10
    :goto_2
    const/4 v5, 0x0

    :goto_3
    move-object v6, v5

    :goto_4
    if-nez v6, :cond_11

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v6

    :cond_11
    if-eqz v6, :cond_1f

    .line 123
    instance-of v7, v6, Ljava/lang/String;

    if-nez v7, :cond_19

    if-eqz p1, :cond_12

    .line 145
    invoke-virtual {v2}, Lcom/reandroid/json/JSONObject;->length()I

    move-result v4

    if-lez v4, :cond_12

    .line 146
    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    .line 151
    :cond_12
    sget-object v4, Lcom/reandroid/json/XML;->SLASH:Ljava/lang/Character;

    if-ne v6, v4, :cond_14

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v0

    sget-object v4, Lcom/reandroid/json/XML;->GT:Ljava/lang/Character;

    if-ne v0, v4, :cond_13

    if-nez p2, :cond_0

    if-eqz p1, :cond_16

    goto :goto_5

    .line 153
    :cond_13
    invoke-virtual {p0, v3}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 165
    :cond_14
    sget-object v4, Lcom/reandroid/json/XML;->GT:Ljava/lang/Character;

    if-ne v6, v4, :cond_18

    .line 168
    invoke-static {p0, p1, v1, p3}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 170
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    if-nez p1, :cond_15

    .line 175
    invoke-virtual {v1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_15

    .line 176
    const-string v0, "childNodes"

    invoke-virtual {v2, v0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_15
    if-nez p2, :cond_0

    if-eqz p1, :cond_16

    :goto_5
    return-object v1

    :cond_16
    return-object v2

    .line 171
    :cond_17
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Mismatched \'"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\' and \'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 166
    :cond_18
    invoke-virtual {p0, v3}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 129
    :cond_19
    check-cast v6, Ljava/lang/String;

    if-nez p1, :cond_1b

    .line 130
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1a

    const-string v7, "childNode"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1b

    .line 131
    :cond_1a
    const-string p1, "Reserved attribute."

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 133
    :cond_1b
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v7

    .line 134
    sget-object v8, Lcom/reandroid/json/XML;->EQ:Ljava/lang/Character;

    if-ne v7, v8, :cond_1e

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/json/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v7

    .line 136
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_1d

    .line 139
    check-cast v7, Ljava/lang/String;

    if-nez p3, :cond_1c

    invoke-static {v7}, Lcom/reandroid/json/XML;->stringToValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    :cond_1c
    invoke-virtual {v2, v6, v7}, Lcom/reandroid/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    goto/16 :goto_3

    .line 137
    :cond_1d
    const-string p1, "Missing value"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 142
    :cond_1e
    const-string v8, ""

    invoke-virtual {v2, v6, v8}, Lcom/reandroid/json/JSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    move-object v6, v7

    goto/16 :goto_4

    .line 121
    :cond_1f
    invoke-virtual {p0, v3}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 99
    :cond_20
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Bad tagName \'"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_21
    if-eqz p2, :cond_0

    .line 189
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_23

    if-eqz p3, :cond_22

    check-cast v0, Ljava/lang/String;

    .line 190
    invoke-static {v0}, Lcom/reandroid/json/XML;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_22
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/reandroid/json/XML;->stringToValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 189
    :cond_23
    :goto_6
    invoke-virtual {p2, v0}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto/16 :goto_0

    .line 33
    :cond_24
    const-string p1, "Bad XML"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/XMLTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public static toJSONArray(Lcom/reandroid/json/XMLTokener;)Lcom/reandroid/json/JSONArray;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 206
    invoke-static {p0, v2, v0, v1}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONArray;

    return-object p0
.end method

.method public static toJSONArray(Lcom/reandroid/json/XMLTokener;Z)Lcom/reandroid/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 203
    invoke-static {p0, v0, v1, p1}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONArray;

    return-object p0
.end method

.method public static toJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 197
    new-instance v0, Lcom/reandroid/json/XMLTokener;

    invoke-direct {v0, p0}, Lcom/reandroid/json/XMLTokener;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, p0, v1}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONArray;

    return-object p0
.end method

.method public static toJSONArray(Ljava/lang/String;Z)Lcom/reandroid/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 200
    new-instance v0, Lcom/reandroid/json/XMLTokener;

    invoke-direct {v0, p0}, Lcom/reandroid/json/XMLTokener;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x1

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONArray;

    return-object p0
.end method

.method public static toJSONObject(Lcom/reandroid/json/XMLTokener;)Lcom/reandroid/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 261
    invoke-static {p0, v0, v1, v0}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public static toJSONObject(Lcom/reandroid/json/XMLTokener;Z)Lcom/reandroid/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 280
    invoke-static {p0, v0, v1, p1}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public static toJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 223
    new-instance v0, Lcom/reandroid/json/XMLTokener;

    invoke-direct {v0, p0}, Lcom/reandroid/json/XMLTokener;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p0}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public static toJSONObject(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 243
    new-instance v0, Lcom/reandroid/json/XMLTokener;

    invoke-direct {v0, p0}, Lcom/reandroid/json/XMLTokener;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1}, Lcom/reandroid/json/JSONML;->parse(Lcom/reandroid/json/XMLTokener;ZLcom/reandroid/json/JSONArray;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/json/JSONObject;

    return-object p0
.end method

.method public static toString(Lcom/reandroid/json/JSONArray;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 292
    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-static {v1}, Lcom/reandroid/json/XML;->noSpace(Ljava/lang/String;)V

    .line 294
    invoke-static {v1}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 296
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    .line 298
    invoke-virtual {p0, v2}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    .line 299
    instance-of v4, v3, Lcom/reandroid/json/JSONObject;

    if-eqz v4, :cond_2

    .line 301
    check-cast v3, Lcom/reandroid/json/JSONObject;

    .line 306
    invoke-virtual {v3}, Lcom/reandroid/json/JSONObject;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 307
    invoke-virtual {v3, v5}, Lcom/reandroid/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 308
    invoke-static {v5}, Lcom/reandroid/json/XML;->noSpace(Ljava/lang/String;)V

    if-eqz v6, :cond_0

    const/16 v7, 0x20

    .line 310
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 311
    invoke-static {v5}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    const-string v5, "=\""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x22

    .line 315
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    goto :goto_1

    :cond_2
    move v3, v2

    .line 324
    :goto_1
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v4

    if-lt v3, v4, :cond_3

    .line 326
    const-string p0, "/>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_3
    const/16 v5, 0x3e

    .line 329
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 331
    :cond_4
    invoke-virtual {p0, v3}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/2addr v3, v2

    if-eqz v6, :cond_8

    .line 334
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_5

    .line 335
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 336
    :cond_5
    instance-of v7, v6, Lcom/reandroid/json/JSONObject;

    if-eqz v7, :cond_6

    .line 337
    check-cast v6, Lcom/reandroid/json/JSONObject;

    invoke-static {v6}, Lcom/reandroid/json/JSONML;->toString(Lcom/reandroid/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 338
    :cond_6
    instance-of v7, v6, Lcom/reandroid/json/JSONArray;

    if-eqz v7, :cond_7

    .line 339
    check-cast v6, Lcom/reandroid/json/JSONArray;

    invoke-static {v6}, Lcom/reandroid/json/JSONML;->toString(Lcom/reandroid/json/JSONArray;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 341
    :cond_7
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    :goto_2
    if-lt v3, v4, :cond_4

    .line 345
    const-string p0, "</"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 350
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/json/JSONObject;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 364
    const-string v1, "tagName"

    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 366
    invoke-virtual {p0}, Lcom/reandroid/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 368
    :cond_0
    invoke-static {v2}, Lcom/reandroid/json/XML;->noSpace(Ljava/lang/String;)V

    .line 369
    invoke-static {v2}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x3c

    .line 370
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 371
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    invoke-virtual {p0}, Lcom/reandroid/json/JSONObject;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "childNodes"

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 377
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 378
    invoke-static {v4}, Lcom/reandroid/json/XML;->noSpace(Ljava/lang/String;)V

    .line 379
    invoke-virtual {p0, v4}, Lcom/reandroid/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1

    const/16 v6, 0x20

    .line 381
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 382
    invoke-static {v4}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    const-string v4, "=\""

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 385
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x22

    .line 386
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 393
    :cond_2
    invoke-virtual {p0, v5}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_3

    .line 395
    const-string p0, "/>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_3
    const/16 v1, 0x3e

    .line 398
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 399
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_8

    .line 401
    invoke-virtual {p0, v4}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 403
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_4

    .line 404
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/reandroid/json/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 405
    :cond_4
    instance-of v6, v5, Lcom/reandroid/json/JSONObject;

    if-eqz v6, :cond_5

    .line 406
    check-cast v5, Lcom/reandroid/json/JSONObject;

    invoke-static {v5}, Lcom/reandroid/json/JSONML;->toString(Lcom/reandroid/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 407
    :cond_5
    instance-of v6, v5, Lcom/reandroid/json/JSONArray;

    if-eqz v6, :cond_6

    .line 408
    check-cast v5, Lcom/reandroid/json/JSONArray;

    invoke-static {v5}, Lcom/reandroid/json/JSONML;->toString(Lcom/reandroid/json/JSONArray;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 410
    :cond_6
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 414
    :cond_8
    const-string p0, "</"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 419
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
