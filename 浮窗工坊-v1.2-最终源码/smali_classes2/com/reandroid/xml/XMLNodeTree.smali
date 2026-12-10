.class public abstract Lcom/reandroid/xml/XMLNodeTree;
.super Lcom/reandroid/xml/XMLNode;
.source "XMLNodeTree.java"

# interfaces
.implements Lcom/reandroid/xml/base/NodeTree;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/utils/collection/SizedSupplier;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/xml/XMLNode;",
        "Lcom/reandroid/xml/base/NodeTree<",
        "Lcom/reandroid/xml/XMLNode;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/xml/XMLNode;",
        ">;",
        "Lcom/reandroid/utils/collection/SizedSupplier<",
        "Lcom/reandroid/xml/XMLNode;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/xml/XMLNode;",
            ">;"
        }
    .end annotation
.end field

.field private static final TRIM_INTERVAL:I = 0x3e8


# instance fields
.field private lastTrimSize:I

.field private mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/xml/XMLNode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 346
    invoke-static {}, Lcom/reandroid/utils/collection/ArrayCollection;->empty()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLNodeTree;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/reandroid/xml/XMLNode;-><init>()V

    .line 38
    sget-object v0, Lcom/reandroid/xml/XMLNodeTree;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    iput-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private getEndEvent()I
    .locals 0

    .line 340
    instance-of p0, p0, Lcom/reandroid/xml/XMLElement;

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$getElements$0(Ljava/lang/String;Lcom/reandroid/xml/XMLElement;)Z
    .locals 0

    .line 293
    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLElement;->equalsName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private serializeChildes(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 192
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNode;

    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLNode;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(ILcom/reandroid/xml/XMLNode;)V
    .locals 3

    const-string v0, "Duplicate node: "

    if-eqz p2, :cond_3

    if-eq p2, p0, :cond_3

    .line 122
    monitor-enter p0

    .line 123
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    sget-object v2, Lcom/reandroid/xml/XMLNodeTree;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    if-ne v1, v2, :cond_0

    .line 124
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 126
    :cond_0
    invoke-virtual {v1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 129
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->add(ILjava/lang/Object;)V

    .line 130
    invoke-virtual {p2, p0}, Lcom/reandroid/xml/XMLNode;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    .line 131
    iget-object p1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p1

    iget p2, p0, Lcom/reandroid/xml/XMLNodeTree;->lastTrimSize:I

    sub-int/2addr p1, p2

    const/16 p2, 0x3e8

    if-le p1, p2, :cond_1

    .line 132
    iget-object p1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    .line 133
    iget-object p1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p1

    iput p1, p0, Lcom/reandroid/xml/XMLNodeTree;->lastTrimSize:I

    .line 135
    :cond_1
    monitor-exit p0

    return-void

    .line 127
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 135
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public bridge synthetic add(ILcom/reandroid/xml/base/Node;)V
    .locals 0

    .line 29
    check-cast p2, Lcom/reandroid/xml/XMLNode;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLNodeTree;->add(ILcom/reandroid/xml/XMLNode;)V

    return-void
.end method

.method public add(Lcom/reandroid/xml/XMLNode;)Z
    .locals 3

    const-string v0, "Duplicate node: "

    if-eqz p1, :cond_3

    if-eq p1, p0, :cond_3

    .line 102
    monitor-enter p0

    .line 103
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    sget-object v2, Lcom/reandroid/xml/XMLNodeTree;->EMPTY:Lcom/reandroid/utils/collection/ArrayCollection;

    if-ne v1, v2, :cond_0

    .line 104
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 106
    :cond_0
    invoke-virtual {v1, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 109
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    move-result v0

    .line 110
    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLNode;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    .line 111
    iget-object p1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p1

    iget v1, p0, Lcom/reandroid/xml/XMLNodeTree;->lastTrimSize:I

    sub-int/2addr p1, v1

    const/16 v1, 0x3e8

    if-le p1, v1, :cond_1

    .line 112
    iget-object p1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    .line 113
    iget-object p1, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p1

    iput p1, p0, Lcom/reandroid/xml/XMLNodeTree;->lastTrimSize:I

    .line 115
    :cond_1
    monitor-exit p0

    return v0

    .line 107
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 116
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic add(Lcom/reandroid/xml/base/Node;)Z
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/xml/XMLNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->add(Lcom/reandroid/xml/XMLNode;)Z

    move-result p0

    return p0
.end method

.method public addAll(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/reandroid/xml/XMLNode;",
            ">;)V"
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 94
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNode;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->add(Lcom/reandroid/xml/XMLNode;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 56
    :cond_0
    monitor-enter p0

    .line 57
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    .line 58
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    const/4 v0, 0x0

    .line 59
    iput v0, p0, Lcom/reandroid/xml/XMLNodeTree;->lastTrimSize:I

    .line 60
    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0
.end method

.method public createForEvent(I)Lcom/reandroid/xml/XMLNode;
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    .line 272
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newDocType()Lcom/reandroid/xml/XMLDocType;

    move-result-object p0

    return-object p0

    .line 274
    :cond_1
    invoke-static {p1}, Lcom/reandroid/xml/XMLText;->isTextEvent(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->getOrCreateLastText()Lcom/reandroid/xml/XMLText;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v0, 0x9

    if-ne p1, v0, :cond_3

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newComment()Lcom/reandroid/xml/XMLComment;

    move-result-object p0

    return-object p0

    :cond_3
    const/16 v0, 0x8

    if-ne p1, v0, :cond_4

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newProcessingInstruction()Lcom/reandroid/xml/XMLProcessingInstruction;

    move-result-object p0

    return-object p0

    :cond_4
    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newCDSect()Lcom/reandroid/xml/XMLCDSect;

    move-result-object p0

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method abstract endSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public get(I)Lcom/reandroid/xml/XMLNode;
    .locals 1

    .line 88
    monitor-enter p0

    .line 89
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/xml/XMLNode;

    monitor-exit p0

    return-object p1

    .line 90
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public bridge synthetic get(I)Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->get(I)Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->get(I)Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    return-object p0
.end method

.method public getElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 289
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->getElements(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLElement;

    return-object p0
.end method

.method public getElements()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/xml/XMLElement;",
            ">;"
        }
    .end annotation

    .line 296
    const-class v0, Lcom/reandroid/xml/XMLElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getElements(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/XMLElement;",
            ">;"
        }
    .end annotation

    .line 292
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/xml/XMLElement;

    new-instance v1, Lcom/reandroid/xml/XMLNodeTree$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/reandroid/xml/XMLNodeTree$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getElementsReversed()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/xml/XMLElement;",
            ">;"
        }
    .end annotation

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->reversedIterator()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/xml/XMLElement;

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getLast()Lcom/reandroid/xml/XMLNode;
    .locals 1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 46
    :cond_0
    iget-object p0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLNode;

    return-object p0
.end method

.method public getLastElement()Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->getElementsReversed()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/XMLElement;

    return-object p0
.end method

.method public getOrCreateElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;
    .locals 1

    .line 240
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->getElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;

    move-result-object v0

    if-nez v0, :cond_0

    .line 242
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->newElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getOrCreateFirstText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;
    .locals 2

    .line 248
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 249
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->get(I)Lcom/reandroid/xml/XMLNode;

    move-result-object v0

    .line 250
    instance-of v1, v0, Lcom/reandroid/xml/XMLText;

    if-eqz v1, :cond_0

    .line 251
    check-cast v0, Lcom/reandroid/xml/XMLText;

    .line 252
    invoke-virtual {v0, p1}, Lcom/reandroid/xml/XMLText;->setText(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 256
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getOrCreateLastText()Lcom/reandroid/xml/XMLText;
    .locals 2

    .line 261
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->getLast()Lcom/reandroid/xml/XMLNode;

    move-result-object v0

    .line 262
    instance-of v1, v0, Lcom/reandroid/xml/XMLText;

    if-eqz v1, :cond_0

    .line 263
    check-cast v0, Lcom/reandroid/xml/XMLText;

    return-object v0

    .line 265
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newText()Lcom/reandroid/xml/XMLText;

    move-result-object p0

    return-object p0
.end method

.method public getTexts()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/xml/XMLText;",
            ">;"
        }
    .end annotation

    .line 302
    const-class v0, Lcom/reandroid/xml/XMLText;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hasChildElements()Z
    .locals 0

    .line 306
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->getElements()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->isEmpty(Ljava/util/Iterator;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hasTextNode()Z
    .locals 0

    .line 309
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->getTexts()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->isEmpty(Ljava/util/Iterator;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public indexOf(Lcom/reandroid/xml/XMLNode;)I
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public indexOfExact(Lcom/reandroid/xml/XMLNode;)I
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/XMLNode;",
            ">;"
        }
    .end annotation

    .line 67
    new-instance v0, Lcom/reandroid/utils/collection/IndexIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/IndexIterator;-><init>(Lcom/reandroid/utils/collection/SizedSupplier;)V

    return-object v0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/xml/XMLNode;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/XMLNode;",
            ">;"
        }
    .end annotation

    .line 63
    new-instance v0, Lcom/reandroid/utils/collection/IndexIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/IndexIterator;-><init>(Lcom/reandroid/utils/collection/SizedSupplier;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public move(Ljava/lang/Object;I)V
    .locals 0

    .line 162
    iget-object p0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->move(Ljava/lang/Object;I)V

    return-void
.end method

.method public newCDSect()Lcom/reandroid/xml/XMLCDSect;
    .locals 1

    .line 234
    new-instance v0, Lcom/reandroid/xml/XMLCDSect;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLCDSect;-><init>()V

    .line 235
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newComment()Lcom/reandroid/xml/XMLComment;
    .locals 1

    .line 206
    new-instance v0, Lcom/reandroid/xml/XMLComment;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLComment;-><init>()V

    .line 207
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newDocType()Lcom/reandroid/xml/XMLDocType;
    .locals 1

    .line 219
    new-instance v0, Lcom/reandroid/xml/XMLDocType;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLDocType;-><init>()V

    .line 220
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public newDocType(Ljava/lang/String;)Lcom/reandroid/xml/XMLDocType;
    .locals 0

    .line 224
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newDocType()Lcom/reandroid/xml/XMLDocType;

    move-result-object p0

    .line 225
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocType;->setName(Ljava/lang/String;)V

    return-object p0
.end method

.method public abstract newElement()Lcom/reandroid/xml/XMLElement;
.end method

.method public newElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLElement;
    .locals 0

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newElement()Lcom/reandroid/xml/XMLElement;

    move-result-object p0

    .line 215
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLElement;->setName(Ljava/lang/String;)V

    return-object p0
.end method

.method public newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLNamespace;
    .locals 0

    .line 211
    new-instance p0, Lcom/reandroid/xml/XMLNamespace;

    invoke-direct {p0, p1, p2}, Lcom/reandroid/xml/XMLNamespace;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public newProcessingInstruction()Lcom/reandroid/xml/XMLProcessingInstruction;
    .locals 1

    .line 229
    new-instance v0, Lcom/reandroid/xml/XMLProcessingInstruction;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLProcessingInstruction;-><init>()V

    .line 230
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLNodeTree;->add(Lcom/reandroid/xml/XMLNode;)Z

    return-object v0
.end method

.method public abstract newText()Lcom/reandroid/xml/XMLText;
.end method

.method public newText(Ljava/lang/String;)Lcom/reandroid/xml/XMLText;
    .locals 0

    .line 201
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->newText()Lcom/reandroid/xml/XMLText;

    move-result-object p0

    .line 202
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLText;->setText(Ljava/lang/String;)V

    return-object p0
.end method

.method protected onEndParse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onStartParse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onUnknownEvent(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    return-void
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->onStartParse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 315
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->parseInner(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 316
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->onEndParse(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method public parseInner(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    invoke-direct {p0}, Lcom/reandroid/xml/XMLNodeTree;->getEndEvent()I

    move-result v0

    .line 323
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    :goto_0
    if-eq v1, v0, :cond_1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    .line 325
    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLNodeTree;->createForEvent(I)Lcom/reandroid/xml/XMLNode;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 327
    invoke-virtual {v1, p1}, Lcom/reandroid/xml/XMLNode;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_1

    .line 329
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->onUnknownEvent(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 331
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public recursiveNodes()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/XMLNode;",
            ">;"
        }
    .end annotation

    .line 80
    new-instance v0, Lcom/reandroid/xml/XMLNodeTree$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/xml/XMLNodeTree$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/RecursiveIterator;->of(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/xml/XMLNode;
    .locals 1

    .line 153
    monitor-enter p0

    .line 154
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/xml/XMLNode;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 156
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLNode;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    .line 158
    :cond_0
    monitor-exit p0

    return-object p1

    .line 159
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->remove(I)Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    return-object p0
.end method

.method public remove(Lcom/reandroid/xml/XMLNode;)Z
    .locals 1

    .line 144
    monitor-enter p0

    if-eqz p1, :cond_0

    .line 145
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 146
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLNode;->setParentNode(Lcom/reandroid/xml/XMLNode;)V

    const/4 p1, 0x1

    .line 147
    monitor-exit p0

    return p1

    :cond_0
    const/4 p1, 0x0

    .line 149
    monitor-exit p0

    return p1

    .line 150
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public bridge synthetic remove(Lcom/reandroid/xml/base/Node;)Z
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/xml/XMLNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->remove(Lcom/reandroid/xml/XMLNode;)Z

    move-result p0

    return p0
.end method

.method public remove(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/xml/XMLNode;",
            ">;)Z"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 169
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Depreciated method"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/xml/XMLNode;",
            ">;)Z"
        }
    .end annotation

    .line 173
    monitor-enter p0

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p1

    monitor-exit p0

    return p1

    .line 175
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public reversedIterator()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/XMLNode;",
            ">;"
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNodeTree;->size()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    .line 72
    new-instance v2, Lcom/reandroid/xml/XMLNodeTree$1;

    invoke-direct {v2, p0, v1, v0}, Lcom/reandroid/xml/XMLNodeTree$1;-><init>(Lcom/reandroid/xml/XMLNodeTree;II)V

    return-object v2
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->startSerialize(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 186
    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->serializeChildes(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 187
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLNodeTree;->endSerialize(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/xml/XMLNode;",
            ">;)Z"
        }
    .end annotation

    .line 179
    monitor-enter p0

    .line 180
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/xml/XMLNodeTree;->mNodeList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->sortItems(Ljava/util/Comparator;)Z

    move-result p1

    monitor-exit p0

    return p1

    .line 181
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method abstract startSerialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
