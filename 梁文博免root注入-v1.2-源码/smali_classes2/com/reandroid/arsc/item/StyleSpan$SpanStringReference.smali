.class Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;
.super Lcom/reandroid/arsc/item/ReferenceBlock;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/item/StyleSpan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SpanStringReference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/ReferenceBlock<",
        "Lcom/reandroid/arsc/item/StyleSpan;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/StyleSpan;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/item/ReferenceBlock;-><init>(Lcom/reandroid/arsc/base/Block;I)V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->set(I)V

    return-void
.end method

.method private getStringItem()Lcom/reandroid/arsc/item/StringItem;
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/StyleSpan;

    const-class v0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StyleSpan;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/pool/StringPool;

    return-object p0
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getStringItem()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public link()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getStringItem()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    :cond_0
    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->unlink()V

    invoke-direct {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getStringPool()Lcom/reandroid/arsc/pool/StringPool;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/pool/StringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->set(I)V

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NULL{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unlink()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getStringItem()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/StringItem;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    :cond_0
    return-void
.end method
