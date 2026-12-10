.class Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;
.super Ljava/lang/Object;
.source "ResXmlNode.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ParentNodeIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        ">;"
    }
.end annotation


# instance fields
.field private parentNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

.field private final upperBoundClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 1

    const/4 v0, 0x0

    .line 181
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;)V"
        }
    .end annotation

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 173
    invoke-virtual {p2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 177
    :cond_0
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;->parentNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 178
    iput-object p2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;->upperBoundClass:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 186
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;->parentNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 3

    .line 190
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;->parentNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 191
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v1

    .line 192
    iget-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;->upperBoundClass:Ljava/lang/Class;

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    .line 194
    invoke-virtual {v2, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x0

    .line 198
    :cond_0
    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;->parentNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;->next()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method
