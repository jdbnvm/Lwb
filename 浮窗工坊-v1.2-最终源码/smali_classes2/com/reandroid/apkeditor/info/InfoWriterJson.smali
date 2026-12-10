.class public Lcom/reandroid/apkeditor/info/InfoWriterJson;
.super Lcom/reandroid/apkeditor/info/InfoWriter;
.source "InfoWriterJson.java"


# instance fields
.field private final mJsonObject:Lcom/reandroid/json/JSONObject;

.field private final mJsonWriter:Lcom/reandroid/json/JSONWriter;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    .line 46
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;-><init>(Ljava/io/Writer;)V

    .line 47
    new-instance v0, Lcom/reandroid/json/JSONWriter;

    invoke-direct {v0, p1}, Lcom/reandroid/json/JSONWriter;-><init>(Ljava/lang/Appendable;)V

    .line 48
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    .line 49
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    .line 51
    iput-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    return-void
.end method

.method private writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 4

    .line 171
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    .line 172
    iget-object v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v1}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "qualifiers"

    .line 173
    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "size"

    .line 174
    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "parent"

    .line 175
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

    .line 176
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    .line 177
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

    .line 178
    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V

    goto :goto_0

    .line 180
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 181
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

    .line 161
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 165
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v1, "qualifiers"

    .line 166
    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p1, "value"

    .line 167
    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-static {v0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method

.method private writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 2

    .line 184
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "name"

    .line 185
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->decodeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "id"

    .line 186
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "value"

    .line 187
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 188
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

    .line 248
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 249
    iget-object v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v1}, Lcom/reandroid/json/JSONObject;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 250
    iget-object v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    iget-object v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    .line 252
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    .line 253
    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 254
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

    .line 229
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 230
    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 233
    array-length p1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v1, p2, v0

    .line 234
    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 237
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 238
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

    .line 76
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "certificates"

    .line 77
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 78
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/block/CertificateBlock;

    .line 79
    invoke-interface {v0}, Lcom/reandroid/archive/block/CertificateBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v1

    if-eqz p2, :cond_0

    .line 81
    invoke-interface {v0}, Lcom/reandroid/archive/block/CertificateBlock;->getCertificateBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->toBase64([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "base64"

    invoke-virtual {v1, v2, v0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 83
    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    goto :goto_0

    .line 85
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

    .line 90
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p2, "name"

    .line 91
    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFileName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p2, "version"

    .line 92
    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getVersion()I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string p2, "markers"

    .line 93
    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 94
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getMarkers()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 95
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/sections/Marker;

    .line 96
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/Marker;->getJsonObject()Lcom/reandroid/json/JSONObject;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    goto :goto_0

    .line 98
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

    .line 147
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    .line 148
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 149
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 151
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

    .line 209
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 212
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    .line 213
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    .line 214
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "type"

    .line 215
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "name"

    .line 216
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    const-string v0, "entries"

    .line 217
    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    .line 218
    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    .line 220
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 221
    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 223
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 224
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

    .line 154
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 157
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

    .line 242
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonObject:Lcom/reandroid/json/JSONObject;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 243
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

    .line 192
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 195
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    const-string v0, "resource-packages"

    .line 196
    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 198
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "id"

    .line 200
    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    const-string v2, "name"

    .line 201
    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    .line 202
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    goto :goto_0

    .line 204
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 205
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

    .line 102
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    .line 103
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    .line 104
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "package"

    .line 105
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "types"

    .line 106
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    .line 108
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

    .line 109
    invoke-virtual {p0, v1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->contains(Lcom/reandroid/arsc/container/SpecTypePair;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 112
    invoke-virtual {p0, v1, p3}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeResources(Lcom/reandroid/arsc/container/SpecTypePair;Z)V

    goto :goto_0

    .line 114
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->endArray()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 115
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

    .line 118
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    .line 119
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "type"

    .line 120
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "entries"

    .line 121
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->array()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    .line 123
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p1

    .line 124
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 125
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 126
    invoke-virtual {p0, v1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V

    goto :goto_0

    .line 128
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

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {v0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "id"

    .line 136
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONWriter;->value(J)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "type"

    .line 137
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    const-string v1, "name"

    .line 138
    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    if-eqz p2, :cond_1

    .line 140
    const-string p2, "configs"

    invoke-virtual {v0, p2}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    .line 141
    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;->writeEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V

    .line 143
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

    .line 56
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 57
    const-string v1, "source"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 58
    const-string p1, "count"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 59
    const-string p1, "styles"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->countStyles()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 60
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->isSorted()Z

    move-result p1

    const-string v1, "sorted"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 61
    const-string p1, "utf8"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->isUtf8()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Z)Lcom/reandroid/json/JSONObject;

    .line 62
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->getChunkSize()I

    move-result p1

    const-string v1, "bytes"

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 63
    const-string p1, "strings"

    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 64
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

    .line 68
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoWriterJson;->mJsonWriter:Lcom/reandroid/json/JSONWriter;

    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->object()Lcom/reandroid/json/JSONWriter;

    move-result-object p0

    .line 69
    const-string v0, "source_path"

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/json/JSONWriter;->value(Ljava/lang/Object;)Lcom/reandroid/json/JSONWriter;

    .line 70
    const-string p1, "document"

    invoke-virtual {p0, p1}, Lcom/reandroid/json/JSONWriter;->key(Ljava/lang/String;)Lcom/reandroid/json/JSONWriter;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/json/JSONWriter;->value(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/json/JSONWriter;

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/json/JSONWriter;->endObject()Lcom/reandroid/json/JSONWriter;

    return-void
.end method
