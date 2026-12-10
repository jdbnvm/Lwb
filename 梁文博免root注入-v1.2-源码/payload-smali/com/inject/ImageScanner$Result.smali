.class Lcom/inject/ImageScanner$Result;
.super Ljava/lang/Object;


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

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inject/ImageScanner$Result;->shots:Ljava/util/List;

    iput p2, p0, Lcom/inject/ImageScanner$Result;->candidates:I

    iput-wide p3, p0, Lcom/inject/ImageScanner$Result;->scanned:J

    return-void
.end method
