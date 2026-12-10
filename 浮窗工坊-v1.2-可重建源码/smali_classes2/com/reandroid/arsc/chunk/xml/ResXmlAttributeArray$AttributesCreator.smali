.class Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray$AttributesCreator;
.super Ljava/lang/Object;
.source "ResXmlAttributeArray.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AttributesCreator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;",
        ">;"
    }
.end annotation


# instance fields
.field private final unitSize:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 334
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray$AttributesCreator;->unitSize:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray$AttributesCreator;->newInstance()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 1

    .line 339
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;-><init>()V

    .line 340
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray$AttributesCreator;->unitSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setAttributesUnitSize(I)V

    return-object v0
.end method
