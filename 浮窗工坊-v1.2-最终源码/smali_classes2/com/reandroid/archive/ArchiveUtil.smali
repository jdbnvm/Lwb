.class public Lcom/reandroid/archive/ArchiveUtil;
.super Ljava/lang/Object;
.source "ArchiveUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static sanitizePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 22
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const/16 v0, 0x5c

    const/16 v2, 0x2f

    .line 25
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 26
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 27
    array-length v0, p0

    .line 28
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    add-int/lit8 v4, v0, -0x1

    const/4 v5, 0x0

    move-object v7, v1

    move v6, v5

    :goto_0
    if-ge v5, v0, :cond_7

    .line 33
    aget-char v8, p0, v5

    if-eqz v6, :cond_1

    .line 35
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/16 v9, 0x2e

    if-ne v8, v9, :cond_3

    if-nez v7, :cond_2

    .line 38
    new-instance v7, Ljava/lang/StringBuilder;

    const/4 v9, 0x5

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 40
    :cond_2
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    if-ne v8, v2, :cond_5

    if-ne v5, v4, :cond_4

    .line 44
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    move-object v7, v1

    goto :goto_1

    .line 47
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    if-eqz v7, :cond_6

    .line 49
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v7, v1

    .line 52
    :cond_6
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_7
    if-nez v7, :cond_8

    .line 57
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 59
    :cond_8
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 60
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_9

    return-object p0

    :cond_9
    return-object v1
.end method
