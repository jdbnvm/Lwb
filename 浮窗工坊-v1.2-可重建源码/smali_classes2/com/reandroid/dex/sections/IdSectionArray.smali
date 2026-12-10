.class public Lcom/reandroid/dex/sections/IdSectionArray;
.super Lcom/reandroid/dex/sections/SectionArray;
.source "IdSectionArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/dex/sections/SectionArray<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            "Lcom/reandroid/arsc/base/Creator<",
            "TT;>;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionArray;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    check-cast p2, Lcom/reandroid/dex/id/IdItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/sections/IdSectionArray;->readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public readChild(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/dex/id/IdItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            "TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-virtual {p2, p1}, Lcom/reandroid/dex/id/IdItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method
