.class public final synthetic Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/data/DataItem;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/data/DataItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda3;->f$0:Lcom/reandroid/dex/data/DataItem;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda3;->f$0:Lcom/reandroid/dex/data/DataItem;

    check-cast p1, Lcom/reandroid/dex/data/DataItem;

    invoke-static {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->lambda$remove$0(Lcom/reandroid/dex/data/DataItem;Lcom/reandroid/dex/data/DataItem;)Z

    move-result p0

    return p0
.end method
