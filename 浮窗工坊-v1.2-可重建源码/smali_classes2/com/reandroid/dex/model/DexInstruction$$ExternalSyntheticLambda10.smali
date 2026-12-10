.class public final synthetic Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexMethod;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexMethod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda10;->f$0:Lcom/reandroid/dex/model/DexMethod;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexInstruction$$ExternalSyntheticLambda10;->f$0:Lcom/reandroid/dex/model/DexMethod;

    check-cast p1, Lcom/reandroid/dex/ins/Ins;

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->lambda$createAll$6(Lcom/reandroid/dex/model/DexMethod;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p0

    return-object p0
.end method
