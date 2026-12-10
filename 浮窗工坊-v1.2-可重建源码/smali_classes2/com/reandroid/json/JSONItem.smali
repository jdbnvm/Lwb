.class public abstract Lcom/reandroid/json/JSONItem;
.super Ljava/lang/Object;
.source "JSONItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/json/JSONItem$Null;
    }
.end annotation


# static fields
.field private static final INDENT_FACTOR:I = 0x2

.field public static final MIME_BIN_BASE64:Ljava/lang/String; = "data:binary/octet-stream;base64,"

.field public static final NULL:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 290
    new-instance v0, Lcom/reandroid/json/JSONItem$Null;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/json/JSONItem$Null;-><init>(Lcom/reandroid/json/JSONItem$1;)V

    sput-object v0, Lcom/reandroid/json/JSONItem;->NULL:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static indent(Ljava/io/Writer;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    const/16 v1, 0x20

    .line 107
    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static isNull(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 267
    sget-object v0, Lcom/reandroid/json/JSONItem;->NULL:Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static numberToString(Ljava/lang/Number;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 183
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static quote(Ljava/lang/String;Ljava/io/Writer;)Ljava/io/Writer;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_9

    .line 124
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 133
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x22

    .line 135
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v0, :cond_8

    .line 138
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0xc

    if-eq v5, v6, :cond_7

    const/16 v6, 0xd

    if-eq v5, v6, :cond_6

    const/16 v6, 0x5c

    if-eq v5, v1, :cond_5

    const/16 v7, 0x2f

    if-eq v5, v7, :cond_3

    if-eq v5, v6, :cond_5

    packed-switch v5, :pswitch_data_0

    const/16 v4, 0x20

    if-lt v5, v4, :cond_2

    const/16 v4, 0x80

    if-lt v5, v4, :cond_0

    const/16 v4, 0xa0

    if-lt v5, v4, :cond_2

    :cond_0
    const/16 v4, 0x2000

    if-lt v5, v4, :cond_1

    const/16 v4, 0x2100

    if-lt v5, v4, :cond_2

    .line 174
    :cond_1
    invoke-virtual {p1, v5}, Ljava/io/Writer;->write(I)V

    goto :goto_1

    .line 169
    :cond_2
    const-string v4, "\\u"

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 170
    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    .line 171
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    rsub-int/lit8 v6, v6, 0x4

    const-string v7, "0000"

    invoke-virtual {p1, v7, v2, v6}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    .line 172
    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 158
    :pswitch_0
    const-string v4, "\\n"

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 155
    :pswitch_1
    const-string v4, "\\t"

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 152
    :pswitch_2
    const-string v4, "\\b"

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const/16 v7, 0x3c

    if-ne v4, v7, :cond_4

    .line 147
    invoke-virtual {p1, v6}, Ljava/io/Writer;->write(I)V

    .line 149
    :cond_4
    invoke-virtual {p1, v5}, Ljava/io/Writer;->write(I)V

    goto :goto_1

    .line 142
    :cond_5
    invoke-virtual {p1, v6}, Ljava/io/Writer;->write(I)V

    .line 143
    invoke-virtual {p1, v5}, Ljava/io/Writer;->write(I)V

    goto :goto_1

    .line 164
    :cond_6
    const-string v4, "\\r"

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 161
    :cond_7
    const-string v4, "\\f"

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    move v4, v5

    goto :goto_0

    .line 178
    :cond_8
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    return-object p1

    .line 125
    :cond_9
    const-string p0, "\"\""

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 112
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 113
    invoke-virtual {v0}, Ljava/io/StringWriter;->getBuffer()Ljava/lang/StringBuffer;

    move-result-object v1

    monitor-enter v1

    .line 115
    :try_start_0
    invoke-static {p0, v0}, Lcom/reandroid/json/JSONItem;->quote(Ljava/lang/String;Ljava/io/Writer;)Ljava/io/Writer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    monitor-exit v1

    return-object p0

    .line 118
    :catch_0
    const-string p0, ""

    monitor-exit v1

    return-object p0

    .line 120
    :goto_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public static testValidity(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 188
    instance-of v0, p0, Ljava/lang/Double;

    const-string v1, "JSON does not allow non-finite numbers."

    if-eqz v0, :cond_1

    .line 189
    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Double;->isNaN()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 190
    :cond_0
    new-instance p0, Lcom/reandroid/json/JSONException;

    invoke-direct {p0, v1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 193
    :cond_1
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_3

    .line 194
    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->isInfinite()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Float;->isNaN()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 195
    :cond_2
    new-instance p0, Lcom/reandroid/json/JSONException;

    invoke-direct {p0, v1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    return-void
.end method

.method public static valueToString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 208
    invoke-static {p0}, Lcom/reandroid/json/JSONWriter;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static wrap(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    if-nez p0, :cond_0

    .line 214
    :try_start_0
    sget-object p0, Lcom/reandroid/json/JSONItem;->NULL:Ljava/lang/Object;

    return-object p0

    .line 216
    :cond_0
    instance-of v0, p0, Lcom/reandroid/json/JSONObject;

    if-nez v0, :cond_6

    instance-of v0, p0, Lcom/reandroid/json/JSONArray;

    if-nez v0, :cond_6

    sget-object v0, Lcom/reandroid/json/JSONItem;->NULL:Ljava/lang/Object;

    .line 217
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    instance-of v0, p0, Lcom/reandroid/json/JSONString;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Byte;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Character;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Short;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Integer;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Float;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/math/BigInteger;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/math/BigDecimal;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/lang/Enum;

    if-nez v0, :cond_6

    .line 227
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_1

    .line 228
    check-cast p0, Ljava/util/Collection;

    .line 229
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/util/Collection;)V

    return-object v0

    .line 231
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 232
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/lang/Object;)V

    return-object v0

    .line 234
    :cond_2
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_3

    .line 235
    check-cast p0, Ljava/util/Map;

    .line 236
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/util/Map;)V

    return-object v0

    .line 238
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 240
    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    const-string v0, ""

    .line 241
    :goto_0
    const-string v1, "java."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "javax."

    .line 242
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 243
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 246
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/lang/Object;)V

    return-object v0

    .line 244
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static writeBase64(Ljava/io/Writer;[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 253
    const-string v1, "data:binary/octet-stream;base64,"

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 255
    :try_start_0
    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    .line 256
    invoke-virtual {v1, p1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    .line 257
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 261
    new-instance p1, Lcom/reandroid/json/JSONException;

    invoke-direct {p1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_0
    move-exception p0

    .line 259
    throw p0
.end method

.method static writeValue(Ljava/io/Writer;Ljava/lang/Object;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-static {p1}, Lcom/reandroid/json/JSONItem;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    const-string p1, "null"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 72
    :cond_0
    instance-of v0, p1, Lcom/reandroid/json/JSONString;

    if-eqz v0, :cond_2

    .line 75
    :try_start_0
    move-object p2, p1

    check-cast p2, Lcom/reandroid/json/JSONString;

    invoke-interface {p2}, Lcom/reandroid/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p2, :cond_1

    .line 79
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/json/JSONItem;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p0

    .line 77
    new-instance p1, Lcom/reandroid/json/JSONException;

    invoke-direct {p1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 80
    :cond_2
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_3

    .line 81
    check-cast p1, Ljava/lang/Number;

    invoke-static {p1}, Lcom/reandroid/json/JSONItem;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 82
    :cond_3
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_4

    .line 83
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 84
    :cond_4
    instance-of v0, p1, Ljava/lang/Enum;

    if-eqz v0, :cond_5

    .line 85
    check-cast p1, Ljava/lang/Enum;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/json/JSONItem;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 86
    :cond_5
    instance-of v0, p1, Lcom/reandroid/json/JSONObject;

    if-eqz v0, :cond_6

    .line 87
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p1, p0, p2, p3}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    return-void

    .line 88
    :cond_6
    instance-of v0, p1, Lcom/reandroid/json/JSONArray;

    if-eqz v0, :cond_7

    .line 89
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p1, p0, p2, p3}, Lcom/reandroid/json/JSONArray;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    return-void

    .line 90
    :cond_7
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_8

    .line 91
    check-cast p1, Ljava/util/Map;

    .line 92
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, p0, p2, p3}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    return-void

    .line 93
    :cond_8
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_9

    .line 94
    check-cast p1, Ljava/util/Collection;

    .line 95
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p0, p2, p3}, Lcom/reandroid/json/JSONArray;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    return-void

    .line 96
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, [B

    if-ne v0, v1, :cond_a

    .line 97
    check-cast p1, [B

    move-object p2, p1

    check-cast p2, [B

    invoke-static {p0, p1}, Lcom/reandroid/json/JSONItem;->writeBase64(Ljava/io/Writer;[B)V

    return-void

    .line 98
    :cond_a
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 99
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0, p2, p3}, Lcom/reandroid/json/JSONArray;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    return-void

    .line 101
    :cond_b
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/reandroid/json/JSONItem;->quote(Ljava/lang/String;Ljava/io/Writer;)Ljava/io/Writer;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 57
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONItem;->toString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public toString(I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 64
    invoke-virtual {v0}, Ljava/io/StringWriter;->getBuffer()Ljava/lang/StringBuffer;

    move-result-object v1

    monitor-enter v1

    const/4 v2, 0x0

    .line 65
    :try_start_0
    invoke-virtual {p0, v0, p1, v2}, Lcom/reandroid/json/JSONItem;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 66
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public write(Ljava/io/Writer;)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p0, p1, v0, v0}, Lcom/reandroid/json/JSONItem;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public abstract write(Ljava/io/Writer;II)Ljava/io/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation
.end method

.method public write(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 30
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONItem;->write(Ljava/io/File;I)V

    return-void
.end method

.method public write(Ljava/io/File;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 35
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 36
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 38
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 39
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/json/JSONItem;->write(Ljava/io/OutputStream;I)V

    .line 40
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method public write(Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 43
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONItem;->write(Ljava/io/OutputStream;I)V

    return-void
.end method

.method public write(Ljava/io/OutputStream;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    new-instance v0, Ljava/io/OutputStreamWriter;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    const/4 p1, 0x0

    .line 47
    invoke-virtual {p0, v0, p2, p1}, Lcom/reandroid/json/JSONItem;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    move-result-object p0

    .line 48
    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    .line 49
    invoke-virtual {p0}, Ljava/io/Writer;->close()V

    return-void
.end method
