.class Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$3;
.super Ljava/util/AbstractList;
.source "ResXmlNodeTree.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->touchChildNodesForDebug()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$3;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 269
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$3;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 266
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$3;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 273
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree$3;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->size()I

    move-result p0

    return p0
.end method
