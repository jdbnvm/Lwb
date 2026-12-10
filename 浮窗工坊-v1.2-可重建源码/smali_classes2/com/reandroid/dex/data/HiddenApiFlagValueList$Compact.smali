.class Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;
.super Lcom/reandroid/dex/data/HiddenApiFlagValueList;
.source "HiddenApiFlagValueList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/HiddenApiFlagValueList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Compact"
.end annotation


# instance fields
.field private final source:Lcom/reandroid/dex/data/HiddenApiFlagValueList;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/HiddenApiFlagValueList;)V
    .locals 1

    .line 121
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;-><init>(Lcom/reandroid/dex/data/HiddenApiFlagValueList;)V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    .line 122
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;->source:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 1

    .line 126
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;

    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;->source:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList$Compact;-><init>(Lcom/reandroid/dex/data/HiddenApiFlagValueList;)V

    return-object v0
.end method

.method protected onPreRefresh()V
    .locals 0

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public readChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
