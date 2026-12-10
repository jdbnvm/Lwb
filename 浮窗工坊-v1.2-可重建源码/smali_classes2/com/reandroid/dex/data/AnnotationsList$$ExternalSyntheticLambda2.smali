.class public final synthetic Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Comparator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda2;->f$0:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda2;->f$0:Ljava/util/Comparator;

    check-cast p1, Lcom/reandroid/dex/reference/IntegerDataReference;

    check-cast p2, Lcom/reandroid/dex/reference/IntegerDataReference;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/data/AnnotationsList;->lambda$sort$3(Ljava/util/Comparator;Lcom/reandroid/dex/reference/IntegerDataReference;Lcom/reandroid/dex/reference/IntegerDataReference;)I

    move-result p0

    return p0
.end method
