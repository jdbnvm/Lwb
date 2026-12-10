.class Lcom/reandroid/xml/XMLPath$1;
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

    .line 360
    iput-object p1, p0, Lcom/reandroid/xml/XMLPath$1;->this$0:Lcom/reandroid/xml/XMLPath;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method

.method static synthetic lambda$iterator$0(Lcom/reandroid/xml/base/NamedNode;)Ljava/util/Iterator;
    .locals 1

    .line 365
    check-cast p0, Lcom/reandroid/xml/base/Element;

    const-class v0, Lcom/reandroid/xml/base/Element;

    invoke-interface {p0, v0}, Lcom/reandroid/xml/base/Element;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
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

    .line 363
    instance-of p0, p1, Lcom/reandroid/xml/base/Element;

    if-eqz p0, :cond_0

    .line 364
    new-instance p0, Lcom/reandroid/xml/XMLPath$1$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/reandroid/xml/XMLPath$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, p0}, Lcom/reandroid/utils/collection/RecursiveIterator;->of(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 367
    :cond_0
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 360
    check-cast p1, Lcom/reandroid/xml/base/NamedNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath$1;->iterator(Lcom/reandroid/xml/base/NamedNode;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
