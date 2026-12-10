.class Lcom/reandroid/xml/StyleElement$1;
.super Ljava/lang/Object;
.source "StyleElement.java"

# interfaces
.implements Lcom/reandroid/utils/collection/SizedSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/xml/StyleElement;->getAttributes()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/utils/collection/SizedSupplier<",
        "Lcom/reandroid/xml/StyleAttribute;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/xml/StyleElement;


# direct methods
.method constructor <init>(Lcom/reandroid/xml/StyleElement;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/reandroid/xml/StyleElement$1;->this$0:Lcom/reandroid/xml/StyleElement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/xml/StyleAttribute;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/reandroid/xml/StyleElement$1;->this$0:Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleElement;->getAttributeAt(I)Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 61
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleElement$1;->get(I)Lcom/reandroid/xml/StyleAttribute;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/reandroid/xml/StyleElement$1;->this$0:Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getAttributeCount()I

    move-result p0

    return p0
.end method
