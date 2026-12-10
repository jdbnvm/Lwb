.class Lcom/reandroid/xml/XMLPath$3;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "XMLPath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/xml/XMLPath;->search(Ljava/util/Iterator;II)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/xml/base/NamedNode;",
        "Lcom/reandroid/xml/base/NamedNode;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/xml/XMLPath;

.field final synthetic val$attribute:Z


# direct methods
.method constructor <init>(Lcom/reandroid/xml/XMLPath;Ljava/util/Iterator;Z)V
    .locals 0

    .line 392
    iput-object p1, p0, Lcom/reandroid/xml/XMLPath$3;->this$0:Lcom/reandroid/xml/XMLPath;

    iput-boolean p3, p0, Lcom/reandroid/xml/XMLPath$3;->val$attribute:Z

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/xml/base/NamedNode;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/xml/base/NamedNode;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">;"
        }
    .end annotation

    .line 395
    check-cast p1, Lcom/reandroid/xml/base/Element;

    .line 396
    iget-boolean p0, p0, Lcom/reandroid/xml/XMLPath$3;->val$attribute:Z

    if-eqz p0, :cond_0

    .line 397
    invoke-interface {p1}, Lcom/reandroid/xml/base/Element;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0

    .line 399
    :cond_0
    const-class p0, Lcom/reandroid/xml/base/Element;

    invoke-interface {p1, p0}, Lcom/reandroid/xml/base/Element;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 392
    check-cast p1, Lcom/reandroid/xml/base/NamedNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath$3;->iterator(Lcom/reandroid/xml/base/NamedNode;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
