.class Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ResXmlDocumentOrElement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->getElementsWithChild([Ljava/lang/String;I)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;

.field final synthetic val$childNames:[Ljava/lang/String;

.field final synthetic val$next:I


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;Ljava/util/Iterator;[Ljava/lang/String;I)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;

    iput-object p3, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;->val$childNames:[Ljava/lang/String;

    iput p4, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;->val$next:I

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlElement;",
            ">;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;->val$childNames:[Ljava/lang/String;

    iget p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;->val$next:I

    invoke-virtual {p1, v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getElementsWithChild([Ljava/lang/String;I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 86
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$1;->iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
