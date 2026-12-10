.class final Lcom/reandroid/dex/sections/MergeOptions$1;
.super Ljava/lang/Object;
.source "MergeOptions.java"

# interfaces
.implements Lcom/reandroid/dex/sections/MergeOptions;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/MergeOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateNext(Lcom/reandroid/dex/sections/DexLayoutBlock;)Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onDexFull(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;)V
    .locals 0

    return-void
.end method

.method public onDuplicate(Lcom/reandroid/dex/id/ClassId;)V
    .locals 0

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->removeSelf()V

    return-void
.end method

.method public onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/sections/SectionList;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onMergeSuccess(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    return-void
.end method

.method public relocateClass()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public skipMerging(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
