.class public final synthetic Lcom/reandroid/dex/common/DexUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Function;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/common/DexUtils$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Function;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/common/DexUtils$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Function;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/common/DexUtils;->lambda$getDexPathComparator$0(Ljava/util/function/Function;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
