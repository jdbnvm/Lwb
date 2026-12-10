.class public Lcom/reandroid/dex/resource/RStyleableType;
.super Lcom/reandroid/dex/resource/RTypeItem;
.source "RStyleableType.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/resource/RTypeItem;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/resource/RStyleableItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClass;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RTypeItem;-><init>(Lcom/reandroid/dex/model/DexClass;)V

    return-void
.end method

.method private isEntriesValid()Z
    .locals 6

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/resource/RStyleableItem;

    .line 85
    invoke-virtual {v4}, Lcom/reandroid/dex/resource/RStyleableItem;->isValid()Z

    move-result v5

    if-nez v5, :cond_0

    return v1

    .line 88
    :cond_0
    instance-of v4, v4, Lcom/reandroid/dex/resource/RStyleableIndex;

    if-eqz v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz v2, :cond_3

    if-eqz v3, :cond_3

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    add-int/2addr v2, v3

    if-ne p0, v2, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    return v1
.end method


# virtual methods
.method public appendJavaEntries(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/resource/RStyleableItem;

    .line 103
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 104
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/resource/RStyleableItem;->appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method create(Lcom/reandroid/dex/model/DexField;)Lcom/reandroid/dex/resource/RStyleableItem;
    .locals 2

    .line 51
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->isPublic()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->isStatic()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    .line 55
    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 56
    new-instance p0, Lcom/reandroid/dex/resource/RStyleableIndex;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RStyleableIndex;-><init>(Lcom/reandroid/dex/model/DexField;)V

    return-object p0

    .line 58
    :cond_0
    sget-object v1, Lcom/reandroid/dex/resource/RDeclareStyleable;->INT_ARRAY:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 59
    new-instance p0, Lcom/reandroid/dex/resource/RDeclareStyleable;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RDeclareStyleable;-><init>(Lcom/reandroid/dex/model/DexField;)V

    return-object p0

    :cond_1
    return-object v0
.end method

.method public getRDeclareStyleables()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/RDeclareStyleable;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-class v0, Lcom/reandroid/dex/resource/RDeclareStyleable;

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isValid()Z
    .locals 3

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 70
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->declaredMethods()Ljava/util/Iterator;

    move-result-object v0

    .line 71
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 72
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/DexMethod;

    .line 73
    invoke-virtual {v1}, Lcom/reandroid/dex/model/DexMethod;->isConstructor()Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 77
    :cond_2
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RStyleableType;->isEntriesValid()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/RStyleableItem;",
            ">;"
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/resource/RStyleableType$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/resource/RStyleableType$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/resource/RStyleableType;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    const-string v0, "utf8"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v0, 0x1

    .line 110
    invoke-static {p2, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 112
    const-string v2, "resources"

    invoke-interface {p2, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RStyleableType;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/resource/RStyleableItem;

    .line 114
    invoke-virtual {v3, p1, p2}, Lcom/reandroid/dex/resource/RStyleableItem;->serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 116
    :cond_0
    invoke-static {p2, v0}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 117
    invoke-interface {p2, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
