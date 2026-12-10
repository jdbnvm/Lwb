.class public Lcom/reandroid/json/JSONTokener;
.super Ljava/lang/Object;
.source "JSONTokener.java"


# instance fields
.field private character:J

.field private characterPreviousLine:J

.field private eof:Z

.field private index:J

.field private line:J

.field private previous:C

.field private final reader:Ljava/io/Reader;

.field private usePrevious:Z


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 45
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/io/Reader;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p1}, Ljava/io/Reader;->markSupported()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    const/4 p1, 0x0

    .line 36
    iput-boolean p1, p0, Lcom/reandroid/json/JSONTokener;->eof:Z

    .line 37
    iput-boolean p1, p0, Lcom/reandroid/json/JSONTokener;->usePrevious:Z

    .line 38
    iput-char p1, p0, Lcom/reandroid/json/JSONTokener;->previous:C

    const-wide/16 v0, 0x0

    .line 39
    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    const-wide/16 v2, 0x1

    .line 40
    iput-wide v2, p0, Lcom/reandroid/json/JSONTokener;->character:J

    .line 41
    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->characterPreviousLine:J

    .line 42
    iput-wide v2, p0, Lcom/reandroid/json/JSONTokener;->line:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 48
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/io/Reader;)V

    return-void
.end method

.method private decrementIndexes()V
    .locals 6

    .line 60
    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    .line 61
    iget-char v0, p0, Lcom/reandroid/json/JSONTokener;->previous:C

    const/16 v1, 0xd

    if-eq v0, v1, :cond_1

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    .line 64
    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->character:J

    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-lez v4, :cond_0

    sub-long/2addr v0, v2

    .line 65
    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->character:J

    :cond_0
    return-void

    .line 62
    :cond_1
    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->line:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->line:J

    .line 63
    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->characterPreviousLine:J

    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->character:J

    return-void
.end method

.method public static dehexchar(C)I
    .locals 2

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v1, 0x39

    if-gt p0, v1, :cond_0

    sub-int/2addr p0, v0

    return p0

    :cond_0
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    const/16 v0, 0x46

    if-gt p0, v0, :cond_1

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_1
    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private incrementIndexes(I)V
    .locals 6

    if-lez p1, :cond_3

    .line 129
    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    const-wide/16 v0, 0x0

    const/16 v4, 0xd

    if-ne p1, v4, :cond_0

    .line 131
    iget-wide v4, p0, Lcom/reandroid/json/JSONTokener;->line:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/reandroid/json/JSONTokener;->line:J

    .line 132
    iget-wide v2, p0, Lcom/reandroid/json/JSONTokener;->character:J

    iput-wide v2, p0, Lcom/reandroid/json/JSONTokener;->characterPreviousLine:J

    .line 133
    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->character:J

    return-void

    :cond_0
    const/16 v5, 0xa

    if-ne p1, v5, :cond_2

    .line 135
    iget-char p1, p0, Lcom/reandroid/json/JSONTokener;->previous:C

    if-eq p1, v4, :cond_1

    .line 136
    iget-wide v4, p0, Lcom/reandroid/json/JSONTokener;->line:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/reandroid/json/JSONTokener;->line:J

    .line 137
    iget-wide v2, p0, Lcom/reandroid/json/JSONTokener;->character:J

    iput-wide v2, p0, Lcom/reandroid/json/JSONTokener;->characterPreviousLine:J

    .line 139
    :cond_1
    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->character:J

    return-void

    .line 141
    :cond_2
    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->character:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->character:J

    :cond_3
    return-void
.end method


# virtual methods
.method public back()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 51
    iget-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->usePrevious:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 54
    invoke-direct {p0}, Lcom/reandroid/json/JSONTokener;->decrementIndexes()V

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->usePrevious:Z

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->eof:Z

    return-void

    .line 52
    :cond_0
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string v0, "Stepping back two steps is not supported"

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public end()Z
    .locals 1

    .line 83
    iget-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->eof:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/reandroid/json/JSONTokener;->usePrevious:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public more()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 86
    iget-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->usePrevious:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 90
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    invoke-virtual {v0, v1}, Ljava/io/Reader;->mark(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 96
    :try_start_1
    iget-object v0, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    if-gtz v0, :cond_1

    .line 97
    iput-boolean v1, p0, Lcom/reandroid/json/JSONTokener;->eof:Z

    const/4 p0, 0x0

    return p0

    .line 100
    :cond_1
    iget-object p0, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    invoke-virtual {p0}, Ljava/io/Reader;->reset()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return v1

    :catch_0
    move-exception p0

    .line 102
    new-instance v0, Lcom/reandroid/json/JSONException;

    const-string v1, "Unable to read the next character from the stream"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    .line 92
    new-instance v0, Lcom/reandroid/json/JSONException;

    const-string v1, "Unable to preserve stream position"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public next()C
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 108
    iget-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->usePrevious:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 109
    iput-boolean v1, p0, Lcom/reandroid/json/JSONTokener;->usePrevious:Z

    .line 110
    iget-char v0, p0, Lcom/reandroid/json/JSONTokener;->previous:C

    goto :goto_0

    .line 113
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-gtz v0, :cond_1

    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->eof:Z

    return v1

    .line 122
    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONTokener;->incrementIndexes(I)V

    int-to-char v0, v0

    .line 123
    iput-char v0, p0, Lcom/reandroid/json/JSONTokener;->previous:C

    return v0

    :catch_0
    move-exception p0

    .line 115
    new-instance v0, Lcom/reandroid/json/JSONException;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public next(C)C
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v0

    if-eq v0, p1, :cond_1

    .line 149
    const-string v1, "Expected \'"

    if-lez v0, :cond_0

    .line 150
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\' and instead saw \'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 153
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' and instead saw \'\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_1
    return v0
.end method

.method public next(I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 159
    const-string p0, ""

    return-object p0

    .line 162
    :cond_0
    new-array v0, p1, [C

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v2

    aput-char v2, v0, v1

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->end()Z

    move-result v2

    if-nez v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 168
    :cond_1
    const-string p1, "Substring bounds error"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 172
    :cond_2
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public nextClean()C
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 176
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v0

    if-eqz v0, :cond_1

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    :cond_1
    return v0
.end method

.method public nextString(C)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 186
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v1

    if-eqz v1, :cond_9

    const/16 v2, 0xa

    if-eq v1, v2, :cond_9

    const/16 v3, 0xd

    if-eq v1, v3, :cond_9

    const/16 v4, 0x5c

    if-eq v1, v4, :cond_1

    if-ne v1, p1, :cond_0

    .line 229
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 231
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 193
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v1

    const/16 v5, 0x22

    if-eq v1, v5, :cond_8

    const/16 v5, 0x27

    if-eq v1, v5, :cond_8

    const/16 v5, 0x2f

    if-eq v1, v5, :cond_8

    if-eq v1, v4, :cond_8

    const/16 v4, 0x62

    if-eq v1, v4, :cond_7

    const/16 v4, 0x66

    if-eq v1, v4, :cond_6

    const/16 v4, 0x6e

    if-eq v1, v4, :cond_5

    const/16 v2, 0x72

    if-eq v1, v2, :cond_4

    const/16 v2, 0x74

    if-eq v1, v2, :cond_3

    const/16 v2, 0x75

    .line 194
    const-string v3, "Illegal escape."

    if-ne v1, v2, :cond_2

    const/4 v1, 0x4

    .line 212
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONTokener;->next(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 214
    invoke-virtual {p0, v3, p1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 224
    :cond_2
    invoke-virtual {p0, v3}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_3
    const/16 v1, 0x9

    .line 199
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 208
    :cond_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 202
    :cond_5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    const/16 v1, 0xc

    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_7
    const/16 v1, 0x8

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 221
    :cond_8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 191
    :cond_9
    const-string p1, "Unterminated string"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public nextTo(C)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 238
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v1

    if-eq v1, p1, :cond_0

    if-eqz v1, :cond_0

    const/16 v2, 0xa

    if-eq v1, v2, :cond_0

    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 243
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public nextTo(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 252
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v1

    .line 253
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_0

    if-eqz v1, :cond_0

    const/16 v2, 0xa

    if-eq v1, v2, :cond_0

    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 260
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 256
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 258
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public nextValue()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->nextClean()C

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_5

    const/16 v1, 0x27

    if-eq v0, v1, :cond_5

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_4

    const/16 v1, 0x7b

    if-eq v0, v1, :cond_3

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    const/16 v2, 0x20

    if-lt v0, v2, :cond_0

    .line 294
    const-string v2, ",:]}/\\\"[{;=#"

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_0

    .line 295
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 296
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v0

    goto :goto_0

    .line 298
    :cond_0
    iget-boolean v0, p0, Lcom/reandroid/json/JSONTokener;->eof:Z

    if-nez v0, :cond_1

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 302
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 303
    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 306
    invoke-static {v0}, Lcom/reandroid/json/JSONObject;->stringToValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 304
    :cond_2
    const-string v0, "Missing value"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    .line 277
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 278
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONObject;-><init>(Lcom/reandroid/json/JSONTokener;)V

    return-object v0

    .line 280
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    .line 281
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONArray;-><init>(Lcom/reandroid/json/JSONTokener;)V

    return-object v0

    .line 270
    :cond_5
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONTokener;->nextString(C)Ljava/lang/String;

    move-result-object p0

    .line 271
    invoke-static {p0}, Lcom/reandroid/json/JsonUtil;->parseBase64(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_6

    return-object p0

    :cond_6
    return-object v0
.end method

.method public skipTo(C)C
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    .line 311
    :try_start_0
    iget-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    .line 312
    iget-wide v2, p0, Lcom/reandroid/json/JSONTokener;->character:J

    .line 313
    iget-wide v4, p0, Lcom/reandroid/json/JSONTokener;->line:J

    .line 314
    iget-object v6, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    const v7, 0xf4240

    invoke-virtual {v6, v7}, Ljava/io/Reader;->mark(I)V

    .line 316
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->next()C

    move-result v6

    if-nez v6, :cond_1

    .line 321
    iget-object p1, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    invoke-virtual {p1}, Ljava/io/Reader;->reset()V

    .line 322
    iput-wide v0, p0, Lcom/reandroid/json/JSONTokener;->index:J

    .line 323
    iput-wide v2, p0, Lcom/reandroid/json/JSONTokener;->character:J

    .line 324
    iput-wide v4, p0, Lcom/reandroid/json/JSONTokener;->line:J

    const/4 p0, 0x0

    return p0

    :cond_1
    if-ne v6, p1, :cond_0

    .line 328
    iget-object p1, p0, Lcom/reandroid/json/JSONTokener;->reader:Ljava/io/Reader;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/io/Reader;->mark(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 332
    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->back()V

    return v6

    :catch_0
    move-exception p0

    .line 330
    new-instance p1, Lcom/reandroid/json/JSONException;

    invoke-direct {p1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;
    .locals 2

    .line 337
    new-instance v0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public syntaxError(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;
    .locals 2

    .line 341
    new-instance v0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/json/JSONTokener;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p2}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " at "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/reandroid/json/JSONTokener;->index:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " [character "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/reandroid/json/JSONTokener;->character:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " line "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/reandroid/json/JSONTokener;->line:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
