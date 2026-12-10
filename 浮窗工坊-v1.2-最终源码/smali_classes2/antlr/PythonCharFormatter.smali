.class public Lantlr/PythonCharFormatter;
.super Ljava/lang/Object;
.source "PythonCharFormatter.java"

# interfaces
.implements Lantlr/CharFormatter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public _escapeChar(IZ)Ljava/lang/String;
    .locals 1

    const/16 p0, 0x9

    if-eq p1, p0, :cond_b

    const/16 p0, 0xa

    if-eq p1, p0, :cond_a

    const/16 p0, 0xd

    if-eq p1, p0, :cond_9

    const/16 p0, 0x22

    if-eq p1, p0, :cond_7

    const/16 p0, 0x27

    if-eq p1, p0, :cond_5

    const/16 p0, 0x5c

    if-eq p1, p0, :cond_4

    const/16 p0, 0x20

    if-lt p1, p0, :cond_0

    const/16 p0, 0x7e

    if-gt p1, p0, :cond_0

    int-to-char p0, p1

    .line 49
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 p0, 0x10

    if-ltz p1, :cond_1

    const/16 p2, 0xf

    if-gt p1, p2, :cond_1

    .line 36
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "\\u000"

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p0}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-gt p0, p1, :cond_2

    const/16 p2, 0xff

    if-gt p1, p2, :cond_2

    .line 39
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "\\u00"

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p0}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 p2, 0x100

    if-gt p2, p1, :cond_3

    const/16 p2, 0xfff

    if-gt p1, p2, :cond_3

    .line 42
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "\\u0"

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p0}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 45
    :cond_3
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "\\u"

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p0}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 28
    :cond_4
    const-string p0, "\\\\"

    return-object p0

    :cond_5
    if-eqz p2, :cond_6

    .line 30
    const-string p0, "\\\'"

    return-object p0

    :cond_6
    const-string p0, "\'"

    return-object p0

    :cond_7
    if-eqz p2, :cond_8

    .line 32
    const-string p0, "\""

    return-object p0

    :cond_8
    const-string p0, "\\\""

    return-object p0

    .line 26
    :cond_9
    const-string p0, "\\r"

    return-object p0

    .line 22
    :cond_a
    const-string p0, "\\n"

    return-object p0

    .line 24
    :cond_b
    const-string p0, "\\t"

    return-object p0
.end method

.method public escapeChar(IZ)Ljava/lang/String;
    .locals 0

    .line 12
    invoke-virtual {p0, p1, p2}, Lantlr/PythonCharFormatter;->_escapeChar(IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public escapeString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 55
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 56
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 57
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p0, v3, v1}, Lantlr/PythonCharFormatter;->escapeChar(IZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public literalChar(I)Ljava/lang/String;
    .locals 3

    .line 63
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lantlr/PythonCharFormatter;->escapeChar(IZ)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public literalString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 67
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lantlr/PythonCharFormatter;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
