.class public Lcom/reandroid/apkeditor/info/InfoWriterXml;
.super Lcom/reandroid/apkeditor/info/InfoWriter;
.source "InfoWriterXml.java"


# static fields
.field private static final INDENT:I = 0x3

.field private static final TAG_INFO:Ljava/lang/String; = "info"


# instance fields
.field private mIndent:I

.field private mSerializer:Lcom/reandroid/xml/kxml2/KXmlSerializer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;-><init>(Ljava/io/Writer;)V

    return-void
.end method

.method private getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 456
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mSerializer:Lcom/reandroid/xml/kxml2/KXmlSerializer;

    if-eqz v0, :cond_0

    return-object v0

    .line 460
    :cond_0
    new-instance v0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    invoke-direct {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;-><init>()V

    .line 461
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getWriter()Ljava/io/Writer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 462
    const-string v1, "utf-8"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v1, 0x0

    .line 463
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 464
    const-string v1, "info"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 465
    iput-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mSerializer:Lcom/reandroid/xml/kxml2/KXmlSerializer;

    return-object v0
.end method

.method static synthetic lambda$writeCertificates$0(ZLcom/reandroid/archive/block/CertificateBlock;)Ljava/lang/String;
    .locals 1

    .line 115
    invoke-interface {p1}, Lcom/reandroid/archive/block/CertificateBlock;->printCertificate()Ljava/lang/String;

    move-result-object v0

    if-eqz p0, :cond_0

    .line 117
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {p1}, Lcom/reandroid/archive/block/CertificateBlock;->getCertificateBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->toBase64([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method private newSerializer()Lorg/xmlpull/v1/XmlSerializer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 469
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mSerializer:Lcom/reandroid/xml/kxml2/KXmlSerializer;

    if-eqz v0, :cond_0

    .line 471
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 473
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 474
    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    .line 475
    new-instance v0, Lcom/reandroid/xml/kxml2/KXmlSerializer;

    invoke-direct {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;-><init>()V

    .line 476
    invoke-interface {v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 477
    sget-object p0, Lcom/reandroid/xml/XMLUtil;->FEATURE_INDENT_OUTPUT:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/reandroid/xml/XMLUtil;->setFeatureSafe(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V

    return-object v0
.end method

.method private writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 314
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 315
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 316
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v3, 0x0

    .line 317
    const-string v4, "bag"

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 319
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object v5

    check-cast v5, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {v5}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentId()I

    move-result v5

    invoke-static {v5}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v5

    .line 318
    const-string v6, "parent"

    invoke-virtual {v0, v3, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 320
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p1

    .line 321
    invoke-virtual {p1}, Lcom/reandroid/arsc/array/ResValueMapArray;->getChildes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/arsc/value/ResValueMap;

    .line 322
    invoke-direct {p0, v5}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V

    goto :goto_0

    .line 324
    :cond_0
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 325
    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 327
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    return-void
.end method

.method private writeDexLayout(Lcom/reandroid/xml/kxml2/KXmlSerializer;Lcom/reandroid/dex/model/DexLayout;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    iget v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v0, v0, 0x2

    .line 151
    iput v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 153
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->isMultiLayoutEntry()Z

    move-result v1

    const-string v2, "layout"

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 154
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 155
    invoke-virtual {p1, v3, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 156
    iget v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v0, v0, 0x2

    .line 157
    iput v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 159
    const-string v1, "name"

    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v1, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 160
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getVersion()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "version"

    invoke-virtual {p1, v3, v4, v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 162
    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getMarkers()Ljava/util/Iterator;

    move-result-object v4

    invoke-static {v4}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v4

    .line 163
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-eqz v5, :cond_1

    .line 164
    const-string v5, "markers"

    invoke-interface {v4}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v5, v4}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 166
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeSectionInfo(Lcom/reandroid/xml/kxml2/KXmlSerializer;Lcom/reandroid/dex/model/DexLayout;)V

    add-int/lit8 p2, v0, -0x2

    .line 168
    iput p2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    if-eqz v1, :cond_2

    .line 170
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 171
    invoke-virtual {p1, v3, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v0, v0, -0x4

    .line 173
    iput v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    :cond_2
    return-void
.end method

.method private writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 448
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    const/16 v1, 0x20

    .line 451
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 453
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private writeResEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 301
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 302
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 303
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 304
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v2, 0x0

    .line 305
    const-string v3, "value"

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 306
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/reandroid/arsc/value/ValueType;->name()Ljava/lang/String;

    move-result-object v4

    const-string v5, "type"

    invoke-virtual {v0, v2, v5, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 307
    invoke-static {p1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 308
    invoke-virtual {v0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 310
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    return-void
.end method

.method private writeSectionInfo(Lcom/reandroid/xml/kxml2/KXmlSerializer;Lcom/reandroid/dex/model/DexLayout;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexLayout;->getSectionInfo()Ljava/util/Iterator;

    move-result-object p2

    .line 178
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 181
    :cond_0
    iget v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 182
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v1, 0x0

    .line 183
    const-string v2, "dex-sections"

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 184
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 185
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexSectionInfo;

    add-int/lit8 v4, v0, 0x2

    .line 186
    invoke-direct {p0, p1, v4}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 187
    const-string v4, "section"

    invoke-virtual {p1, v1, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 188
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexSectionInfo;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v5

    invoke-virtual {v5}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "name"

    invoke-virtual {p1, v1, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 189
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexSectionInfo;->getCount()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "count"

    invoke-virtual {p1, v1, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 190
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexSectionInfo;->getOffset()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "offset"

    invoke-virtual {p1, v1, v5, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 191
    invoke-virtual {p1, v1, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 193
    :cond_1
    iput v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 194
    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 195
    invoke-virtual {p1, v1, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 331
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 332
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 333
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v2, 0x0

    .line 334
    const-string v3, "value"

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 336
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v4

    invoke-static {v4}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v4

    .line 335
    const-string v5, "name"

    invoke-virtual {v0, v2, v5, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 337
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/reandroid/arsc/value/ValueType;->name()Ljava/lang/String;

    move-result-object v4

    const-string v5, "type"

    invoke-virtual {v0, v2, v5, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 338
    invoke-static {p1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 339
    invoke-virtual {v0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 341
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    return-void
.end method


# virtual methods
.method public flush()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mSerializer:Lcom/reandroid/xml/kxml2/KXmlSerializer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 440
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v2, 0x0

    .line 441
    const-string v3, "info"

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 442
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endDocument()V

    .line 443
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 444
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    :cond_0
    return-void
.end method

.method public writeArray(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    .line 397
    :cond_0
    iget v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    if-nez v0, :cond_1

    const/4 v0, 0x3

    .line 401
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v1

    .line 402
    invoke-direct {p0, v1, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v2, 0x0

    .line 403
    invoke-virtual {v1, v2, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 404
    array-length v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "count"

    invoke-virtual {v1, v2, v4, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v3, v0, 0x2

    .line 406
    array-length v4, p2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, p2, v5

    .line 407
    invoke-static {v6}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2

    .line 409
    const-string v6, ""

    .line 411
    :cond_2
    invoke-direct {p0, v1, v3}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 412
    const-string v7, "item"

    invoke-virtual {v1, v2, v7}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 413
    invoke-virtual {v1, v6}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 414
    invoke-virtual {v1, v2, v7}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 417
    :cond_3
    invoke-direct {p0, v1, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 418
    invoke-virtual {v1, v2, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 419
    invoke-virtual {v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    return-void
.end method

.method public writeCertificates(Ljava/util/List;Z)V
    .locals 2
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

    .line 114
    new-instance v0, Lcom/reandroid/utils/collection/ComputeList;

    new-instance v1, Lcom/reandroid/apkeditor/info/InfoWriterXml$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterXml$$ExternalSyntheticLambda0;-><init>(Z)V

    invoke-direct {v0, p1, v1}, Lcom/reandroid/utils/collection/ComputeList;-><init>(Ljava/util/List;Ljava/util/function/Function;)V

    .line 121
    const-string p1, "certificates"

    invoke-interface {v0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public writeDexInfo(Lcom/reandroid/dex/model/DexFile;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object p2

    .line 126
    iget v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v0, v0, 0x2

    .line 127
    iput v0, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 128
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v1, 0x0

    .line 129
    const-string v2, "dex"

    invoke-virtual {p2, v1, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 131
    const-string v3, "name"

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFileName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v1, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getVersion()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "version"

    invoke-virtual {p2, v1, v4, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 133
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->isMultiLayout()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 134
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v3

    .line 135
    const-string v4, "layouts"

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v1, v4, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    .line 137
    invoke-virtual {p1, v4}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v5

    invoke-direct {p0, p2, v5}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeDexLayout(Lcom/reandroid/xml/kxml2/KXmlSerializer;Lcom/reandroid/dex/model/DexLayout;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v3

    if-eqz v3, :cond_1

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeDexLayout(Lcom/reandroid/xml/kxml2/KXmlSerializer;Lcom/reandroid/dex/model/DexLayout;)V

    goto :goto_1

    .line 142
    :cond_1
    const-string p1, "EMPTY DEX"

    invoke-virtual {p2, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 144
    :cond_2
    :goto_1
    invoke-direct {p0, p2, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 145
    invoke-virtual {p2, v1, v2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 146
    iget p1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 p1, p1, -0x2

    .line 147
    iput p1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    return-void
.end method

.method public writeEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 275
    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeEntries(Ljava/lang/String;Ljava/util/List;)V
    .locals 6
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

    .line 370
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 373
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 375
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v1

    const/4 v2, 0x3

    .line 376
    invoke-direct {p0, v1, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v3, 0x0

    .line 377
    invoke-virtual {v1, v3, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 378
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "count"

    invoke-virtual {v1, v3, v5, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 379
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result v4

    invoke-static {v4}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v1, v3, v5, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 380
    const-string v4, "type"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v4, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 381
    const-string v4, "name"

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v4, v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 383
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 384
    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 387
    :cond_0
    invoke-direct {p0, v1, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 388
    invoke-virtual {v1, v3, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 389
    invoke-virtual {v1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    :cond_1
    return-void
.end method

.method public writeEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 280
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 281
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 282
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v3, 0x0

    .line 283
    const-string v4, "config"

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 285
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v5

    .line 284
    const-string v6, "qualifiers"

    invoke-virtual {v0, v3, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 286
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 287
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 289
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeResEntry(Lcom/reandroid/arsc/value/Entry;)V

    .line 291
    :goto_0
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 292
    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 294
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    return-void
.end method

.method public writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 424
    invoke-static {p2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 428
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    const/4 v1, 0x3

    .line 429
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 p0, 0x0

    .line 430
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 431
    invoke-virtual {v0, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 432
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 433
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    return-void
.end method

.method public writePackageNames(Ljava/util/Collection;)V
    .locals 8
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

    .line 345
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 349
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    const/4 v1, 0x3

    .line 350
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v2, 0x0

    .line 351
    const-string v3, "resource-packages"

    invoke-virtual {v0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 352
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "count"

    invoke-virtual {v0, v2, v5, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 354
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/chunk/PackageBlock;

    const/4 v5, 0x5

    .line 355
    invoke-direct {p0, v0, v5}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 356
    const-string v5, "package"

    invoke-virtual {v0, v2, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 358
    invoke-virtual {v4}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v6

    int-to-byte v6, v6

    invoke-static {v6}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v6

    .line 357
    const-string v7, "id"

    invoke-virtual {v0, v2, v7, v6}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 359
    const-string v6, "name"

    .line 360
    invoke-virtual {v4}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v4

    .line 359
    invoke-virtual {v0, v2, v6, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 361
    invoke-virtual {v0, v2, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 364
    :cond_0
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 365
    invoke-virtual {v0, v2, v3}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 366
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    :cond_1
    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/List;Z)V
    .locals 7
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

    .line 199
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 200
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 201
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 202
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v3, 0x0

    .line 203
    const-string v4, "package"

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 204
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v5

    int-to-byte v5, v5

    invoke-static {v5}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v5

    const-string v6, "id"

    invoke-virtual {v0, v3, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 205
    const-string v5, "name"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v3, v5, v6}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 206
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    .line 208
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 209
    invoke-virtual {p0, v5, p2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->contains(Lcom/reandroid/arsc/container/SpecTypePair;Ljava/util/List;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 212
    invoke-virtual {p0, v5, p3}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeResources(Lcom/reandroid/arsc/container/SpecTypePair;Z)V

    goto :goto_0

    .line 215
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 217
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 218
    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/container/SpecTypePair;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 222
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 223
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 224
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v3, 0x0

    .line 225
    const-string v4, "type"

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 227
    const-string v5, "name"

    .line 228
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object v6

    .line 227
    invoke-virtual {v0, v3, v5, v6}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 230
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 229
    const-string v6, "id"

    invoke-virtual {v0, v3, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 232
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryCount()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 231
    const-string v6, "entryCount"

    invoke-virtual {v0, v3, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 234
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p1

    .line 235
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 236
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 237
    invoke-virtual {p0, v5, p2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V

    goto :goto_0

    .line 240
    :cond_0
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 242
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 243
    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 244
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 251
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 252
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 253
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 254
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    const/4 v3, 0x0

    .line 255
    const-string v4, "resource"

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 256
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v5

    invoke-static {v5}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "id"

    invoke-virtual {v0, v3, v6, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 257
    const-string v5, "type"

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v3, v5, v6}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 258
    const-string v5, "name"

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v3, v5, v6}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    if-eqz p2, :cond_1

    .line 262
    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V

    .line 264
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 268
    :cond_1
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 270
    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 271
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    return-void
.end method

.method public writeStringPool(Ljava/lang/String;Lcom/reandroid/arsc/pool/StringPool;)V
    .locals 10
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

    .line 59
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 60
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v1, v1, 0x2

    .line 61
    iput v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    .line 62
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 63
    iget v1, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    add-int/lit8 v2, v1, 0x2

    .line 64
    iput v2, p0, Lcom/reandroid/apkeditor/info/InfoWriterXml;->mIndent:I

    const/4 v3, 0x0

    .line 65
    const-string v4, "string-pool"

    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 66
    const-string v5, "source"

    invoke-virtual {v0, v3, v5, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 67
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v5, "count"

    invoke-virtual {v0, v3, v5, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 68
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->countStyles()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string v5, "styles"

    invoke-virtual {v0, v3, v5, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 69
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->isSorted()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v5, "sorted"

    invoke-virtual {v0, v3, v5, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 70
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->isUtf8()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v5, "utf8"

    invoke-virtual {v0, v3, v5, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 71
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->getChunkSize()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v5, "bytes"

    invoke-virtual {v0, v3, v5, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 73
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result p1

    const/4 v5, 0x0

    :goto_0
    if-ge v5, p1, :cond_0

    .line 75
    invoke-virtual {p2, v5}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v6

    .line 76
    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 77
    const-string v7, "string"

    invoke-virtual {v0, v3, v7}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 78
    invoke-virtual {v6}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "id"

    invoke-virtual {v0, v3, v9, v8}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 79
    invoke-virtual {v6, v0}, Lcom/reandroid/arsc/item/StringItem;->serializeText(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 80
    invoke-virtual {v0, v3, v7}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 84
    :cond_0
    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->writeIndent(Lcom/reandroid/xml/kxml2/KXmlSerializer;I)V

    .line 85
    invoke-virtual {v0, v3, v4}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 86
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    return-void
.end method

.method public writeXmlDocument(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getSerializer()Lcom/reandroid/xml/kxml2/KXmlSerializer;

    move-result-object v0

    .line 91
    invoke-virtual {v0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->flush()V

    .line 93
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 96
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->getWriter()Ljava/io/Writer;

    move-result-object v2

    .line 97
    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 99
    const-string v5, "document"

    invoke-virtual {v0, v4, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 100
    const-string v6, "source-path"

    invoke-virtual {v0, v4, v6, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 101
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/InfoWriterXml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p0

    .line 102
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 103
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 104
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 105
    invoke-virtual {p2, p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V

    goto :goto_1

    .line 107
    :cond_1
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 108
    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v0, v4, v5}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
