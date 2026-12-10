.class public final synthetic Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexLayout;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexLayout;

    check-cast p1, Lcom/reandroid/dex/sections/MapItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexLayout;->lambda$getSectionInfo$1$com-reandroid-dex-model-DexLayout(Lcom/reandroid/dex/sections/MapItem;)Lcom/reandroid/dex/model/DexSectionInfo;

    move-result-object p0

    return-object p0
.end method
