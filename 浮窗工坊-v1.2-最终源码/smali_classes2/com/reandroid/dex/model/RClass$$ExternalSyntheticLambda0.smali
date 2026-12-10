.class public final synthetic Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/model/RClass;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/model/RClass;

    check-cast p1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RClass;->load(Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/dex/model/RField;

    move-result-object p0

    return-object p0
.end method
