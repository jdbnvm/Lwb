.class Lcom/inject/ImageScanner$Shot;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/ImageScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Shot"
.end annotation


# instance fields
.field final addr:J

.field final bmp:Landroid/graphics/Bitmap;

.field final encLen:I

.field final ext:Ljava/lang/String;

.field final h:I

.field final mime:Ljava/lang/String;

.field final w:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;JIIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    iput-wide p2, p0, Lcom/inject/ImageScanner$Shot;->addr:J

    iput p4, p0, Lcom/inject/ImageScanner$Shot;->w:I

    iput p5, p0, Lcom/inject/ImageScanner$Shot;->h:I

    iput p6, p0, Lcom/inject/ImageScanner$Shot;->encLen:I

    iput-object p7, p0, Lcom/inject/ImageScanner$Shot;->mime:Ljava/lang/String;

    iput-object p8, p0, Lcom/inject/ImageScanner$Shot;->ext:Ljava/lang/String;

    return-void
.end method
