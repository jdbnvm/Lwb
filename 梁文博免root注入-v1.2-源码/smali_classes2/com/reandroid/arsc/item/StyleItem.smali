.class public Lcom/reandroid/arsc/item/StyleItem;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/xml/SpanSet;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/item/StyleItem;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/item/StyleSpan;",
        ">;",
        "Lcom/reandroid/xml/SpanSet<",
        "Lcom/reandroid/arsc/item/StyleSpan;",
        ">;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/StyleItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final NAME_spans:Ljava/lang/String;


# instance fields
.field private final endBlock:Lcom/reandroid/arsc/item/IntegerItem;

.field private indexReference:Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;

.field private mStringItem:Lcom/reandroid/arsc/item/StringItem;

.field private final spanList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/item/StyleSpan;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/item/StyleItem$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/StyleItem$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/StyleItem;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    const-string v0, "spans"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StyleItem;->NAME_spans:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    new-instance v1, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/item/StyleItem;->endBlock:Lcom/reandroid/arsc/item/IntegerItem;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Lcom/reandroid/arsc/item/StyleItem;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/StyleItem;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p0, -0x1

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method private unLinkIndexReference(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/arsc/item/StyleItem;->indexReference:Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/arsc/item/StyleItem;->indexReference:Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/StringItem;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/String;II)V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->createNext()Lcom/reandroid/arsc/item/StyleSpan;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleSpan;->setString(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/item/StyleSpan;->setFirstChar(I)V

    invoke-virtual {p0, p3}, Lcom/reandroid/arsc/item/StyleSpan;->setLastChar(I)V

    return-void
.end method

.method public applyStyle(Ljava/lang/String;ZZ)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleItem;->build(Ljava/lang/String;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    if-nez p0, :cond_1

    return-object p1

    :cond_1
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/xml/StyleDocument;->getText(ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public build(Ljava/lang/String;)Lcom/reandroid/xml/StyleDocument;
    .locals 0

    invoke-static {p1, p0}, Lcom/reandroid/xml/StyleSpanEventSet;->serialize(Ljava/lang/String;Lcom/reandroid/xml/SpanSet;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    return-object p0
.end method

.method protected clearSpans()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/StyleSpan;

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/StyleSpan;->onRemoved()V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    return-void
.end method

.method protected clearStyle()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->getStringItemInternal()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/StringItem;->unlinkStyleItemInternal(Lcom/reandroid/arsc/item/StyleItem;)V

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->clearSpans()V

    return-void
.end method

.method public compareTo(Lcom/reandroid/arsc/item/StyleItem;)I
    .locals 3

    const/4 v0, 0x0

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->getStringItemInternal()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StyleItem;->getStringItemInternal()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p1

    const/4 v1, 0x1

    if-nez p0, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    move v2, v0

    :goto_0
    if-nez p1, :cond_3

    move v0, v1

    :cond_3
    invoke-static {v2, v0}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result v0

    if-nez v0, :cond_4

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compareUnsigned(II)I

    move-result p0

    return p0

    :cond_4
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/reandroid/arsc/item/StyleItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleItem;->compareTo(Lcom/reandroid/arsc/item/StyleItem;)I

    move-result p0

    return p0
.end method

.method public createNext()Lcom/reandroid/arsc/item/StyleSpan;
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/item/StyleSpan;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/StyleSpan;-><init>()V

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-object v0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleItem;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->clearSpans()V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->clearStyle()V

    return-void

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/item/StyleItem;->NAME_spans:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->createNext()Lcom/reandroid/arsc/item/StyleSpan;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/reandroid/arsc/item/StyleSpan;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public get(I)Lcom/reandroid/arsc/item/StyleSpan;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/StyleSpan;

    return-object p0
.end method

.method public getSpans()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/StyleSpan;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStringItemInternal()Lcom/reandroid/arsc/item/StringItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->mStringItem:Lcom/reandroid/arsc/item/StringItem;

    return-object p0
.end method

.method public hasSpans()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->getStringItemInternal()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->hasSpans()Z

    move-result p0

    xor-int/2addr p0, v1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/StyleSpan;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public linkStringsInternal()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/StyleSpan;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StyleSpan;->link()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public merge(Lcom/reandroid/arsc/item/StyleItem;)V
    .locals 3

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StyleItem;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/StyleSpan;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StyleSpan;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StyleSpan;->getFirstChar()I

    move-result v2

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StyleSpan;->getLastChar()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/reandroid/arsc/item/StyleItem;->add(Ljava/lang/String;II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readInteger()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    new-instance v1, Lcom/reandroid/arsc/item/StyleSpan;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/StyleSpan;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/StyleSpan;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->endBlock:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public onRemoved()V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->clearStyle()V

    return-void
.end method

.method public parse(Lcom/reandroid/xml/StyleDocument;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->clearSpans()V

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->getElements()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StyleItem;->parse(Lcom/reandroid/xml/StyleElement;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public parse(Lcom/reandroid/xml/StyleElement;)V
    .locals 3

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleElement;->getTagString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleElement;->getFirstChar()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleElement;->getLastChar()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/reandroid/arsc/item/StyleItem;->add(Ljava/lang/String;II)V

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleElement;->getElements()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/StyleElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StyleItem;->parse(Lcom/reandroid/xml/StyleElement;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setNull(Z)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->clearStyle()V

    return-void
.end method

.method public setStringItemInternal(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/item/StyleItem;->mStringItem:Lcom/reandroid/arsc/item/StringItem;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/reandroid/arsc/item/StyleItem;->mStringItem:Lcom/reandroid/arsc/item/StringItem;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/StyleItem;->unLinkIndexReference(Lcom/reandroid/arsc/item/StringItem;)V

    return-void

    :cond_0
    if-eqz v0, :cond_2

    if-ne p1, v0, :cond_1

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Different string item"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iput-object p1, p0, Lcom/reandroid/arsc/item/StyleItem;->mStringItem:Lcom/reandroid/arsc/item/StringItem;

    new-instance v0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;-><init>(Lcom/reandroid/arsc/item/StyleItem;)V

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    iput-object v0, p0, Lcom/reandroid/arsc/item/StyleItem;->indexReference:Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;

    return-void
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleItem;->spanList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->isNull()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    new-instance v2, Lcom/reandroid/json/JSONArray;

    invoke-direct {v2}, Lcom/reandroid/json/JSONArray;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v3, 0x0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/item/StyleSpan;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/reandroid/arsc/item/StyleSpan;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-nez v3, :cond_3

    return-object v1

    :cond_3
    sget-object p0, Lcom/reandroid/arsc/item/StyleItem;->NAME_spans:Ljava/lang/String;

    invoke-virtual {v0, p0, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Spans count = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
