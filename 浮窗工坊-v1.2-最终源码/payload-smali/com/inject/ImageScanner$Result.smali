.class Lcom/inject/ImageScanner$Result;
.super Ljava/lang/Object;
.source "ImageScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/ImageScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Result"
.end annotation


# instance fields
.field final candidates:I

.field final scanned:J

.field final shots:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/inject/ImageScanner$Shot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/inject/ImageScanner$Shot;",
            ">;IJ)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/inject/ImageScanner$Result;->shots:Ljava/util/List;

    .line 35
    iput p2, p0, Lcom/inject/ImageScanner$Result;->candidates:I

    .line 36
    iput-wide p3, p0, Lcom/inject/ImageScanner$Result;->scanned:J

    .line 37
    return-void
.end method
