.class public Lcom/reandroid/dex/key/StringKey;
.super Ljava/lang/Object;
.source "StringKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# static fields
.field public static final EMPTY:Lcom/reandroid/dex/key/StringKey;


# instance fields
.field private final text:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 322
    new-instance v0, Lcom/reandroid/dex/key/StringKey;

    sget-object v1, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/StringKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/StringKey;->EMPTY:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/reandroid/dex/key/StringKey;->text:Ljava/lang/String;

    return-void
.end method

.method public static create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 130
    sget-object p0, Lcom/reandroid/dex/key/StringKey;->EMPTY:Lcom/reandroid/dex/key/StringKey;

    return-object p0

    .line 132
    :cond_1
    new-instance v0, Lcom/reandroid/dex/key/StringKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/StringKey;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static decodeEscapedString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 204
    invoke-static {p0, v0}, Lcom/reandroid/dex/key/StringKey;->decodeEscapedString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decodeEscapedString(Ljava/lang/String;I)Ljava/lang/String;
    .locals 8

    .line 208
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, p1

    move v4, v2

    :goto_0
    if-ge v3, v0, :cond_6

    .line 211
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    if-nez v1, :cond_0

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v4, v3, -0x1

    .line 215
    invoke-virtual {v1, p0, p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_0
    const/16 v4, 0x75

    if-ne v5, v4, :cond_2

    add-int/lit8 v4, v3, 0x1

    .line 218
    invoke-static {p0, v4}, Lcom/reandroid/dex/key/StringKey;->decodeNextHex(Ljava/lang/String;I)Ljava/lang/Character;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 220
    invoke-virtual {v4}, Ljava/lang/Character;->charValue()C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x4

    goto :goto_1

    .line 223
    :cond_1
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 226
    :cond_2
    invoke-static {v5}, Lcom/reandroid/dex/key/StringKey;->getEscaped(C)C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    move v4, v2

    goto :goto_2

    :cond_3
    const/16 v7, 0x5c

    if-ne v5, v7, :cond_4

    move v4, v6

    goto :goto_2

    :cond_4
    if-eqz v1, :cond_5

    .line 232
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    :goto_2
    add-int/2addr v3, v6

    goto :goto_0

    :cond_6
    if-nez v1, :cond_7

    return-object p0

    .line 238
    :cond_7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static decodeNextHex(Ljava/lang/String;I)Ljava/lang/Character;
    .locals 5

    .line 259
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, p1, 0x4

    const/4 v2, 0x0

    if-le v1, v0, :cond_0

    return-object v2

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ge p1, v1, :cond_2

    .line 266
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    return-object v2

    :cond_1
    shl-int/lit8 v0, v0, 0x4

    or-int/2addr v0, v3

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    int-to-char p0, v0

    .line 273
    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    return-object p0
.end method

.method private static encodeSimpleName(C)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    .line 186
    const-string v0, "\\u"

    const/4 v1, 0x4

    invoke-static {v0, p0, v1}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v0, 0xa

    if-ne p0, v0, :cond_1

    .line 188
    const-string p0, "\\n"

    return-object p0

    :cond_1
    const/16 v0, 0xd

    if-ne p0, v0, :cond_2

    .line 190
    const-string p0, "\\r"

    return-object p0

    :cond_2
    const/16 v0, 0x9

    if-ne p0, v0, :cond_3

    .line 192
    const-string p0, "\\t"

    return-object p0

    :cond_3
    const/16 v0, 0x8

    if-ne p0, v0, :cond_4

    .line 194
    const-string p0, "\\b"

    return-object p0

    :cond_4
    const/16 v0, 0xc

    if-ne p0, v0, :cond_5

    .line 196
    const-string p0, "\\f"

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public static encodeSimpleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 164
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    .line 166
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 167
    invoke-static {v4}, Lcom/reandroid/dex/key/StringKey;->encodeSimpleName(C)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    if-nez v1, :cond_0

    .line 170
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 171
    invoke-virtual {v1, p0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 173
    :cond_0
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    .line 175
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-nez v1, :cond_4

    return-object p0

    .line 181
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getEscaped(C)C
    .locals 1

    const/16 v0, 0x6e

    if-ne p0, v0, :cond_0

    const/16 p0, 0xa

    return p0

    :cond_0
    const/16 v0, 0x62

    if-ne p0, v0, :cond_1

    const/16 p0, 0x8

    return p0

    :cond_1
    const/16 v0, 0x66

    if-ne p0, v0, :cond_2

    const/16 p0, 0xc

    return p0

    :cond_2
    const/16 v0, 0x72

    if-ne p0, v0, :cond_3

    const/16 p0, 0xd

    return p0

    :cond_3
    const/16 v0, 0x74

    if-ne p0, v0, :cond_4

    const/16 p0, 0x9

    :cond_4
    return p0
.end method

.method private static isInvalidSimpleName(C)Z
    .locals 1

    const/16 v0, 0x28

    if-eq p0, v0, :cond_0

    const/16 v0, 0x29

    if-eq p0, v0, :cond_0

    const/16 v0, 0x5b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x5d

    if-eq p0, v0, :cond_0

    const/16 v0, 0x7b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x7d

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x5c

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x25

    if-eq p0, v0, :cond_0

    const/16 v0, 0x7c

    if-eq p0, v0, :cond_0

    const/16 v0, 0x5e

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static parseQuotedString(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 135
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    .line 138
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p0

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    const/16 v2, 0x22

    if-eq v1, v2, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x1

    .line 144
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 145
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->readEscapedString(C)Ljava/lang/String;

    move-result-object v3

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v4

    if-ne v4, v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne p0, v2, :cond_1

    .line 152
    invoke-static {v3}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    :catch_0
    :cond_1
    return-object v0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/16 v0, 0x22

    .line 156
    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 157
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readEscapedString(C)Ljava/lang/String;

    move-result-object v1

    .line 158
    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 159
    invoke-static {v1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public static readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readSimpleNameIgnoreWhitespaces()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public static readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;C)Lcom/reandroid/dex/key/StringKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 277
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->readEscapedString(C)Ljava/lang/String;

    move-result-object v1

    .line 278
    invoke-static {p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/4 p1, -0x1

    .line 279
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 280
    invoke-static {v1}, Lcom/reandroid/dex/key/StringKey;->validateSimpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    .line 285
    invoke-static {v1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    .line 282
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 283
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method private static validateSimpleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 292
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 294
    const-string p0, "Invalid name"

    return-object p0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 297
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 298
    invoke-static {v2}, Lcom/reandroid/dex/key/StringKey;->isInvalidSimpleName(C)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 299
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid name character \'"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 76
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x22

    .line 79
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/reandroid/dex/common/DexUtils;->encodeString(Ljava/lang/Appendable;Ljava/lang/String;)Z

    move-result v1

    .line 81
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    if-eqz p2, :cond_1

    if-eqz v1, :cond_1

    .line 82
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->isCommentUnicodeStrings()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    .line 84
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0xfa

    if-le p2, v0, :cond_0

    const/4 p2, 0x0

    .line 85
    invoke-virtual {p0, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 87
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public appendSimpleName(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getAsSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->asObject()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public asObject()Ljava/lang/String;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 99
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/StringKey;

    if-nez v0, :cond_1

    .line 100
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 102
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/StringKey;

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 65
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 63
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 110
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/StringKey;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 113
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/StringKey;

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getAsSimpleName()Ljava/lang/String;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->encodeSimpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getEncodedString()Ljava/lang/String;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->encodeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getQuoted()Ljava/lang/String;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->quoteString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/dex/key/StringKey;->text:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 69
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p2

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getQuoted()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
