.class public Lcom/reandroid/arsc/item/TableString;
.super Lcom/reandroid/arsc/item/StringItem;
.source "TableString.java"


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/StringItem;-><init>(Z)V

    return-void
.end method

.method static synthetic lambda$getEntries$0(ZLcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result p0

    return p0

    .line 46
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isScalar()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getEntries(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 50
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    invoke-super {p0, v0, p1}, Lcom/reandroid/arsc/item/StringItem;->getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getEntries(Z)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 42
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    new-instance v1, Lcom/reandroid/arsc/item/TableString$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/reandroid/arsc/item/TableString$$ExternalSyntheticLambda0;-><init>(Z)V

    invoke-super {p0, v0, v1}, Lcom/reandroid/arsc/item/StringItem;->getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/TableString;->getStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object v0

    if-nez v0, :cond_0

    .line 36
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/item/StringItem;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void

    .line 39
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/StyleDocument;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method
