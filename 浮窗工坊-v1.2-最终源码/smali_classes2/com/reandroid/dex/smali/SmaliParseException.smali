.class public Lcom/reandroid/dex/smali/SmaliParseException;
.super Ljava/io/IOException;
.source "SmaliParseException.java"


# instance fields
.field private final reader:Lcom/reandroid/dex/smali/SmaliReader;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 28
    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliParseException;->reader:Lcom/reandroid/dex/smali/SmaliReader;

    return-void
.end method

.method public static expect(Lcom/reandroid/dex/smali/SmaliReader;CC)C
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v0

    if-eq v0, p1, :cond_0

    if-eq v0, p2, :cond_0

    const/4 v0, -0x1

    .line 88
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    goto :goto_0

    :cond_0
    return v0

    .line 90
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expecting \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', or \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 91
    new-instance p2, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-direct {p2, p1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 92
    invoke-static {p2}, Lcom/reandroid/dex/smali/SmaliParseException;->sanitizeStackTrace(Ljava/lang/Exception;)V

    .line 93
    throw p2
.end method

.method public static expect(Lcom/reandroid/dex/smali/SmaliReader;C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipIfChar(C)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 77
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expecting \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 78
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 79
    invoke-static {v0}, Lcom/reandroid/dex/smali/SmaliParseException;->sanitizeStackTrace(Ljava/lang/Exception;)V

    .line 80
    throw v0
.end method

.method public static expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 49
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;Z)V

    return-void
.end method

.method public static expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    .line 55
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_1

    .line 60
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v3

    if-ne v3, p1, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    if-nez v1, :cond_3

    return-void

    .line 67
    :cond_3
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expecting \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliDirective;->toString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 69
    new-instance p2, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-direct {p2, p1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 70
    invoke-static {p2}, Lcom/reandroid/dex/smali/SmaliParseException;->sanitizeStackTrace(Ljava/lang/Exception;)V

    .line 71
    throw p2
.end method

.method private static remove(Ljava/lang/StackTraceElement;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 120
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object p0

    .line 121
    const-class v0, Lcom/reandroid/dex/smali/SmaliParseException;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static sanitizeStackTrace(Ljava/lang/Exception;)V
    .locals 6

    .line 96
    invoke-virtual {p0}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 98
    :goto_0
    array-length v4, v0

    if-ge v2, v4, :cond_1

    .line 99
    aget-object v4, v0, v2

    .line 100
    invoke-static {v4}, Lcom/reandroid/dex/smali/SmaliParseException;->remove(Ljava/lang/StackTraceElement;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    .line 101
    aput-object v4, v0, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 106
    :cond_1
    new-array v2, v3, [Ljava/lang/StackTraceElement;

    .line 108
    array-length v3, v0

    move v4, v1

    :goto_2
    if-ge v1, v3, :cond_3

    aget-object v5, v0, v1

    if-eqz v5, :cond_2

    .line 110
    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 114
    :cond_3
    invoke-virtual {p0, v2}, Ljava/lang/Exception;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 2

    .line 33
    invoke-super {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 34
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliParseException;->reader:Lcom/reandroid/dex/smali/SmaliReader;

    if-nez p0, :cond_0

    return-object v0

    .line 38
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 39
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin()Lcom/reandroid/common/Origin;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 42
    const-string v0, "\nat "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 45
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
