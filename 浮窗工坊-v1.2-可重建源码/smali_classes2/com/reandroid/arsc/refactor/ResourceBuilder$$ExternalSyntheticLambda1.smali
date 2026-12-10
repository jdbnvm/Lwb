.class public final synthetic Lcom/reandroid/arsc/refactor/ResourceBuilder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/refactor/ResourceBuilder;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/refactor/ResourceBuilder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/refactor/ResourceBuilder;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/arsc/refactor/ResourceBuilder$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/refactor/ResourceBuilder;

    check-cast p1, Lcom/reandroid/arsc/model/ResourceEntry;

    check-cast p2, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/refactor/ResourceBuilder;->compareEntryNames(Lcom/reandroid/arsc/model/ResourceEntry;Lcom/reandroid/arsc/model/ResourceEntry;)I

    move-result p0

    return p0
.end method
