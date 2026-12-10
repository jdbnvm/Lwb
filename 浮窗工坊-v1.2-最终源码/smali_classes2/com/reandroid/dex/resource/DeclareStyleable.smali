.class public Lcom/reandroid/dex/resource/DeclareStyleable;
.super Ljava/lang/Object;
.source "DeclareStyleable.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/resource/DeclareStyleable$Attr;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/resource/DeclareStyleable;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/resource/DeclareStyleable$Attr;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_format:Ljava/lang/String;

.field public static final TAG:Ljava/lang/String;


# instance fields
.field private final attrList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/resource/DeclareStyleable$Attr;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 192
    const-string v0, "declare-styleable"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/resource/DeclareStyleable;->TAG:Ljava/lang/String;

    .line 193
    const-string v0, "format"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/resource/DeclareStyleable;->NAME_format:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/resource/DeclareStyleable;->name:Ljava/lang/String;

    .line 39
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/resource/DeclareStyleable;->attrList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method public static serialize(Ljava/util/List;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/resource/DeclareStyleable;",
            ">;",
            "Lorg/xmlpull/v1/XmlSerializer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    const-string v0, "utf8"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v0, 0x1

    .line 105
    invoke-static {p1, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 107
    const-string v2, "resources"

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 108
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/resource/DeclareStyleable;

    .line 109
    invoke-virtual {v3, p1}, Lcom/reandroid/dex/resource/DeclareStyleable;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 111
    :cond_0
    invoke-static {p1, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 112
    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 113
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/resource/DeclareStyleable$Attr;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable;->attrList:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 61
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/resource/DeclareStyleable;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/resource/DeclareStyleable;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 32
    check-cast p1, Lcom/reandroid/dex/resource/DeclareStyleable;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/DeclareStyleable;->compareTo(Lcom/reandroid/dex/resource/DeclareStyleable;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 88
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 91
    check-cast p1, Lcom/reandroid/dex/resource/DeclareStyleable;

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/resource/DeclareStyleable;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getAttrList()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/resource/DeclareStyleable;->getAttrList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getAttrList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/resource/DeclareStyleable$Attr;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable;->attrList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/reandroid/dex/resource/DeclareStyleable;->name:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getAttrList()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isEmpty()Z
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getAttrList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/DeclareStyleable$Attr;",
            ">;"
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getAttrList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    sget-object v0, Lcom/reandroid/dex/resource/DeclareStyleable;->TAG:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 69
    const-string v0, "name"

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;

    .line 71
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    .line 73
    invoke-static {p1, p0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 74
    sget-object p0, Lcom/reandroid/dex/resource/DeclareStyleable;->TAG:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public size()I
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/DeclareStyleable;->getAttrList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
