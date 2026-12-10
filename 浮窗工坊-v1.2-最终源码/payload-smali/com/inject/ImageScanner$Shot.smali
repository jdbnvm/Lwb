.class Lcom/inject/ImageScanner$Shot;
.super Ljava/lang/Object;
.source "ImageScanner.java"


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

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    .line 51
    iput-wide p2, p0, Lcom/inject/ImageScanner$Shot;->addr:J

    .line 52
    iput p4, p0, Lcom/inject/ImageScanner$Shot;->w:I

    .line 53
    iput p5, p0, Lcom/inject/ImageScanner$Shot;->h:I

    .line 54
    iput p6, p0, Lcom/inject/ImageScanner$Shot;->encLen:I

    .line 55
    iput-object p7, p0, Lcom/inject/ImageScanner$Shot;->mime:Ljava/lang/String;

    .line 56
    iput-object p8, p0, Lcom/inject/ImageScanner$Shot;->ext:Ljava/lang/String;

    .line 57
    return-void
.end method
