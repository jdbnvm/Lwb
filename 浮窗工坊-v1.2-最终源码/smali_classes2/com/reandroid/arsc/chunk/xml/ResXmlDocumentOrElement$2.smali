.class Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ResXmlDocumentOrElement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->recursiveAttributes()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;Ljava/util/Iterator;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$2;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
            ">;"
        }
    .end annotation

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 129
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$2;->iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
