.class public final synthetic Lcom/reandroid/dex/resource/RStyleableType$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/resource/RStyleableType;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/resource/RStyleableType;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/resource/RStyleableType$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/resource/RStyleableType;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/resource/RStyleableType$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/resource/RStyleableType;

    check-cast p1, Lcom/reandroid/dex/model/DexField;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/RStyleableType;->create(Lcom/reandroid/dex/model/DexField;)Lcom/reandroid/dex/resource/RStyleableItem;

    move-result-object p0

    return-object p0
.end method
