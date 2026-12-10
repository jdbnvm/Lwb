.class public Lcom/reandroid/commons/utils/log/ConsoleUtil;
.super Ljava/lang/Object;
.source "ConsoleUtil.java"


# static fields
.field private static final DEFAULT_WIDTH:I

.field private static final IS_WINDOWS:Z

.field private static issue_logged:Z

.field private static succeedOnce:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    const-string v0, "os.name"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 20
    const-string v0, ""

    .line 22
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "windows"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->IS_WINDOWS:Z

    const/16 v0, 0x50

    .line 23
    sput v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->DEFAULT_WIDTH:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attemptCommand([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 113
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    .line 114
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    .line 115
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object p0, v0

    .line 117
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    if-nez p0, :cond_0

    .line 119
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    .line 122
    :cond_0
    invoke-virtual {p0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    .line 126
    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_2
    return-object v0
.end method

.method private static attemptMode()I
    .locals 5

    const/4 v0, 0x2

    .line 87
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "mode"

    const/4 v2, 0x0

    .line 89
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 87
    aput-object v1, v0, v2

    const-string v1, "con"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->attemptCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 89
    sput-object v3, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    .line 90
    sget v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->DEFAULT_WIDTH:I

    return v0

    .line 93
    :cond_0
    const-string v1, "Columns:\\S*(\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 94
    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 95
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 96
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_2

    .line 98
    sget-object v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 99
    :cond_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    return v1

    .line 104
    :cond_2
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->logWidthIssue(Ljava/lang/String;)V

    .line 105
    sput-object v3, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    .line 106
    sget v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->DEFAULT_WIDTH:I

    return v0
.end method

.method private static attemptStty()I
    .locals 6

    const/4 v0, 0x3

    .line 60
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "sh"

    const/4 v2, 0x0

    .line 62
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 60
    aput-object v1, v0, v2

    const-string v1, "-c"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "stty size < /dev/tty"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    invoke-static {v0}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->attemptCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 62
    sput-object v3, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    .line 63
    sget v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->DEFAULT_WIDTH:I

    return v0

    .line 65
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 66
    array-length v5, v1

    if-ge v5, v4, :cond_1

    .line 67
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->logWidthIssue(Ljava/lang/String;)V

    .line 68
    sput-object v3, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    .line 69
    sget v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->DEFAULT_WIDTH:I

    return v0

    .line 72
    :cond_1
    :try_start_0
    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_3

    .line 74
    sget-object v4, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2

    return v1

    .line 75
    :cond_2
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 81
    :catch_0
    :cond_3
    invoke-static {v0}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->logWidthIssue(Ljava/lang/String;)V

    .line 82
    sput-object v3, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    .line 83
    sget v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->DEFAULT_WIDTH:I

    return v0
.end method

.method public static getConsoleWidth()I
    .locals 2

    .line 32
    sget-boolean v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->IS_WINDOWS:Z

    const/4 v1, 0x0

    .line 42
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 34
    :try_start_0
    invoke-static {}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->attemptMode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 36
    :catchall_0
    sput-object v1, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    goto :goto_0

    .line 40
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->attemptStty()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return v0

    .line 42
    :catch_0
    sput-object v1, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    .line 46
    :goto_0
    sget v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->DEFAULT_WIDTH:I

    return v0
.end method

.method public static getSucceedOnce()Ljava/lang/Boolean;
    .locals 1

    .line 57
    sget-object v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    return-object v0
.end method

.method public static isConsole()Z
    .locals 1

    .line 49
    sget-object v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 51
    invoke-static {}, Lcom/reandroid/commons/utils/log/ConsoleUtil;->getConsoleWidth()I

    .line 52
    sget-object v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->succeedOnce:Ljava/lang/Boolean;

    :cond_0
    if-eqz v0, :cond_1

    .line 54
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static logWidthIssue(Ljava/lang/String;)V
    .locals 2

    .line 136
    sget-boolean v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->issue_logged:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 139
    sput-boolean v0, Lcom/reandroid/commons/utils/log/ConsoleUtil;->issue_logged:Z

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to parse console width\nPlease create issue at https://github.com/REAndroid/APKEditor\nos.name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "os.name"

    .line 142
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nCommand output="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 144
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
