.class public abstract Lcom/reandroid/archive/io/ZipInput;
.super Ljava/lang/Object;
.source "ZipInput.java"

# interfaces
.implements Lcom/reandroid/archive/io/ReadOnlyStream;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getFooter(I)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
