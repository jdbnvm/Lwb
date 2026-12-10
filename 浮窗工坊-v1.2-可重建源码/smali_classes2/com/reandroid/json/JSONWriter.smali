.class public Lcom/reandroid/json/JSONWriter;
.super Ljava/lang/Object;
.source "JSONWriter.java"


# static fields
.field private static final DEFAULT_INDENT_FACTOR:I = 0x1

.field private static final MAX_DEPTH:I = 0xc8


# instance fields
.field private comma:Z

.field private indentFactor:I

.field protected mode:C

.field private final stack:[Lcom/reandroid/json/JSONObject;

.field private top:I

.field protected final writer:Ljava/lang/Appendable;


# direct methods
.method public constructor <init>(Ljava/lang/Appendable;)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    const/16 v1, 0x69

    .line 22
    iput-char v1, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    const/16 v1, 0xc8

    .line 23
    new-array v1, v1, [Lcom/reandroid/json/JSONObject;

    iput-object v1, p0, Lcom/reandroid/json/JSONWriter;->stack:[Lcom/reandroid/json/JSONObject;

    .line 24
    iput v0, p0, Lcom/reandroid/json/JSONWriter;->top:I

    .line 25
    iput-object p1, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    const/4 p1, 0x1

    .line 26
    iput p1, p0, Lcom/reandroid/json/JSONWriter;->indentFactor:I

    return-void
.end method

.method private append(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 43
    iget-char v0, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    const/16 v1, 0x61

    const/16 v2, 0x6f

    if-eq v0, v2, :cond_0

    if-eq v0, v1, :cond_0

    .line 59
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "Value out of sequence."

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 45
    :cond_0
    :try_start_0
    iget-boolean v3, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    if-eqz v3, :cond_1

    if-ne v0, v1, :cond_1

    .line 46
    iget-object v0, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    const/16 v1, 0x2c

    invoke-interface {v0, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 47
    invoke-direct {p0}, Lcom/reandroid/json/JSONWriter;->writeIndent()V

    .line 49
    :cond_1
    iget-object v0, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    invoke-interface {v0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    iget-char p1, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    if-ne p1, v2, :cond_2

    const/16 p1, 0x6b

    .line 54
    iput-char p1, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    :cond_2
    const/4 p1, 0x1

    .line 56
    iput-boolean p1, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    return-object p0

    :catch_0
    move-exception p0

    .line 51
    new-instance p1, Lcom/reandroid/json/JSONException;

    invoke-direct {p1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 41
    :cond_3
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "Null pointer"

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private end(CC)Lcom/reandroid/json/JSONWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 75
    iget-char v0, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    if-eq v0, p1, :cond_1

    .line 76
    new-instance p0, Lcom/reandroid/json/JSONException;

    const/16 p2, 0x61

    if-ne p1, p2, :cond_0

    const-string p1, "Misplaced endArray."

    goto :goto_0

    :cond_0
    const-string p1, "Misplaced endObject."

    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 80
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONWriter;->pop(C)V

    .line 82
    :try_start_0
    invoke-direct {p0}, Lcom/reandroid/json/JSONWriter;->writeIndent()V

    .line 83
    iget-object p1, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    invoke-interface {p1, p2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 87
    iput-boolean p1, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    return-object p0

    :catch_0
    move-exception p0

    .line 85
    new-instance p1, Lcom/reandroid/json/JSONException;

    invoke-direct {p1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private pop(C)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 141
    iget v0, p0, Lcom/reandroid/json/JSONWriter;->top:I

    const-string v1, "Nesting error."

    if-lez v0, :cond_4

    .line 144
    iget-object v2, p0, Lcom/reandroid/json/JSONWriter;->stack:[Lcom/reandroid/json/JSONObject;

    add-int/lit8 v3, v0, -0x1

    aget-object v3, v2, v3

    const/16 v4, 0x61

    const/16 v5, 0x6b

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    if-ne v3, p1, :cond_3

    add-int/lit8 p1, v0, -0x1

    .line 148
    iput p1, p0, Lcom/reandroid/json/JSONWriter;->top:I

    if-nez p1, :cond_1

    const/16 v4, 0x64

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, -0x2

    .line 149
    aget-object p1, v2, v0

    if-eqz p1, :cond_2

    move v4, v5

    :cond_2
    :goto_1
    iput-char v4, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    return-void

    .line 146
    :cond_3
    new-instance p0, Lcom/reandroid/json/JSONException;

    invoke-direct {p0, v1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 142
    :cond_4
    new-instance p0, Lcom/reandroid/json/JSONException;

    invoke-direct {p0, v1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private push(Lcom/reandroid/json/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 157
    iget v0, p0, Lcom/reandroid/json/JSONWriter;->top:I

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_1

    .line 160
    iget-object v1, p0, Lcom/reandroid/json/JSONWriter;->stack:[Lcom/reandroid/json/JSONObject;

    aput-object p1, v1, v0

    if-nez p1, :cond_0

    const/16 p1, 0x61

    goto :goto_0

    :cond_0
    const/16 p1, 0x6b

    .line 161
    :goto_0
    iput-char p1, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    add-int/lit8 v0, v0, 0x1

    .line 162
    iput v0, p0, Lcom/reandroid/json/JSONWriter;->top:I

    return-void

    .line 158
    :cond_1
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "Nesting too deep."

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static valueToString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_8

    const/4 v0, 0x0

    .line 220
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 223
    instance-of v0, p0, Lcom/reandroid/json/JSONString;

    if-eqz v0, :cond_1

    .line 226
    :try_start_0
    check-cast p0, Lcom/reandroid/json/JSONString;

    invoke-interface {p0}, Lcom/reandroid/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    return-object p0

    .line 233
    :cond_0
    new-instance v0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad value from toJSONString: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception p0

    .line 228
    new-instance v0, Lcom/reandroid/json/JSONException;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 235
    :cond_1
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_2

    .line 236
    check-cast p0, Ljava/lang/Number;

    invoke-static {p0}, Lcom/reandroid/json/JSONItem;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 238
    :cond_2
    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_7

    instance-of v0, p0, Lcom/reandroid/json/JSONObject;

    if-nez v0, :cond_7

    instance-of v0, p0, Lcom/reandroid/json/JSONArray;

    if-nez v0, :cond_7

    .line 242
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_3

    .line 243
    check-cast p0, Ljava/util/Map;

    .line 244
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lcom/reandroid/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 246
    :cond_3
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_4

    .line 247
    check-cast p0, Ljava/util/Collection;

    .line 248
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Lcom/reandroid/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 250
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 251
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/reandroid/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 253
    :cond_5
    instance-of v0, p0, Ljava/lang/Enum;

    if-eqz v0, :cond_6

    .line 254
    check-cast p0, Ljava/lang/Enum;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 256
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 240
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 221
    :cond_8
    const-string p0, "null"

    return-object p0
.end method

.method private writeIndent()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 204
    iget v0, p0, Lcom/reandroid/json/JSONWriter;->indentFactor:I

    if-ltz v0, :cond_0

    iget-char v0, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    const/16 v1, 0x69

    if-eq v0, v1, :cond_0

    .line 208
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    const/16 v1, 0xa

    .line 209
    invoke-interface {v0, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 210
    iget v1, p0, Lcom/reandroid/json/JSONWriter;->top:I

    iget p0, p0, Lcom/reandroid/json/JSONWriter;->indentFactor:I

    mul-int/2addr v1, p0

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v1, :cond_0

    const/16 v2, 0x20

    .line 212
    invoke-interface {v0, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 215
    new-instance v0, Lcom/reandroid/json/JSONException;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    return-void
.end method


# virtual methods
.method public array()Lcom/reandroid/json/JSONWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lcom/reandroid/json/JSONWriter;->writeIndent()V

    .line 64
    iget-char v0, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    const/16 v1, 0x69

    if-eq v0, v1, :cond_0

    const/16 v1, 0x6f

    if-eq v0, v1, :cond_0

    const/16 v1, 0x61

    if-eq v0, v1, :cond_0

    .line 71
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string v0, "Misplaced array."

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONWriter;->push(Lcom/reandroid/json/JSONObject;)V

    .line 66
    const-string v0, "["

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONWriter;->append(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    const/4 v0, 0x0

    .line 67
    iput-boolean v0, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    .line 68
    invoke-direct {p0}, Lcom/reandroid/json/JSONWriter;->writeIndent()V

    return-object p0
.end method

.method public endArray()Lcom/reandroid/json/JSONWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/16 v0, 0x61

    const/16 v1, 0x5d

    .line 92
    invoke-direct {p0, v0, v1}, Lcom/reandroid/json/JSONWriter;->end(CC)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0
.end method

.method public endObject()Lcom/reandroid/json/JSONWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/16 v0, 0x6b

    const/16 v1, 0x7d

    .line 96
    invoke-direct {p0, v0, v1}, Lcom/reandroid/json/JSONWriter;->end(CC)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0
.end method

.method public key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const-string v0, "Duplicate key \""

    if-eqz p1, :cond_3

    .line 103
    iget-char v1, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    const/16 v2, 0x6b

    if-ne v1, v2, :cond_2

    .line 105
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/json/JSONWriter;->stack:[Lcom/reandroid/json/JSONObject;

    iget v2, p0, Lcom/reandroid/json/JSONWriter;->top:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-object v1, v1, v2

    .line 107
    invoke-virtual {v1, p1}, Lcom/reandroid/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 110
    invoke-virtual {v1, p1, v3}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 111
    iget-boolean v0, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    if-eqz v0, :cond_0

    .line 112
    iget-object v0, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    const/16 v1, 0x2c

    invoke-interface {v0, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 113
    invoke-direct {p0}, Lcom/reandroid/json/JSONWriter;->writeIndent()V

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    invoke-static {p1}, Lcom/reandroid/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 116
    iget-object p1, p0, Lcom/reandroid/json/JSONWriter;->writer:Ljava/lang/Appendable;

    const/16 v0, 0x3a

    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    const/4 p1, 0x0

    .line 117
    iput-boolean p1, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    const/16 p1, 0x6f

    .line 118
    iput-char p1, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    return-object p0

    .line 108
    :cond_1
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 121
    new-instance p1, Lcom/reandroid/json/JSONException;

    invoke-direct {p1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 124
    :cond_2
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "Misplaced key."

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 101
    :cond_3
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "Null key."

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public object()Lcom/reandroid/json/JSONWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 127
    iget-char v0, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    const/16 v1, 0x69

    const/16 v2, 0x6f

    if-ne v0, v1, :cond_0

    .line 128
    iput-char v2, p0, Lcom/reandroid/json/JSONWriter;->mode:C

    move v0, v2

    :cond_0
    if-eq v0, v2, :cond_1

    const/16 v1, 0x61

    if-eq v0, v1, :cond_1

    .line 137
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string v0, "Misplaced object."

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 131
    :cond_1
    const-string v0, "{"

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONWriter;->append(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    .line 132
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONWriter;->push(Lcom/reandroid/json/JSONObject;)V

    const/4 v0, 0x0

    .line 133
    iput-boolean v0, p0, Lcom/reandroid/json/JSONWriter;->comma:Z

    .line 134
    invoke-direct {p0}, Lcom/reandroid/json/JSONWriter;->writeIndent()V

    return-object p0
.end method

.method public setIndentFactor(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/reandroid/json/JSONWriter;->indentFactor:I

    return-void
.end method

.method public value(D)Lcom/reandroid/json/JSONWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 169
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0
.end method

.method public value(J)Lcom/reandroid/json/JSONWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 173
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONWriter;->append(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0
.end method

.method public value(Lcom/reandroid/json/JSONArray;)Lcom/reandroid/json/JSONWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 185
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    .line 186
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 188
    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 190
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    return-object p0
.end method

.method public value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    .line 195
    invoke-virtual {p1}, Lcom/reandroid/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 196
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 197
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 198
    invoke-virtual {v0, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v3

    invoke-virtual {p1, v2}, Lcom/reandroid/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-object p0
.end method

.method public value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 176
    instance-of v0, p1, Lcom/reandroid/json/JSONArray;

    if-eqz v0, :cond_0

    .line 177
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONArray;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0

    .line 179
    :cond_0
    instance-of v0, p1, Lcom/reandroid/json/JSONObject;

    if-eqz v0, :cond_1

    .line 180
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0

    .line 182
    :cond_1
    invoke-static {p1}, Lcom/reandroid/json/JSONWriter;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONWriter;->append(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0
.end method

.method public value(Z)Lcom/reandroid/json/JSONWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 165
    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONWriter;->append(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    return-object p0
.end method
