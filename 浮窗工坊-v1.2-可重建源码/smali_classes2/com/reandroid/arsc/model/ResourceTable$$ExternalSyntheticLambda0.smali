.class public final synthetic Lcom/reandroid/arsc/model/ResourceTable$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/model/ResourceTable;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/model/ResourceTable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourceTable$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/model/ResourceTable;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceTable$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/model/ResourceTable;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->lambda$getParsers$0$com-reandroid-arsc-model-ResourceTable(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    return-object p0
.end method
