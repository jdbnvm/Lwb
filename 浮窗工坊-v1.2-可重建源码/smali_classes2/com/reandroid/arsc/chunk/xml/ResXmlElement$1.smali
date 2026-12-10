.class Lcom/reandroid/arsc/chunk/xml/ResXmlElement$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ResXmlElement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getParserEvents()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;Ljava/util/Iterator;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$1;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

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
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;"
        }
    .end annotation

    .line 236
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParserEvents()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 233
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement$1;->iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
