.class public Lcom/reandroid/archive/writer/BufferFileOutput;
.super Lcom/reandroid/archive/io/ZipFileOutput;
.source "BufferFileOutput.java"


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1}, Lcom/reandroid/archive/io/ZipFileOutput;-><init>(Ljava/io/File;)V

    return-void
.end method
