.class public interface abstract Lcom/reandroid/dex/key/ProtoDescriptorKey;
.super Ljava/lang/Object;
.source "ProtoDescriptorKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/TypeDescriptorKey;


# virtual methods
.method public getParameter(I)Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 26
    invoke-interface {p0}, Lcom/reandroid/dex/key/ProtoDescriptorKey;->getParameters()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeDescriptorKey;

    return-object p0
.end method

.method public abstract getParameters()Lcom/reandroid/dex/key/KeyList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyList<",
            "+",
            "Lcom/reandroid/dex/key/TypeDescriptorKey;",
            ">;"
        }
    .end annotation
.end method

.method public getParametersCount()I
    .locals 0

    .line 23
    invoke-interface {p0}, Lcom/reandroid/dex/key/ProtoDescriptorKey;->getParameters()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result p0

    return p0
.end method

.method public abstract getReturnType()Lcom/reandroid/dex/key/TypeDescriptorKey;
.end method
