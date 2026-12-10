.class public interface abstract Lcom/reandroid/dex/ins/ConstString;
.super Ljava/lang/Object;
.source "ConstString.java"


# virtual methods
.method public abstract getRegister()I
.end method

.method public abstract getString()Ljava/lang/String;
.end method

.method public abstract setRegister(I)V
.end method

.method public setString(Lcom/reandroid/dex/id/StringId;)V
    .locals 0

    .line 31
    check-cast p0, Lcom/reandroid/dex/ins/SizeXIns;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setSectionId(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public abstract setString(Lcom/reandroid/dex/key/StringKey;)V
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/ConstString;->setString(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method
