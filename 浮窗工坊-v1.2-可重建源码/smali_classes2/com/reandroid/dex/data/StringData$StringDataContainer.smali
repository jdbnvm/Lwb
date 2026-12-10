.class Lcom/reandroid/dex/data/StringData$StringDataContainer;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "StringData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/StringData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "StringDataContainer"
.end annotation


# instance fields
.field private final stringData:Lcom/reandroid/dex/data/StringData;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/StringData;)V
    .locals 1

    const/4 v0, 0x0

    .line 330
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 331
    iput-object p1, p0, Lcom/reandroid/dex/data/StringData$StringDataContainer;->stringData:Lcom/reandroid/dex/data/StringData;

    return-void
.end method


# virtual methods
.method public getBytesInternal()[B
    .locals 0

    .line 338
    invoke-super {p0}, Lcom/reandroid/arsc/item/BlockItem;->getBytesInternal()[B

    move-result-object p0

    return-object p0
.end method

.method protected onBytesChanged()V
    .locals 0

    .line 342
    iget-object p0, p0, Lcom/reandroid/dex/data/StringData$StringDataContainer;->stringData:Lcom/reandroid/dex/data/StringData;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/StringData;->onStringBytesChanged()V

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method

.method setLength(I)V
    .locals 1

    const/4 v0, 0x0

    .line 334
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/StringData$StringDataContainer;->setBytesLength(IZ)V

    return-void
.end method
