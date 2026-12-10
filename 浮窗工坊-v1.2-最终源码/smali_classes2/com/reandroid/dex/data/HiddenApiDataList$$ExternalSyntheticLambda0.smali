.class public final synthetic Lcom/reandroid/dex/data/HiddenApiDataList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/reandroid/dex/data/HiddenApiData;

    check-cast p2, Lcom/reandroid/dex/data/HiddenApiData;

    invoke-static {p1, p2}, Lcom/reandroid/dex/data/HiddenApiDataList;->lambda$onReadBytes$0(Lcom/reandroid/dex/data/HiddenApiData;Lcom/reandroid/dex/data/HiddenApiData;)I

    move-result p0

    return p0
.end method
