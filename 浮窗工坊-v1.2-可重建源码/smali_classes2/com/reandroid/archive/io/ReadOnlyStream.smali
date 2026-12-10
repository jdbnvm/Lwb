.class public interface abstract Lcom/reandroid/archive/io/ReadOnlyStream;
.super Ljava/lang/Object;
.source "ReadOnlyStream.java"

# interfaces
.implements Lcom/reandroid/archive/io/RandomStream;


# virtual methods
.method public abstract getInputStream(JJ)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getLength()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
