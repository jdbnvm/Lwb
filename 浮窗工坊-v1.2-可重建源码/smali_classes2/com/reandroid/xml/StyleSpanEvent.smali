.class public Lcom/reandroid/xml/StyleSpanEvent;
.super Ljava/lang/Object;
.source "StyleSpanEvent.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/xml/StyleSpanEvent;",
        ">;"
    }
.end annotation


# static fields
.field public static final TYPE_CHAR:I

.field public static final TYPE_END_TAG:I

.field public static final TYPE_START_END:I

.field public static final TYPE_START_TAG:I


# instance fields
.field private final mChar:C

.field private final span:Lcom/reandroid/xml/Span;

.field private final type:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 132
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_END:I

    const/4 v0, 0x1

    .line 133
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_TAG:I

    const/4 v0, 0x2

    .line 134
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_CHAR:I

    const/4 v0, 0x3

    .line 135
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_END_TAG:I

    return-void
.end method

.method public constructor <init>(C)V
    .locals 2

    .line 37
    sget v0, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_CHAR:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/reandroid/xml/StyleSpanEvent;-><init>(ICLcom/reandroid/xml/Span;)V

    return-void
.end method

.method public constructor <init>(ICLcom/reandroid/xml/Span;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput p1, p0, Lcom/reandroid/xml/StyleSpanEvent;->type:I

    .line 33
    iput-char p2, p0, Lcom/reandroid/xml/StyleSpanEvent;->mChar:C

    .line 34
    iput-object p3, p0, Lcom/reandroid/xml/StyleSpanEvent;->span:Lcom/reandroid/xml/Span;

    return-void
.end method

.method public constructor <init>(ILcom/reandroid/xml/Span;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/xml/StyleSpanEvent;-><init>(ICLcom/reandroid/xml/Span;)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/xml/StyleSpanEvent;)I
    .locals 4

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 89
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getType()I

    move-result v0

    .line 90
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleSpanEvent;->getType()I

    move-result v1

    .line 91
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result v2

    .line 92
    sget v3, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_CHAR:I

    if-eq v0, v3, :cond_4

    if-eq v1, v3, :cond_4

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/xml/Span;->getSpanOrder()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p1

    invoke-interface {p1}, Lcom/reandroid/xml/Span;->getSpanOrder()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    .line 96
    sget p1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_END:I

    const/4 v3, 0x1

    if-ne v0, p1, :cond_1

    .line 97
    sget p1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_END_TAG:I

    if-ne v1, p1, :cond_3

    return v3

    :cond_1
    if-ne v1, p1, :cond_2

    .line 103
    sget p1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_END_TAG:I

    if-ne v0, p1, :cond_3

    return v3

    :cond_2
    if-eqz p0, :cond_4

    if-nez v2, :cond_3

    .line 111
    sget p1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_END_TAG:I

    if-ne v0, p1, :cond_3

    neg-int p0, p0

    :cond_3
    return p0

    :cond_4
    return v2
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 25
    check-cast p1, Lcom/reandroid/xml/StyleSpanEvent;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/StyleSpanEvent;->compareTo(Lcom/reandroid/xml/StyleSpanEvent;)I

    move-result p0

    return p0
.end method

.method public getChar()C
    .locals 0

    .line 47
    iget-char p0, p0, Lcom/reandroid/xml/StyleSpanEvent;->mChar:C

    return p0
.end method

.method public getSpan()Lcom/reandroid/xml/Span;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/xml/StyleSpanEvent;->span:Lcom/reandroid/xml/Span;

    return-object p0
.end method

.method public getType()I
    .locals 0

    .line 44
    iget p0, p0, Lcom/reandroid/xml/StyleSpanEvent;->type:I

    return p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getType()I

    move-result v0

    .line 55
    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_CHAR:I

    if-ne v0, v1, :cond_0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getChar()C

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 57
    :cond_0
    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_END:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p0

    .line 59
    invoke-interface {p0}, Lcom/reandroid/xml/Span;->toElement()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getName()Ljava/lang/String;

    move-result-object v0

    .line 61
    invoke-interface {p1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    .line 63
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 64
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/xml/StyleAttribute;

    .line 65
    invoke-virtual {v1, p1}, Lcom/reandroid/xml/StyleAttribute;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 67
    :cond_1
    invoke-interface {p1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 68
    :cond_2
    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_TAG:I

    if-ne v0, v1, :cond_4

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p0

    .line 70
    invoke-interface {p0}, Lcom/reandroid/xml/Span;->toElement()Lcom/reandroid/xml/StyleElement;

    move-result-object p0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p0

    .line 73
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 74
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/StyleAttribute;

    .line 75
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/StyleAttribute;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_1

    :cond_3
    return-void

    .line 77
    :cond_4
    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_END_TAG:I

    if-ne v0, v1, :cond_5

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p0

    .line 79
    invoke-interface {p0}, Lcom/reandroid/xml/Span;->getTagName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v2, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 81
    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unknown span event: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getType()I

    move-result v0

    .line 120
    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_CHAR:I

    if-ne v0, v1, :cond_0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getChar()C

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_0
    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_TAG:I

    const-string v2, ">"

    const-string v3, "<"

    if-ne v0, v1, :cond_1

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/xml/Span;->getTagName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 126
    :cond_1
    sget v1, Lcom/reandroid/xml/StyleSpanEvent;->TYPE_START_END:I

    if-ne v0, v1, :cond_2

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/xml/Span;->getTagName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/>"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 129
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "</"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/xml/StyleSpanEvent;->getSpan()Lcom/reandroid/xml/Span;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/xml/Span;->getTagName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
