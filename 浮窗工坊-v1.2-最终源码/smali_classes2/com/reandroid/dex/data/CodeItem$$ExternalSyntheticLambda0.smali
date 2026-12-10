.class public final synthetic Lcom/reandroid/dex/data/CodeItem$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/data/CodeItem;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/data/CodeItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/CodeItem$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/data/CodeItem;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/data/CodeItem$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/data/CodeItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->lambda$getExternalLabels$0$com-reandroid-dex-data-CodeItem()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
