.class Lcom/reandroid/arsc/chunk/xml/ResXmlDocument$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "ResXmlDocument.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getParserEvents()Ljava/util/Iterator;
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
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;Ljava/util/Iterator;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument$1;->this$0:Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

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

    .line 294
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParserEvents()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 291
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument$1;->iterator(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
