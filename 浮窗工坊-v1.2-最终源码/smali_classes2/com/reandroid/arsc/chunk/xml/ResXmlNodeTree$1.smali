.class Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ResXmlNodeTree.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->recursive()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;Ljava/util/Iterator;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$1;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation

    .line 71
    instance-of p0, p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    if-eqz p0, :cond_0

    .line 72
    move-object p0, p1

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->recursive()Ljava/util/Iterator;

    move-result-object p0

    .line 72
    invoke-static {p1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 75
    :cond_0
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 68
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$1;->iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
