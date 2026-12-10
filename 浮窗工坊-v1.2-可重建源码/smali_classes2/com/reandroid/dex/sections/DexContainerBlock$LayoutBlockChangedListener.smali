.class public interface abstract Lcom/reandroid/dex/sections/DexContainerBlock$LayoutBlockChangedListener;
.super Ljava/lang/Object;
.source "DexContainerBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/DexContainerBlock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LayoutBlockChangedListener"
.end annotation


# virtual methods
.method public abstract onLayoutAdded(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
.end method

.method public abstract onLayoutRemoved(Lcom/reandroid/dex/sections/DexLayoutBlock;)V
.end method

.method public abstract onLayoutsCleared()V
.end method
