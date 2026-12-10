.class public Lorg/jf/baksmali/Adaptors/CommentedOutMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;
.source "CommentedOutMethodItem.java"


# instance fields
.field private final commentedOutMethodItem:Lorg/jf/baksmali/Adaptors/MethodItem;


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/MethodItem;)V
    .locals 1

    .line 39
    invoke-virtual {p1}, Lorg/jf/baksmali/Adaptors/MethodItem;->getCodeAddress()I

    move-result v0

    invoke-direct {p0, v0}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    .line 40
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/CommentedOutMethodItem;->commentedOutMethodItem:Lorg/jf/baksmali/Adaptors/MethodItem;

    return-void
.end method


# virtual methods
.method public getSortOrder()D
    .locals 4

    .line 44
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/CommentedOutMethodItem;->commentedOutMethodItem:Lorg/jf/baksmali/Adaptors/MethodItem;

    invoke-virtual {p0}, Lorg/jf/baksmali/Adaptors/MethodItem;->getSortOrder()D

    move-result-wide v0

    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x23

    .line 48
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 49
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/CommentedOutMethodItem;->commentedOutMethodItem:Lorg/jf/baksmali/Adaptors/MethodItem;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodItem;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z

    const/4 p0, 0x1

    return p0
.end method
