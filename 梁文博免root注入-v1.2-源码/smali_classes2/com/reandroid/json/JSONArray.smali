.class public Lcom/reandroid/json/JSONArray;
.super Lcom/reandroid/json/JSONItem;

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/json/JSONItem;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private final myArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/json/JSONItem;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/json/JSONItem;-><init>()V

    if-ltz p1, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-void

    :cond_0
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "JSONArray initial capacity cannot be negative."

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Lcom/reandroid/json/JSONArray;)V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/json/JSONItem;-><init>()V

    if-nez p1, :cond_0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/json/JSONTokener;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/json/JSONArray;-><init>()V

    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->nextClean()C

    move-result v0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_6

    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->nextClean()C

    move-result v0

    const-string v1, "Expected a \',\' or \']\'"

    if-eqz v0, :cond_5

    const/16 v2, 0x5d

    if-eq v0, v2, :cond_4

    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->back()V

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->nextClean()C

    move-result v0

    const/16 v3, 0x2c

    if-ne v0, v3, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->back()V

    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    sget-object v4, Lcom/reandroid/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->back()V

    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->nextClean()C

    move-result v0

    if-eqz v0, :cond_3

    if-eq v0, v3, :cond_1

    if-eq v0, v2, :cond_4

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->nextClean()C

    move-result v0

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_4

    invoke-virtual {p1}, Lcom/reandroid/json/JSONTokener;->back()V

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_3
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_4
    return-void

    :cond_5
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_6
    const-string p0, "A JSONArray text must start with \'[\'"

    invoke-virtual {p1, p0}, Lcom/reandroid/json/JSONTokener;->syntaxError(Ljava/lang/String;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/common/FileChannelInputStream;

    invoke-direct {v0, p1}, Lcom/reandroid/common/FileChannelInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/io/InputStream;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/json/JSONTokener;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONArray;-><init>(Lcom/reandroid/json/JSONTokener;)V

    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    new-instance v0, Lcom/reandroid/json/JSONTokener;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONArray;-><init>(Lcom/reandroid/json/JSONTokener;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/json/JSONArray;-><init>()V

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/lang/Iterable;Z)V

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/json/JSONArray;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/lang/Object;Z)V

    return-void

    :cond_0
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "JSONArray initial value should be a string or collection or array."

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/json/JSONTokener;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/reandroid/json/JSONArray;-><init>(Lcom/reandroid/json/JSONTokener;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/json/JSONItem;-><init>()V

    if-nez p1, :cond_0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/util/Collection;Z)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->trimToSize()V

    return-void
.end method

.method private addAll(Ljava/lang/Iterable;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/json/JSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_1

    :cond_1
    return-void
.end method

.method private addAll(Ljava/lang/Object;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->ensureCapacity(I)V

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/json/JSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v1, v0, :cond_1

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    instance-of v0, p1, Lcom/reandroid/json/JSONArray;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    check-cast p1, Lcom/reandroid/json/JSONArray;

    iget-object p1, p1, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_3
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_4

    check-cast p1, Ljava/util/Collection;

    invoke-direct {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/util/Collection;Z)V

    return-void

    :cond_4
    instance-of v0, p1, Ljava/lang/Iterable;

    if-eqz v0, :cond_5

    check-cast p1, Ljava/lang/Iterable;

    invoke-direct {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/lang/Iterable;Z)V

    return-void

    :cond_5
    new-instance p0, Lcom/reandroid/json/JSONException;

    const-string p1, "JSONArray initial value should be a string or collection or array."

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private addAll(Ljava/util/Collection;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;Z)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->ensureCapacity(I)V

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/json/JSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static wrongValueFormatException(ILjava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;
    .locals 3

    new-instance v0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "] is not a "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p3}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;
    .locals 3

    new-instance v0, Lcom/reandroid/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "] is not a "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p2}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "JSONArray["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "] not found."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getArrayList()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getBigDecimal(I)Ljava/math/BigDecimal;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/json/JSONObject;->objectToBigDecimal(Ljava/lang/Object;Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const-string v1, "BigDecimal"

    invoke-static {p1, v1, p0, v0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getBigInteger(I)Ljava/math/BigInteger;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/json/JSONObject;->objectToBigInteger(Ljava/lang/Object;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const-string v1, "BigInteger"

    invoke-static {p1, v1, p0, v0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getBoolean(I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    const-string v2, "false"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/String;

    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    const-string p0, "boolean"

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public getDouble(I)D
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    return-wide p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    move-exception p0

    const-string v0, "double"

    invoke-static {p1, v0, p0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getEnum(Ljava/lang/Class;I)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;I)TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->optEnum(Ljava/lang/Class;I)Ljava/lang/Enum;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "enum of type "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getFloat(I)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const-string v0, "float"

    invoke-static {p1, v0, p0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getInt(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const-string v0, "int"

    invoke-static {p1, v0, p0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getJSONArray(I)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/json/JSONArray;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/json/JSONArray;

    return-object p0

    :cond_0
    const-string p0, "JSONArray"

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getJSONObject(I)Lcom/reandroid/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/json/JSONObject;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/json/JSONObject;

    return-object p0

    :cond_0
    const-string p0, "JSONObject"

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getLong(I)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    return-wide p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    move-exception p0

    const-string v0, "long"

    invoke-static {p1, v0, p0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getNumber(I)Ljava/lang/Number;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    :try_start_0
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/json/JSONObject;->stringToNumber(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "number"

    invoke-static {p1, v0, p0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    const-string p0, "String"

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lcom/reandroid/json/JSONArray;->wrongValueFormatException(ILjava/lang/String;Ljava/lang/Throwable;)Lcom/reandroid/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public isEmpty()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public isNull(I)Z
    .locals 1

    sget-object v0, Lcom/reandroid/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public join(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/json/JSONObject;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/json/JSONObject;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public length()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public opt(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public optBigDecimal(ILjava/math/BigDecimal;)Ljava/math/BigDecimal;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/reandroid/json/JSONObject;->objectToBigDecimal(Ljava/lang/Object;Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object p0

    return-object p0
.end method

.method public optBigInteger(ILjava/math/BigInteger;)Ljava/math/BigInteger;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/reandroid/json/JSONObject;->objectToBigInteger(Ljava/lang/Object;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0
.end method

.method public optBoolean(I)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optBoolean(IZ)Z

    move-result p0

    return p0
.end method

.method public optBoolean(IZ)Z
    .locals 0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->getBoolean(I)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p2
.end method

.method public optDouble(I)D
    .locals 2

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/json/JSONArray;->optDouble(ID)D

    move-result-wide p0

    return-wide p0
.end method

.method public optDouble(ID)D
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    if-nez p0, :cond_0

    return-wide p2

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    return-wide p0
.end method

.method public optEnum(Ljava/lang/Class;I)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;I)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/json/JSONArray;->optEnum(Ljava/lang/Class;ILjava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p0

    return-object p0
.end method

.method public optEnum(Ljava/lang/Class;ILjava/lang/Enum;)Ljava/lang/Enum;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;ITE;)TE;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    sget-object p2, Lcom/reandroid/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p2

    if-eqz p2, :cond_0

    check-cast p0, Ljava/lang/Enum;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    return-object p3
.end method

.method public optFloat(I)F
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optFloat(IF)F

    move-result p0

    return p0
.end method

.method public optFloat(IF)F
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    if-nez p0, :cond_0

    return p2

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method public optInt(I)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optInt(II)I

    move-result p0

    return p0
.end method

.method public optInt(II)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    if-nez p0, :cond_0

    return p2

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public optJSONArray(I)Lcom/reandroid/json/JSONArray;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lcom/reandroid/json/JSONArray;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/reandroid/json/JSONArray;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public optJSONObject(I)Lcom/reandroid/json/JSONObject;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lcom/reandroid/json/JSONObject;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/reandroid/json/JSONObject;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public optLong(I)J
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/json/JSONArray;->optLong(IJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public optLong(IJ)J
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    if-nez p0, :cond_0

    return-wide p2

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method public optNumber(I)Ljava/lang/Number;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    return-object p0
.end method

.method public optNumber(ILjava/lang/Number;)Ljava/lang/Number;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lcom/reandroid/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    return-object p0

    :cond_0
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_1

    :try_start_0
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/reandroid/json/JSONObject;->stringToNumber(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    return-object p2
.end method

.method public optQuery(Lcom/reandroid/json/JSONPointer;)Ljava/lang/Object;
    .locals 0

    :try_start_0
    invoke-virtual {p1, p0}, Lcom/reandroid/json/JSONPointer;->queryFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Lcom/reandroid/json/JSONPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public optQuery(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    new-instance v0, Lcom/reandroid/json/JSONPointer;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONPointer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONArray;->optQuery(Lcom/reandroid/json/JSONPointer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public optString(I)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public optString(ILjava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lcom/reandroid/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p2

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public put(D)Lcom/reandroid/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(F)Lcom/reandroid/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(I)Lcom/reandroid/json/JSONArray;
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(ID)Lcom/reandroid/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(IF)Lcom/reandroid/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(II)Lcom/reandroid/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(IJ)Lcom/reandroid/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-ltz p1, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    invoke-static {p2}, Lcom/reandroid/json/JSONObject;->testValidity(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-ne p1, v0, :cond_1

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_1
    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->ensureCapacity(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-eq p1, v0, :cond_2

    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    sget-object v1, Lcom/reandroid/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance p0, Lcom/reandroid/json/JSONException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "JSONArray["

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "] not found."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public put(ILjava/util/Collection;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/reandroid/json/JSONArray;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p2}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(ILjava/util/Map;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "**>;)",
            "Lcom/reandroid/json/JSONArray;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p2}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    return-object p0
.end method

.method public put(IZ)Lcom/reandroid/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-eqz p2, :cond_0

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(J)Lcom/reandroid/json/JSONArray;
    .locals 0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;
    .locals 1

    invoke-static {p1}, Lcom/reandroid/json/JSONObject;->testValidity(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public put(Ljava/util/Collection;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/reandroid/json/JSONArray;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(Ljava/util/Map;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;)",
            "Lcom/reandroid/json/JSONArray;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public put(Z)Lcom/reandroid/json/JSONArray;
    .locals 0

    if-eqz p1, :cond_0

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Lcom/reandroid/json/JSONArray;)Lcom/reandroid/json/JSONArray;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public putAll(Ljava/lang/Iterable;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Lcom/reandroid/json/JSONArray;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/lang/Iterable;Z)V

    return-object p0
.end method

.method public putAll(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/lang/Object;Z)V

    return-object p0
.end method

.method public putAll(Ljava/util/Collection;)Lcom/reandroid/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcom/reandroid/json/JSONArray;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/json/JSONArray;->addAll(Ljava/util/Collection;Z)V

    return-object p0
.end method

.method public query(Lcom/reandroid/json/JSONPointer;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/json/JSONPointer;->queryFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public query(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    new-instance v0, Lcom/reandroid/json/JSONPointer;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONPointer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONArray;->query(Lcom/reandroid/json/JSONPointer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public similar(Ljava/lang/Object;)Z
    .locals 6

    instance-of v0, p1, Lcom/reandroid/json/JSONArray;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v2

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_6

    iget-object v3, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p1, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eq v3, v4, :cond_5

    if-nez v3, :cond_2

    return v1

    :cond_2
    instance-of v5, v3, Lcom/reandroid/json/JSONObject;

    if-eqz v5, :cond_3

    check-cast v3, Lcom/reandroid/json/JSONObject;

    invoke-virtual {v3, v4}, Lcom/reandroid/json/JSONObject;->similar(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v1

    :cond_3
    instance-of v5, v3, Lcom/reandroid/json/JSONArray;

    if-eqz v5, :cond_4

    check-cast v3, Lcom/reandroid/json/JSONArray;

    invoke-virtual {v3, v4}, Lcom/reandroid/json/JSONArray;->similar(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v1

    :cond_4
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v1

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method public sort(Ljava/util/Comparator;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    return-void
.end method

.method public toJSONObject(Lcom/reandroid/json/JSONArray;)Lcom/reandroid/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/json/JSONArray;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/json/JSONObject;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public toList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    sget-object v2, Lcom/reandroid/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    instance-of v2, v1, Lcom/reandroid/json/JSONArray;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {v1}, Lcom/reandroid/json/JSONArray;->toList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    instance-of v2, v1, Lcom/reandroid/json/JSONObject;

    if-eqz v2, :cond_1

    check-cast v1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {v1}, Lcom/reandroid/json/JSONObject;->toMap()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public trimToSize()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->trimToSize()V

    return-void
.end method

.method public write(Ljava/io/Writer;II)Ljava/io/Writer;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/json/JSONException;
        }
    .end annotation

    const/16 v0, 0x5b

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    add-int v0, p3, p2

    iget-object p0, p0, Lcom/reandroid/json/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0xa

    if-ge v2, v1, :cond_2

    if-eqz v3, :cond_0

    const/16 v3, 0x2c

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    :cond_0
    if-lez p2, :cond_1

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(I)V

    :cond_1
    invoke-static {p1, v0}, Lcom/reandroid/json/JSONArray;->indent(Ljava/io/Writer;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v3, p2, v0}, Lcom/reandroid/json/JSONArray;->writeValue(Ljava/io/Writer;Ljava/lang/Object;II)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_2
    new-instance p1, Lcom/reandroid/json/JSONException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unable to write JSONArray value at index: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_2
    if-eqz v3, :cond_4

    if-lez p2, :cond_3

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(I)V

    :cond_3
    invoke-static {p1, p3}, Lcom/reandroid/json/JSONArray;->indent(Ljava/io/Writer;I)V

    :cond_4
    const/16 p0, 0x5d

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    return-object p1

    :catch_1
    move-exception p0

    new-instance p1, Lcom/reandroid/json/JSONException;

    invoke-direct {p1, p0}, Lcom/reandroid/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
