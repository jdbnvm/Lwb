.class Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;
.super Ljava/lang/Object;
.source "SmaliFileNameFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/SmaliFileNameFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CaseSensitivity"
.end annotation


# instance fields
.field private caseSensitive:Z

.field private caseSensitivityTested:Z

.field private modifyWindowsReservedFilenames:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    invoke-static {}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->access$200()Z

    move-result v0

    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->modifyWindowsReservedFilenames:Z

    return-void
.end method

.method private safeDelete(Ljava/io/File;Ljava/io/File;)V
    .locals 0

    .line 290
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 293
    :catch_0
    :try_start_1
    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method private testCaseSensitivity(Ljava/io/File;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 244
    const-string v0, "test"

    const/4 v1, 0x1

    move v2, v1

    .line 248
    :goto_0
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "test."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 249
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "TEST."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v6, v2, 0x1

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 250
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_5

    .line 254
    :try_start_0
    new-instance p1, Ljava/io/FileWriter;

    invoke-direct {p1, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 255
    invoke-virtual {p1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 256
    invoke-virtual {p1}, Ljava/io/FileWriter;->flush()V

    .line 257
    invoke-virtual {p1}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    :try_start_1
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 264
    invoke-direct {p0, v3, v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->safeDelete(Ljava/io/File;Ljava/io/File;)V

    goto :goto_1

    .line 267
    :cond_0
    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 268
    invoke-direct {p0, v3, v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->safeDelete(Ljava/io/File;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :cond_1
    const/16 p1, 0x20

    .line 272
    :try_start_2
    invoke-static {p1}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object p1

    .line 273
    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 275
    :cond_2
    invoke-virtual {v5, p1}, Ljava/io/FileReader;->read(Ljava/nio/CharBuffer;)I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x4

    if-eq v6, v7, :cond_3

    invoke-virtual {p1}, Ljava/nio/CharBuffer;->length()I

    move-result v6

    if-lt v6, v8, :cond_2

    .line 277
    :cond_3
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->length()I

    move-result v5

    if-ne v5, v8, :cond_4

    invoke-virtual {p1}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 285
    :cond_4
    :goto_1
    invoke-direct {p0, v3, v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->safeDelete(Ljava/io/File;Ljava/io/File;)V

    return v2

    :catch_0
    :goto_2
    invoke-direct {p0, v3, v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->safeDelete(Ljava/io/File;Ljava/io/File;)V

    return v1

    :catch_1
    move-exception p1

    .line 259
    :try_start_3
    invoke-direct {p0, v3, v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->safeDelete(Ljava/io/File;Ljava/io/File;)V

    .line 260
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p1

    .line 285
    invoke-direct {p0, v3, v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->safeDelete(Ljava/io/File;Ljava/io/File;)V

    .line 286
    throw p1

    :cond_5
    move v2, v6

    goto/16 :goto_0
.end method


# virtual methods
.method public isCaseSensitive(Ljava/io/File;)Z
    .locals 1

    .line 221
    iget-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->caseSensitivityTested:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 222
    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->caseSensitivityTested:Z

    .line 224
    :try_start_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->testCaseSensitivity(Ljava/io/File;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->caseSensitive:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 228
    :catch_0
    :cond_0
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->caseSensitive:Z

    return p0
.end method

.method public isModifyWindowsReservedFilenames()Z
    .locals 0

    .line 237
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->modifyWindowsReservedFilenames:Z

    return p0
.end method

.method public setCaseSensitive(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 232
    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->caseSensitivityTested:Z

    .line 233
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->caseSensitive:Z

    return-void
.end method

.method public setModifyWindowsReservedFilenames(Z)V
    .locals 0

    .line 240
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->modifyWindowsReservedFilenames:Z

    return-void
.end method
