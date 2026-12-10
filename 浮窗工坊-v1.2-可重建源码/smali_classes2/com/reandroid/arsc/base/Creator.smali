.class public interface abstract Lcom/reandroid/arsc/base/Creator;
.super Ljava/lang/Object;
.source "Creator.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockCreator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/BlockCreator<",
        "TT;>;"
    }
.end annotation


# virtual methods
.method public abstract newInstance()Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public newInstanceAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 21
    invoke-interface {p0}, Lcom/reandroid/arsc/base/Creator;->newInstance()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method
