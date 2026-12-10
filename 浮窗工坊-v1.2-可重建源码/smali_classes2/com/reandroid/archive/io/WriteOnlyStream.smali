.class public interface abstract Lcom/reandroid/archive/io/WriteOnlyStream;
.super Ljava/lang/Object;
.source "WriteOnlyStream.java"

# interfaces
.implements Lcom/reandroid/archive/io/RandomStream;


# virtual methods
.method public abstract getOutputStream()Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract write(Ljava/io/InputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
