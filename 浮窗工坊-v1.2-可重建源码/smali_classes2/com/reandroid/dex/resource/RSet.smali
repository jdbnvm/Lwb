.class public Lcom/reandroid/dex/resource/RSet;
.super Ljava/lang/Object;
.source "RSet.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/resource/R;",
        ">;"
    }
.end annotation


# instance fields
.field private final rList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/resource/R;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/resource/RSet;->rList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private getRList()Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/resource/R;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object p0, p0, Lcom/reandroid/dex/resource/RSet;->rList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object p0
.end method

.method static synthetic lambda$getDeclareStyleables$0(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/dex/resource/RDeclareStyleable;)Lcom/reandroid/dex/resource/DeclareStyleable;
    .locals 0

    .line 61
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->toDeclareStyleable(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/dex/resource/DeclareStyleable;

    move-result-object p0

    return-object p0
.end method

.method public static readStyleables(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/resource/DeclareStyleable;",
            ">;"
        }
    .end annotation

    .line 104
    new-instance v0, Lcom/reandroid/dex/resource/RSet;

    invoke-direct {v0}, Lcom/reandroid/dex/resource/RSet;-><init>()V

    .line 105
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/resource/RSet;->load(Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 106
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/resource/RSet;->listDeclareStyleables(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RSet;->getRList()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    return-void
.end method

.method public getDeclareStyleables(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/DeclareStyleable;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RSet;->getRDeclareStyleables()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/resource/RSet$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/resource/RSet$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getRDeclareStyleables()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/RDeclareStyleable;",
            ">;"
        }
    .end annotation

    .line 64
    new-instance v0, Lcom/reandroid/dex/resource/RSet$1;

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/resource/RSet$1;-><init>(Lcom/reandroid/dex/resource/RSet;Ljava/util/Iterator;)V

    .line 71
    new-instance p0, Lcom/reandroid/utils/collection/UniqueIterator;

    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/R;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RSet;->getRList()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public listDeclareStyleables(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/TableBlock;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/resource/DeclareStyleable;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 55
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/RSet;->getDeclareStyleables(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    .line 56
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public load(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/reandroid/dex/resource/RSet;->rList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-static {p1}, Lcom/reandroid/dex/resource/R;->findAll(Lcom/reandroid/dex/model/DexClassRepository;)Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    const-string v0, "utf8"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v0, 0x1

    .line 91
    invoke-static {p2, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 93
    const-string v2, "resources"

    invoke-interface {p2, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 94
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/RSet;->listDeclareStyleables(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/util/List;

    move-result-object p0

    .line 95
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/resource/DeclareStyleable;

    .line 96
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/resource/DeclareStyleable;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 98
    :cond_0
    invoke-static {p2, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 99
    invoke-interface {p2, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 100
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    return-void
.end method

.method public size()I
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RSet;->getRList()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public toXml(Lcom/reandroid/arsc/chunk/TableBlock;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 83
    invoke-static {v0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/Writer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1

    .line 84
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/resource/RSet;->serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V

    .line 85
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 86
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V

    .line 87
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
