.class public final synthetic Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/RClass;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/RClass;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/RClass;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/RClass;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/RClass;->$r8$lambda$pDK0YcyJylfzly2MexM_DLPPnNI(Lcom/reandroid/dex/model/RClass;Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/RField;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/model/DexField;

    return-object p0
.end method
