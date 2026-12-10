.class public final synthetic Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/id/IdItem;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/id/IdItem;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/id/IdItem;

    check-cast p1, Lcom/reandroid/dex/id/IdItem;

    invoke-static {p0, p1}, Lcom/reandroid/dex/data/ShortIdList;->lambda$remove$0(Lcom/reandroid/dex/id/IdItem;Lcom/reandroid/dex/id/IdItem;)Z

    move-result p0

    return p0
.end method
