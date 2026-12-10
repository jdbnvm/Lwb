.class public abstract Lcom/reandroid/dex/model/DexSource$DexSourceImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/model/DexSource;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/model/DexSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DexSourceImpl"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/model/DexSource<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private closed:Z

.field private item:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->closed:Z

    iget-object v0, p0, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->item:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->item:Ljava/lang/Object;

    instance-of p0, v0, Ljava/io/Closeable;

    if-eqz p0, :cond_0

    check-cast v0, Ljava/io/Closeable;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    :cond_0
    return-void
.end method

.method public delete()Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->set(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->onDelete()Z

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/model/DexSource;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/reandroid/dex/model/DexSource;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->getDexFileNumber()I

    move-result p0

    invoke-interface {p1}, Lcom/reandroid/dex/model/DexSource;->getDexFileNumber()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public get()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->item:Ljava/lang/Object;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->getDexFileNumber()I

    move-result p0

    return p0
.end method

.method public isClosed()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->closed:Z

    return p0
.end method

.method abstract onDelete()Z
.end method

.method public set(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->item:Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexSource$DexSourceImpl;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
