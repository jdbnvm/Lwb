.class public final synthetic Lcom/reandroid/dex/ins/ArrayDataEntry$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/ins/ArrayDataEntry$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public final newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/ins/ArrayDataEntry$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-static {p0}, Lcom/reandroid/dex/ins/ArrayDataEntry;->lambda$newCreator$0(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/ins/ArrayDataEntry;

    move-result-object p0

    return-object p0
.end method
