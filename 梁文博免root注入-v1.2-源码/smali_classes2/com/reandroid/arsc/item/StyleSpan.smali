.class public Lcom/reandroid/arsc/item/StyleSpan;
.super Lcom/reandroid/arsc/item/BlockItem;

# interfaces
.implements Lcom/reandroid/xml/Span;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/BlockItem;",
        "Lcom/reandroid/xml/Span;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_first:Ljava/lang/String;

.field public static final NAME_last:Ljava/lang/String;

.field public static final NAME_tag:Ljava/lang/String;


# instance fields
.field private final firstChar:Lcom/reandroid/arsc/item/IndirectInteger;

.field private final lastChar:Lcom/reandroid/arsc/item/IndirectInteger;

.field private final stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "tag"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StyleSpan;->NAME_tag:Ljava/lang/String;

    const-string v0, "first"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StyleSpan;->NAME_first:Ljava/lang/String;

    const-string v0, "last"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StyleSpan;->NAME_last:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    new-instance v0, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;-><init>(Lcom/reandroid/arsc/item/StyleSpan;)V

    iput-object v0, p0, Lcom/reandroid/arsc/item/StyleSpan;->stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/arsc/item/StyleSpan;->firstChar:Lcom/reandroid/arsc/item/IndirectInteger;

    new-instance v0, Lcom/reandroid/arsc/item/IndirectInteger;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/item/IndirectInteger;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    iput-object v0, p0, Lcom/reandroid/arsc/item/StyleSpan;->lastChar:Lcom/reandroid/arsc/item/IndirectInteger;

    return-void
.end method


# virtual methods
.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleSpan;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/item/StyleSpan;->NAME_tag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StyleSpan;->setString(Ljava/lang/String;)V

    sget-object v0, Lcom/reandroid/arsc/item/StyleSpan;->NAME_first:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StyleSpan;->setFirstChar(I)V

    sget-object v0, Lcom/reandroid/arsc/item/StyleSpan;->NAME_last:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleSpan;->setLastChar(I)V

    return-void
.end method

.method public getFirstChar()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->firstChar:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result p0

    return p0
.end method

.method public getLastChar()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->lastChar:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IndirectInteger;->get()I

    move-result p0

    return p0
.end method

.method public getSpanAttributes()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/Span;->splitAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSpanOrder()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getIndex()I

    move-result p0

    return p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTagName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/Span;->splitTagName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method link()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->link()V

    return-void
.end method

.method onRemoved()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/item/StyleSpan;->stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->unlink()V

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->set(I)V

    return-void
.end method

.method public setFirstChar(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->firstChar:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IndirectInteger;->set(I)V

    return-void
.end method

.method public setLastChar(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->lastChar:Lcom/reandroid/arsc/item/IndirectInteger;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IndirectInteger;->set(I)V

    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/item/StyleSpan;->stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    sget-object v1, Lcom/reandroid/arsc/item/StyleSpan;->NAME_tag:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/item/StyleSpan;->NAME_first:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getFirstChar()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    sget-object v1, Lcom/reandroid/arsc/item/StyleSpan;->NAME_last:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getLastChar()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/arsc/item/StyleSpan;->stringReference:Lcom/reandroid/arsc/item/StyleSpan$SpanStringReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getFirstChar()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleSpan;->getLastChar()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
