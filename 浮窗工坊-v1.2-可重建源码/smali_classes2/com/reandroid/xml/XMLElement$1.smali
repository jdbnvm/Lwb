.class Lcom/reandroid/xml/XMLElement$1;
.super Ljava/lang/Object;
.source "XMLElement.java"

# interfaces
.implements Lcom/reandroid/utils/collection/SizedSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/xml/XMLElement;->getAttributes()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/utils/collection/SizedSupplier<",
        "Lcom/reandroid/xml/XMLAttribute;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/xml/XMLElement;


# direct methods
.method constructor <init>(Lcom/reandroid/xml/XMLElement;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/reandroid/xml/XMLElement$1;->this$0:Lcom/reandroid/xml/XMLElement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/xml/XMLAttribute;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement$1;->this$0:Lcom/reandroid/xml/XMLElement;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->getAttributeAt(I)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 62
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement$1;->get(I)Lcom/reandroid/xml/XMLAttribute;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/xml/XMLElement$1;->this$0:Lcom/reandroid/xml/XMLElement;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getAttributeCount()I

    move-result p0

    return p0
.end method
