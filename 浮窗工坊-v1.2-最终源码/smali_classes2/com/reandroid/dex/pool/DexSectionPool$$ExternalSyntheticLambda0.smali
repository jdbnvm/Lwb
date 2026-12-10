.class public final synthetic Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda0;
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
    check-cast p1, Lcom/reandroid/dex/common/SectionItem;

    check-cast p2, Lcom/reandroid/dex/common/SectionItem;

    invoke-static {p1, p2}, Lcom/reandroid/dex/pool/DexSectionPool;->lambda$clearDuplicates$0(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result p0

    return p0
.end method
