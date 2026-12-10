.class final Lcom/reandroid/dex/ins/RegistersEditor$1;
.super Lcom/reandroid/dex/ins/RegistersEditor;
.source "RegistersEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/RegistersEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    .line 170
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/RegistersEditor;-><init>(Lcom/reandroid/dex/common/RegistersTable;)V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/ins/RegistersSetEditor;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 191
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty RegistersEditor"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public add(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegistersSetEditor;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 183
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 186
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty RegistersEditor"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public get(I)Lcom/reandroid/dex/ins/RegistersSetEditor;
    .locals 0

    .line 209
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty RegistersEditor"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 170
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/RegistersEditor$1;->get(I)Lcom/reandroid/dex/ins/RegistersSetEditor;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getLocalRegistersCount()I
    .locals 1

    .line 174
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Empty RegistersEditor"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isEmpty()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegistersSetEditor;",
            ">;"
        }
    .end annotation

    .line 196
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public setLocalRegistersCount(I)V
    .locals 0

    .line 178
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty RegistersEditor"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public trimToSize()V
    .locals 0

    return-void
.end method
