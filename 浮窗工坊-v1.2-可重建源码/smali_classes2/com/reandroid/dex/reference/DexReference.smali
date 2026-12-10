.class public interface abstract Lcom/reandroid/dex/reference/DexReference;
.super Ljava/lang/Object;
.source "DexReference.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Lcom/reandroid/dex/common/EditableItem;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/arsc/base/BlockRefresh;",
        "Lcom/reandroid/dex/common/EditableItem;"
    }
.end annotation


# virtual methods
.method public abstract getItem()Lcom/reandroid/dex/common/SectionItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end method

.method public abstract pullItem()V
.end method

.method public abstract setItem(Lcom/reandroid/dex/common/SectionItem;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method
