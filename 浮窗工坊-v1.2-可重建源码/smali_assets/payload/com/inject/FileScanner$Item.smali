.class Lcom/inject/FileScanner$Item;
.super Ljava/lang/Object;
.source "FileScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/FileScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Item"
.end annotation


# instance fields
.field final note:Ljava/lang/String;

.field final path:Ljava/lang/String;

.field final size:J


# direct methods
.method constructor <init>(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    .line 24
    iput-wide p2, p0, Lcom/inject/FileScanner$Item;->size:J

    .line 25
    iput-object p4, p0, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    .line 26
    return-void
.end method
