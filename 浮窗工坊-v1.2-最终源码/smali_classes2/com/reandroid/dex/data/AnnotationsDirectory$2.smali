.class Lcom/reandroid/dex/data/AnnotationsDirectory$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "AnnotationsDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/data/AnnotationsDirectory;->usedIds()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/data/AnnotationSet;",
        "Lcom/reandroid/dex/id/IdItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/data/AnnotationsDirectory;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/AnnotationsDirectory;Ljava/util/Iterator;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/reandroid/dex/data/AnnotationsDirectory$2;->this$0:Lcom/reandroid/dex/data/AnnotationsDirectory;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/data/AnnotationSet;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 309
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationSet;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 306
    check-cast p1, Lcom/reandroid/dex/data/AnnotationSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationsDirectory$2;->iterator(Lcom/reandroid/dex/data/AnnotationSet;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
