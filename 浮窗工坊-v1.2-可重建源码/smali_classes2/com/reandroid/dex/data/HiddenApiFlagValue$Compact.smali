.class Lcom/reandroid/dex/data/HiddenApiFlagValue$Compact;
.super Lcom/reandroid/dex/data/HiddenApiFlagValue;
.source "HiddenApiFlagValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/HiddenApiFlagValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Compact"
.end annotation


# instance fields
.field private final source:Lcom/reandroid/dex/data/HiddenApiFlagValue;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/HiddenApiFlagValue;)V
    .locals 0

    .line 169
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;-><init>()V

    .line 170
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiFlagValue$Compact;->source:Lcom/reandroid/dex/data/HiddenApiFlagValue;

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 165
    check-cast p1, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-super {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->compareTo(Lcom/reandroid/dex/data/HiddenApiFlagValue;)I

    move-result p0

    return p0
.end method

.method public countBytes()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public get()I
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValue$Compact;->source:Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->get()I

    move-result p0

    return p0
.end method

.method public getBytes()[B
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public isNull()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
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

.method public set(I)V
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValue$Compact;->source:Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->set(I)V

    return-void
.end method

.method protected writeValue(I)V
    .locals 0

    return-void
.end method
