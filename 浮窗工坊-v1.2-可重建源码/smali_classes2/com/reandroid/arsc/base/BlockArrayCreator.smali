.class public interface abstract Lcom/reandroid/arsc/base/BlockArrayCreator;
.super Ljava/lang/Object;
.source "BlockArrayCreator.java"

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
.method public newArrayInstance(I)[Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)[TT;"
        }
    .end annotation

    .line 20
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method
