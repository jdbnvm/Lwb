.class public Lcom/reandroid/arsc/value/plurals/PluralsBag;
.super Lcom/reandroid/arsc/value/bag/MapBag;
.source "PluralsBag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/value/bag/MapBag<",
        "Lcom/reandroid/arsc/value/AttributeType;",
        "Lcom/reandroid/arsc/value/plurals/PluralsBagItem;",
        ">;"
    }
.end annotation


# static fields
.field private static final validTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/arsc/value/ValueType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 105
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x3

    new-array v1, v1, [Lcom/reandroid/arsc/value/ValueType;

    const/4 v2, 0x0

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/reandroid/arsc/value/plurals/PluralsBag;->validTypes:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/arsc/value/Entry;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/bag/MapBag;-><init>(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public static create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/plurals/PluralsBag;
    .locals 1

    if-eqz p0, :cond_0

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    new-instance v0, Lcom/reandroid/arsc/value/plurals/PluralsBag;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;-><init>(Lcom/reandroid/arsc/value/Entry;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isPlurals(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 4

    .line 112
    invoke-static {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/plurals/PluralsBag;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 116
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 120
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 121
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 122
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    if-eqz v1, :cond_3

    .line 123
    sget-object v2, Lcom/reandroid/arsc/value/plurals/PluralsBag;->validTypes:Ljava/util/Set;

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 126
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 127
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/AttributeType;->isPlural()Z

    move-result v1

    if-nez v1, :cond_2

    :cond_3
    return v0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method protected bridge synthetic createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/bag/BagItem;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    move-result-object p0

    return-object p0
.end method

.method protected createBagItem(Lcom/reandroid/arsc/value/ResValueMap;Z)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;
    .locals 0

    if-eqz p2, :cond_0

    .line 38
    invoke-static {p1}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->copyOf(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    move-result-object p0

    return-object p0

    .line 40
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->create(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    move-result-object p0

    return-object p0
.end method

.method protected getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/AttributeType;
    .locals 1

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 61
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/AttributeType;->isPlural()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    return-object p0
.end method

.method protected bridge synthetic getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Ljava/lang/Object;
    .locals 0

    .line 30
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->getKeyFor(Lcom/reandroid/arsc/value/ResValueMap;)Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    return-object p0
.end method

.method public getQuantityString(Lcom/reandroid/arsc/value/AttributeType;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 76
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->getQuantityString(Lcom/reandroid/arsc/value/AttributeType;Lcom/reandroid/arsc/value/ResConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getQuantityString(Lcom/reandroid/arsc/value/AttributeType;Lcom/reandroid/arsc/value/ResConfig;)Ljava/lang/String;
    .locals 0

    .line 69
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 73
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->getQualityString(Lcom/reandroid/arsc/value/ResConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected newKey(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->getMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->createNext()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    goto :goto_0

    .line 50
    :cond_0
    new-instance p0, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValueMap;-><init>()V

    .line 52
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setAttributeType(Lcom/reandroid/arsc/value/AttributeType;)V

    return-object p0
.end method

.method protected bridge synthetic newKey(Ljava/lang/Object;)Lcom/reandroid/arsc/value/ResValueMap;
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->newKey(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    return-object p0
.end method

.method public setQuantityString(Lcom/reandroid/arsc/value/AttributeType;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/pool/TableStringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/item/TableString;

    invoke-static {p2}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->string(Lcom/reandroid/arsc/item/TableString;)Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->put(Ljava/lang/Object;Lcom/reandroid/arsc/value/bag/BagItem;)Lcom/reandroid/arsc/value/bag/BagItem;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->getTypeName()Ljava/lang/String;

    move-result-object v1

    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    const-string v2, " name=\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    const-string v2, "\">"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/plurals/PluralsBag;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;

    .line 96
    const-string v3, "\n    "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/plurals/PluralsBagItem;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 99
    :cond_0
    const-string p0, "\n</"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    const-string p0, ">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
