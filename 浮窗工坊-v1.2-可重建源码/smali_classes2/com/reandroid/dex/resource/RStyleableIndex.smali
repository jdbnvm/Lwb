.class public Lcom/reandroid/dex/resource/RStyleableIndex;
.super Lcom/reandroid/dex/resource/RStyleableItem;
.source "RStyleableIndex.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexField;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RStyleableItem;-><init>(Lcom/reandroid/dex/model/DexField;)V

    return-void
.end method


# virtual methods
.method public appendJavaValue(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableIndex;->get()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    return-void
.end method

.method public get()I
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableIndex;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticIntegerValue()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 34
    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isValid()Z
    .locals 2

    .line 52
    invoke-super {p0}, Lcom/reandroid/dex/resource/RStyleableItem;->isValid()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableIndex;->get()I

    move-result p0

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public set(I)V
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableIndex;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticIntegerValue()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 42
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method
