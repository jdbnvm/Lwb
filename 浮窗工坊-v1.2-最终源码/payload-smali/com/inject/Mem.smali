.class final Lcom/inject/Mem;
.super Ljava/lang/Object;
.source "Mem.java"


# static fields
.field private static final LOADED:Z

.field private static final TAG:Ljava/lang/String; = "BOInject"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 18
    :try_start_0
    const-string v0, "bomem"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    nop

    .line 23
    const/4 v0, 0x1

    goto :goto_0

    .line 20
    :catchall_0
    move-exception v0

    .line 21
    const-string v1, "BOInject"

    const-string v2, "load bomem failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 22
    const/4 v0, 0x0

    .line 24
    :goto_0
    sput-boolean v0, Lcom/inject/Mem;->LOADED:Z

    .line 25
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method static available()Z
    .locals 1

    .line 31
    sget-boolean v0, Lcom/inject/Mem;->LOADED:Z

    return v0
.end method

.method static native nativeRead(J[BII)I
.end method

.method static native nativeWrite(J[BII)I
.end method

.method static ranges()Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation

    .line 40
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 41
    nop

    .line 42
    nop

    .line 44
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    const-string v4, "/proc/self/maps"

    invoke-direct {v0, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x2000

    invoke-direct {v3, v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v4, 0x0

    .line 46
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 47
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\s+"

    const/4 v6, 0x6

    invoke-virtual {v0, v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 48
    array-length v2, v0

    const/4 v7, 0x5

    if-ge v2, v7, :cond_1

    goto :goto_0

    .line 49
    :cond_1
    const/4 v2, 0x1

    aget-object v8, v0, v2

    .line 50
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x2

    if-lt v9, v10, :cond_0

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    const/16 v12, 0x72

    if-ne v11, v12, :cond_0

    invoke-virtual {v8, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v11, 0x77

    if-ne v8, v11, :cond_0

    .line 51
    array-length v8, v0

    if-lt v8, v6, :cond_2

    aget-object v6, v0, v7

    goto :goto_1

    :cond_2
    const-string v6, ""

    .line 52
    :goto_1
    const-string v7, "[stack"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "[vvar"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "[vsyscall"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "[vectors"

    .line 53
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_0

    .line 54
    :cond_3
    const-string v7, "/dev/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/system/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/apex/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/memfd"

    .line 55
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/vendor/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 56
    aget-object v7, v0, v9

    const/16 v8, 0x2d

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 57
    if-gtz v7, :cond_4

    goto/16 :goto_0

    .line 58
    :cond_4
    aget-object v8, v0, v9

    invoke-virtual {v8, v9, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const/16 v11, 0x10

    invoke-static {v8, v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v12

    .line 59
    aget-object v0, v0, v9

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    .line 60
    sub-long v14, v7, v12

    .line 61
    const-wide/16 v16, 0x1000

    cmp-long v0, v14, v16

    if-gtz v0, :cond_5

    goto/16 :goto_0

    .line 62
    :cond_5
    const-wide/32 v16, 0x40000000

    cmp-long v0, v14, v16

    if-lez v0, :cond_6

    goto/16 :goto_0

    .line 63
    :cond_6
    add-long/2addr v14, v4

    cmp-long v0, v14, v16

    if-lez v0, :cond_7

    goto/16 :goto_0

    .line 65
    :cond_7
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "[anon:dalvik"

    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "[heap]"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 67
    const-string v0, "[anon"

    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 68
    const/4 v0, 0x1

    goto :goto_2

    .line 70
    :cond_8
    const/4 v0, 0x2

    goto :goto_2

    .line 66
    :cond_9
    const/4 v0, 0x0

    .line 72
    :goto_2
    int-to-long v4, v0

    const/4 v0, 0x3

    new-array v0, v0, [J

    aput-wide v12, v0, v9

    aput-wide v7, v0, v2

    aput-wide v4, v0, v10

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    nop

    .line 74
    move-wide v4, v14

    goto/16 :goto_0

    .line 78
    :cond_a
    nop

    .line 80
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    .line 75
    :catchall_0
    move-exception v0

    move-object v2, v3

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 76
    :goto_3
    :try_start_3
    const-string v3, "BOInject"

    const-string v4, "read maps failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 78
    if-eqz v2, :cond_b

    .line 80
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 82
    :goto_4
    goto :goto_5

    .line 81
    :catchall_2
    move-exception v0

    goto :goto_4

    .line 85
    :cond_b
    :goto_5
    new-instance v0, Lcom/inject/Mem$1;

    invoke-direct {v0}, Lcom/inject/Mem$1;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 92
    return-object v1

    .line 78
    :catchall_3
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_c

    .line 80
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 82
    goto :goto_6

    .line 81
    :catchall_4
    move-exception v0

    .line 84
    :cond_c
    :goto_6
    throw v1
.end method

.method static read(J[B)I
    .locals 2

    .line 154
    const/4 v0, 0x0

    array-length v1, p2

    invoke-static {p0, p1, p2, v0, v1}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result p0

    return p0
.end method

.method static readableRanges()Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation

    .line 97
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 98
    nop

    .line 99
    nop

    .line 101
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    const-string v4, "/proc/self/maps"

    invoke-direct {v0, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x2000

    invoke-direct {v3, v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v4, 0x0

    .line 103
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 104
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\s+"

    const/4 v6, 0x6

    invoke-virtual {v0, v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 105
    array-length v2, v0

    const/4 v7, 0x5

    if-ge v2, v7, :cond_1

    goto :goto_0

    .line 106
    :cond_1
    const/4 v2, 0x1

    aget-object v8, v0, v2

    .line 107
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x2

    if-lt v9, v10, :cond_0

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    const/16 v12, 0x72

    if-ne v11, v12, :cond_0

    .line 108
    invoke-virtual {v8, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v11, 0x78

    if-ne v8, v11, :cond_2

    goto :goto_0

    .line 109
    :cond_2
    array-length v8, v0

    if-lt v8, v6, :cond_3

    aget-object v6, v0, v7

    goto :goto_1

    :cond_3
    const-string v6, ""

    .line 110
    :goto_1
    const-string v7, "[stack"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "[vvar"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "[vsyscall"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "[vectors"

    .line 111
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_0

    .line 112
    :cond_4
    const-string v7, "/dev/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/system/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/apex/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/memfd"

    .line 113
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "/vendor/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 114
    aget-object v7, v0, v9

    const/16 v8, 0x2d

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 115
    if-gtz v7, :cond_5

    goto/16 :goto_0

    .line 116
    :cond_5
    aget-object v8, v0, v9

    invoke-virtual {v8, v9, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const/16 v11, 0x10

    invoke-static {v8, v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v12

    .line 117
    aget-object v0, v0, v9

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    .line 118
    sub-long v14, v7, v12

    .line 119
    const-wide/16 v16, 0x1000

    cmp-long v0, v14, v16

    if-gtz v0, :cond_6

    goto/16 :goto_0

    .line 120
    :cond_6
    const-wide/32 v16, 0x40000000

    cmp-long v0, v14, v16

    if-lez v0, :cond_7

    goto/16 :goto_0

    .line 121
    :cond_7
    add-long/2addr v14, v4

    cmp-long v0, v14, v16

    if-lez v0, :cond_8

    goto/16 :goto_0

    .line 123
    :cond_8
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "[anon:dalvik"

    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "[heap]"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 125
    const-string v0, "[anon"

    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 126
    const/4 v0, 0x1

    goto :goto_2

    .line 128
    :cond_9
    const/4 v0, 0x2

    goto :goto_2

    .line 124
    :cond_a
    const/4 v0, 0x0

    .line 130
    :goto_2
    int-to-long v4, v0

    const/4 v0, 0x3

    new-array v0, v0, [J

    aput-wide v12, v0, v9

    aput-wide v7, v0, v2

    aput-wide v4, v0, v10

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 131
    nop

    .line 132
    move-wide v4, v14

    goto/16 :goto_0

    .line 136
    :cond_b
    nop

    .line 138
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    .line 133
    :catchall_0
    move-exception v0

    move-object v2, v3

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 134
    :goto_3
    :try_start_3
    const-string v3, "BOInject"

    const-string v4, "read maps failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 136
    if-eqz v2, :cond_c

    .line 138
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 140
    :goto_4
    goto :goto_5

    .line 139
    :catchall_2
    move-exception v0

    goto :goto_4

    .line 143
    :cond_c
    :goto_5
    new-instance v0, Lcom/inject/Mem$2;

    invoke-direct {v0}, Lcom/inject/Mem$2;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 150
    return-object v1

    .line 136
    :catchall_3
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_d

    .line 138
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 140
    goto :goto_6

    .line 139
    :catchall_4
    move-exception v0

    .line 142
    :cond_d
    :goto_6
    throw v1
.end method

.method static write(J[B)Z
    .locals 2

    .line 158
    array-length v0, p2

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1, v0}, Lcom/inject/Mem;->nativeWrite(J[BII)I

    move-result p0

    array-length p1, p2

    if-ne p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
