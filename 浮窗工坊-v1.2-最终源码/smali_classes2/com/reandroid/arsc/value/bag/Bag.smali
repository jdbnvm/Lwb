.class public interface abstract Lcom/reandroid/arsc/value/bag/Bag;
.super Ljava/lang/Object;
.source "Bag.java"


# virtual methods
.method public abstract getEntry()Lcom/reandroid/arsc/value/Entry;
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 8
    invoke-interface {p0}, Lcom/reandroid/arsc/value/bag/Bag;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 12
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 0

    .line 15
    invoke-interface {p0}, Lcom/reandroid/arsc/value/bag/Bag;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 19
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
