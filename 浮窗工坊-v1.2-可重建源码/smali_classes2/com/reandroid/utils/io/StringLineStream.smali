.class public Lcom/reandroid/utils/io/StringLineStream;
.super Ljava/lang/Object;
.source "StringLineStream.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/String;",
        ">;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field private final inputStream:Ljava/io/InputStream;

.field private mCurrent:Ljava/lang/String;

.field private mError:Ljava/io/IOException;

.field private mFinished:Z

.field private mLineNumber:I

.field private mReader:Ljava/io/BufferedReader;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/utils/io/StringLineStream;->inputStream:Ljava/io/InputStream;

    return-void
.end method

.method private getCurrent()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mCurrent:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 66
    invoke-direct {p0}, Lcom/reandroid/utils/io/StringLineStream;->readNext()Ljava/lang/String;

    move-result-object v0

    .line 67
    iput-object v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mCurrent:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method private getReader()Ljava/io/BufferedReader;
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mReader:Ljava/io/BufferedReader;

    if-nez v0, :cond_0

    .line 96
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lcom/reandroid/utils/io/StringLineStream;->inputStream:Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mReader:Ljava/io/BufferedReader;

    :cond_0
    return-object v0
.end method

.method private readNext()Ljava/lang/String;
    .locals 4

    .line 72
    iget-boolean v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mFinished:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x1

    .line 76
    :try_start_0
    invoke-direct {p0}, Lcom/reandroid/utils/io/StringLineStream;->getReader()Ljava/io/BufferedReader;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    .line 78
    iput-boolean v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mFinished:Z

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/utils/io/StringLineStream;->close()V

    return-object v2

    .line 81
    :cond_1
    iget v3, p0, Lcom/reandroid/utils/io/StringLineStream;->mLineNumber:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/reandroid/utils/io/StringLineStream;->mLineNumber:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v2

    .line 85
    iput-object v2, p0, Lcom/reandroid/utils/io/StringLineStream;->mError:Ljava/io/IOException;

    .line 86
    iput-boolean v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mFinished:Z

    .line 88
    :try_start_1
    invoke-virtual {p0}, Lcom/reandroid/utils/io/StringLineStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-object v1
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mFinished:Z

    .line 53
    iget-object v0, p0, Lcom/reandroid/utils/io/StringLineStream;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 54
    iget-object p0, p0, Lcom/reandroid/utils/io/StringLineStream;->mReader:Ljava/io/BufferedReader;

    if-nez p0, :cond_0

    return-void

    .line 59
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public getError()Ljava/io/IOException;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/utils/io/StringLineStream;->mError:Ljava/io/IOException;

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 35
    iget p0, p0, Lcom/reandroid/utils/io/StringLineStream;->mLineNumber:I

    return p0
.end method

.method public hasNext()Z
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/reandroid/utils/io/StringLineStream;->getCurrent()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 21
    invoke-virtual {p0}, Lcom/reandroid/utils/io/StringLineStream;->next()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public next()Ljava/lang/String;
    .locals 2

    .line 46
    invoke-direct {p0}, Lcom/reandroid/utils/io/StringLineStream;->getCurrent()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 47
    iput-object v1, p0, Lcom/reandroid/utils/io/StringLineStream;->mCurrent:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/reandroid/utils/io/StringLineStream;->mCurrent:Ljava/lang/String;

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "line="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    iget v2, p0, Lcom/reandroid/utils/io/StringLineStream;->mLineNumber:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 107
    iget-boolean p0, p0, Lcom/reandroid/utils/io/StringLineStream;->mFinished:Z

    if-eqz p0, :cond_0

    .line 108
    const-string p0, ", FINISHED"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    if-eqz v0, :cond_1

    .line 111
    const-string p0, ", "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
