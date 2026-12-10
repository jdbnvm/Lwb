.class public Lcom/reandroid/apkeditor/info/InfoWriterJson;
.super Lcom/reandroid/apkeditor/info/InfoWriter;


# instance fields
.field private final mJsonObject:Lcom/reandroid/json/JSONObject;

.field private final mJsonWriter:Lcom/reandroid/json/JSONWriter;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;-><init>(Ljava/io/Writer;)V

    new-instance v0, Lcom/reandroid/json/JSONWriter;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONWriter;-><init>(Ljava/lang/Appendable;)V

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    iput-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    return-void
.end method

.method private writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v1}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "qualifiers"

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "size"

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "parent"

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentId()I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    const-string v1, "bag"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->getChildes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method private writeResEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v1, "qualifiers"

    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p1, "value"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-static {v0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method private writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 2

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "name"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->decodeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "id"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "value"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method


# virtual methods
.method public flush()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->getWriter()Ljava/io/Writer;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v1}, Lcom/reandroid/json/JSONObject;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    iget-object v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    :cond_0
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public writeArray(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    array-length p1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v1, p2, v0

    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method public writeCertificates(Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/block/CertificateBlock;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "certificates"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/block/CertificateBlock;

    invoke-interface {v0}, Lcom/reandroid/archive/block/CertificateBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    if-eqz p2, :cond_0

    invoke-interface {v0}, Lcom/reandroid/archive/block/CertificateBlock;->getCertificateBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->toBase64([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "base64"

    invoke-virtual {v1, v2, v0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method public writeDexInfo(Lcom/reandroid/dex/model/DexFile;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p2, "name"

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFileName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p2, "version"

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getVersion()I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p2, "markers"

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getMarkers()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/sections/Marker;

    invoke-virtual {p2}, Lcom/reandroid/dex/sections/Marker;->getJsonObject()Lcom/reandroid/json/JSONObject;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method public writeEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method public writeEntries(Ljava/lang/String;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    const-string v0, "entries"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    :cond_1
    return-void
.end method

.method public writeEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeResEntry(Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->getWriter()Ljava/io/Writer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public writePackageNames(Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "resource-packages"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    :cond_1
    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/chunk/PackageBlock;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "package"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "types"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, v1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->contains(Lcom/reandroid/arsc/container/SpecTypePair;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1, p3}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeResources(Lcom/reandroid/arsc/container/SpecTypePair;Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/container/SpecTypePair;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "entries"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    invoke-virtual {p0, v1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    if-eqz p2, :cond_1

    const-string p2, "configs"

    invoke-virtual {v0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method public writeStringPool(Ljava/lang/String;Lcom/reandroid/arsc/pool/StringPool;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    const-string v1, "source"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    const-string p1, "count"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    const-string p1, "styles"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->countStyles()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->isSorted()Z

    move-result p1

    const-string v1, "sorted"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    const-string p1, "utf8"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->isUtf8()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->getChunkSize()I

    move-result p1

    const-string v1, "bytes"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    const-string p1, "strings"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    const-string p1, "string_pool"

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-void
.end method

.method public writeXmlDocument(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "source_path"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    const-string p1, "document"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method
