.class Lcom/reandroid/xml/XMLNodeTree$1;
.super Lcom/reandroid/utils/collection/ReversedIterator;
.source "XMLNodeTree.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/xml/XMLNodeTree;->reversedIterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/ReversedIterator<",
        "Lcom/reandroid/xml/XMLNode;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/xml/XMLNodeTree;


# direct methods
.method constructor <init>(Lcom/reandroid/xml/XMLNodeTree;II)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/reandroid/xml/XMLNodeTree$1;->this$0:Lcom/reandroid/xml/XMLNodeTree;

    invoke-direct {p0, p2, p3}, Lcom/reandroid/utils/collection/ReversedIterator;-><init>(II)V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/reandroid/xml/XMLNodeTree$1;->this$0:Lcom/reandroid/xml/XMLNodeTree;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->get(I)Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 72
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree$1;->get(I)Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    return-object p0
.end method
