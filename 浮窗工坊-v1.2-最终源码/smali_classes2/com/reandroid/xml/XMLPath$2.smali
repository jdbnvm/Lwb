.class Lcom/reandroid/xml/XMLPath$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "XMLPath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/xml/XMLPath;->search(Ljava/util/Iterator;)Ljava/util/Iterator;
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


# direct methods
.method constructor <init>(Lcom/reandroid/xml/XMLPath;Ljava/util/Iterator;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lcom/reandroid/xml/XMLPath$2;->this$0:Lcom/reandroid/xml/XMLPath;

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

    .line 374
    instance-of p0, p1, Lcom/reandroid/xml/base/Element;

    if-eqz p0, :cond_0

    .line 375
    check-cast p1, Lcom/reandroid/xml/base/Element;

    invoke-interface {p1}, Lcom/reandroid/xml/base/Element;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0

    .line 377
    :cond_0
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 371
    check-cast p1, Lcom/reandroid/xml/base/NamedNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath$2;->iterator(Lcom/reandroid/xml/base/NamedNode;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
