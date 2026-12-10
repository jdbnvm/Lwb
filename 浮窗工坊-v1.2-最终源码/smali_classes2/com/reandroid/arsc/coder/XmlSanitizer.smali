.class public Lcom/reandroid/arsc/coder/XmlSanitizer;
.super Ljava/lang/Object;
.source "XmlSanitizer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static escapeDecodedValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 42
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->shouldEscapeDecoded(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->shouldEscapeSpecial(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\\"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static escapeQuote(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->quoteWhitespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 22
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static escapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 36
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->shouldEscapeSpecial(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\\"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static isAlreadyEscaped(Ljava/lang/String;I)Z
    .locals 2

    .line 91
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-gt v0, p1, :cond_0

    return v1

    .line 95
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p1, 0x5c

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private static isBoolean(Ljava/lang/String;I)Z
    .locals 0

    .line 108
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 109
    const-string p1, "true"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "false"

    .line 110
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isNumber(C)Z
    .locals 1

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isQuotedWhiteSpace(Ljava/lang/String;I)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 152
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v1, p1, :cond_1

    return v0

    :cond_1
    sub-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    .line 157
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_2

    return v0

    .line 160
    :cond_2
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 p1, p1, 0x1

    .line 163
    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isWhiteSpace(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private static isSpecialCharacter(C)Z
    .locals 1

    const/16 v0, 0x23

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x40

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isWhiteSpace(C)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isWhiteSpace(Ljava/lang/String;I)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 169
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-gt v1, p1, :cond_1

    return v0

    .line 173
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 174
    array-length v1, p0

    sub-int/2addr v1, p1

    :goto_0
    if-ge p1, v1, :cond_3

    .line 176
    aget-char v3, p0, p1

    invoke-static {v3}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isWhiteSpace(C)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method private static looksDecoded(Ljava/lang/String;I)Z
    .locals 3

    .line 98
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-le v0, p1, :cond_1

    const/16 v2, 0xe

    if-gt v0, v2, :cond_1

    .line 102
    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/XmlSanitizer;->looksNumber(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isBoolean(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 105
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private static looksNumber(Ljava/lang/String;I)Z
    .locals 3

    .line 113
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 114
    invoke-static {v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isNumber(C)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    add-int/2addr p1, v2

    .line 118
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eq p1, v1, :cond_1

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_1

    .line 121
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 122
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isNumber(C)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static quoteWhitespace(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 54
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->shouldQuote(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 57
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static shouldEscapeDecoded(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 85
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 88
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->looksDecoded(Ljava/lang/String;I)Z

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method private static shouldEscapeSpecial(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 78
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isAlreadyEscaped(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 82
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->startsWithSpecialCharacter(Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private static shouldQuote(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 146
    :cond_0
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isWhiteSpace(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isQuotedWhiteSpace(Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static shouldUnEscape(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 67
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    .line 70
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5c

    if-eq v1, v2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 73
    invoke-static {p0, v1}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isAlreadyEscaped(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 74
    invoke-static {p0, v1}, Lcom/reandroid/arsc/coder/XmlSanitizer;->looksDecoded(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 75
    invoke-static {p0, v1}, Lcom/reandroid/arsc/coder/XmlSanitizer;->startsWithSpecialCharacter(Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    return v1

    :cond_2
    return v0
.end method

.method private static shouldUnQuote(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 137
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v2, :cond_1

    .line 140
    invoke-static {p0, v3}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isWhiteSpace(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0, v3}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isQuotedWhiteSpace(Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    return v3

    :cond_1
    return v0
.end method

.method private static startsWithSpecialCharacter(Ljava/lang/String;I)Z
    .locals 2

    .line 128
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, p1, 0x2

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 131
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->isSpecialCharacter(C)Z

    move-result p0

    return p0
.end method

.method public static unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 48
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->shouldUnEscape(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 49
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static unEscapeUnQuote(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    .line 26
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    .line 29
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    .line 31
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unQuoteWhitespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 33
    :cond_0
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public static unQuoteWhitespace(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 60
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->shouldUnQuote(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 63
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
