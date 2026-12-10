.class public Lcom/reandroid/apkeditor/info/InfoWriterText;
.super Lcom/reandroid/apkeditor/info/InfoWriter;
.source "InfoWriterText.java"


# static fields
.field private static final ARRAY_TAB:Ljava/lang/String; = "     "


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;-><init>(Ljava/io/Writer;)V

    return-void
.end method

.method private static getDecimalPlaces(I)I
    .locals 1

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 478
    div-int/lit8 p0, p0, 0xa

    goto :goto_0

    :cond_0
    return v0
.end method

.method private writeAttribute(ILcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    add-int/lit8 p1, p1, 0x2

    .line 151
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeIndent(I)V

    .line 152
    const-string p0, "A: "

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 153
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNamespace()Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 155
    invoke-interface {p0}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 p0, 0x3a

    .line 156
    invoke-virtual {v0, p0}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 158
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 159
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result p0

    if-eqz p0, :cond_1

    const/16 p1, 0x28

    .line 161
    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 162
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 p0, 0x29

    .line 163
    invoke-virtual {v0, p0}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    :cond_1
    const/16 p0, 0x3d

    .line 165
    invoke-virtual {v0, p0}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 166
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    .line 167
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const/16 v1, 0x22

    if-ne p0, p1, :cond_2

    .line 168
    invoke-virtual {v0, v1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 169
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getDataAsPoolString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0, v1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 171
    const-string p0, " (Raw: \""

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 173
    const-string p0, "\")"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    .line 174
    :cond_2
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, p1, :cond_4

    .line 175
    invoke-virtual {v0, v1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    .line 176
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsBoolean()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "true"

    goto :goto_0

    :cond_3
    const-string p0, "false"

    :goto_0
    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 177
    invoke-virtual {v0, v1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    goto :goto_1

    .line 179
    :cond_4
    const-string p1, "(type "

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ValueType;->getByte()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 181
    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 182
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 184
    :goto_1
    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 336
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 337
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v1

    .line 338
    const-string v2, " size="

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 339
    invoke-virtual {v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->getCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 340
    const-string v2, " parent="

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 341
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTableEntry()Lcom/reandroid/arsc/value/TableEntry;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/ResTableMapEntry;

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getParentId()I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 342
    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 343
    invoke-virtual {v1}, Lcom/reandroid/arsc/array/ResValueMapArray;->getChildes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResValueMap;

    .line 344
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getDepth()I

    move-result v0

    const/4 v1, 0x1

    shl-int/2addr v0, v1

    .line 103
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceCount()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 105
    invoke-virtual {p1, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getNamespaceAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeNamespace(ILcom/reandroid/arsc/chunk/xml/ResXmlNamespace;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x2

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v2

    .line 109
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeIndent(I)V

    .line 110
    const-string v3, "E: "

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 112
    const-string v1, " (line="

    invoke-virtual {v2, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 113
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getLineNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 114
    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 115
    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 117
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v1

    .line 118
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 119
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-direct {p0, v0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeAttribute(ILcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    goto :goto_1

    .line 121
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->flush()V

    .line 122
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 123
    :cond_2
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 124
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 125
    instance-of v2, v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v2, :cond_3

    .line 126
    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    goto :goto_2

    .line 127
    :cond_3
    instance-of v2, v1, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    if-eqz v2, :cond_2

    .line 128
    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeTextNode(ILcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)V

    goto :goto_2

    :cond_4
    return-void
.end method

.method private writeIndent(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 464
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeSpaces(Ljava/io/Writer;I)V

    return-void
.end method

.method private writeLayout(Lcom/reandroid/dex/model/DexLayout;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 224
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->isMultiLayoutEntry()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 225
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 226
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 228
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getVersion()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Version"

    invoke-virtual {p0, v2, v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 229
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getMarkers()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeMarkers(Ljava/util/Iterator;)V

    .line 230
    const-string p0, "Sections:"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 231
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexLayout;->getSectionInfo()Ljava/util/Iterator;

    move-result-object p0

    .line 232
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    const-string v1, "\n"

    if-eqz p1, :cond_1

    .line 233
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/model/DexSectionInfo;

    .line 234
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 235
    const-string v1, "     "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 236
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/model/DexSectionInfo;->print(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 238
    :cond_1
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeMarkers(Ljava/util/Iterator;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 242
    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 243
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 244
    const-string v0, "Markers:"

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 245
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v1, "\n"

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/Marker;

    .line 246
    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 247
    const-string v1, "     "

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Marker;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 250
    :cond_0
    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private writeNamespace(ILcom/reandroid/arsc/chunk/xml/ResXmlNamespace;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 142
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeIndent(I)V

    .line 143
    const-string p0, "N: "

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 144
    invoke-interface {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 145
    const-string p0, "="

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 146
    invoke-interface {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNamespace;->getUri()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 147
    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeResEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 327
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 331
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 332
    invoke-static {p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 333
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeTextNode(ILcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    add-int/lit8 p1, p1, 0x2

    .line 134
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeIndent(I)V

    .line 135
    const-string p0, "T: \""

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 137
    const-string p0, "\""

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 138
    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeValueMap(Lcom/reandroid/arsc/value/ResValueMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 348
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 349
    const-string v0, "        "

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 350
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->decodeName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 353
    const-string v1, "("

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 355
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValueMap;->getNameId()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 357
    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 359
    :cond_1
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 360
    invoke-static {p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getValueAsString(Lcom/reandroid/arsc/value/Value;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 361
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method private writeWithTab(Ljava/io/Writer;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 p0, 0xa

    .line 467
    invoke-static {p3, p0}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object p0

    .line 468
    array-length p3, p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    aget-object v1, p0, v0

    .line 469
    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 470
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 471
    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 458
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 459
    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public writeArray(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_2

    .line 418
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 419
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 420
    const-string p1, "  [ count "

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 421
    array-length p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 422
    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 423
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "%0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, p2

    invoke-static {v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getDecimalPlaces(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "d) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 426
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, p2, v2

    add-int/lit8 v3, v3, 0x1

    .line 428
    const-string v5, "     "

    invoke-virtual {p0, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 429
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 430
    invoke-static {v4}, Lcom/reandroid/apkeditor/info/InfoWriterText;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    .line 432
    const-string v4, "null"

    .line 434
    :cond_0
    invoke-virtual {p0, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 435
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 436
    rem-int/lit8 v4, v3, 0x3

    if-nez v4, :cond_1

    .line 437
    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public writeCertificates(Ljava/util/List;Z)V
    .locals 5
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

    .line 189
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 190
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 191
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "Certificates"

    invoke-virtual {p0, v3, v2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 192
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/archive/block/CertificateBlock;

    .line 193
    invoke-interface {v2}, Lcom/reandroid/archive/block/CertificateBlock;->printCertificate()Ljava/lang/String;

    move-result-object v3

    const-string v4, "     "

    invoke-direct {p0, v0, v4, v3}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeWithTab(Ljava/io/Writer;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 195
    invoke-virtual {v0, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 196
    const-string v3, "Base64: "

    invoke-virtual {v0, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 197
    invoke-interface {v2}, Lcom/reandroid/archive/block/CertificateBlock;->getCertificateBytes()[B

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->toBase64([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 201
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->flush()V

    return-void
.end method

.method public writeDexInfo(Lcom/reandroid/dex/model/DexFile;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p2

    .line 206
    const-string v0, "\n"

    invoke-virtual {p2, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 207
    const-string v1, "Name"

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 208
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->isMultiLayout()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 209
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 211
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeLayout(Lcom/reandroid/dex/model/DexLayout;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 213
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getDexClassesCountForDebug()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "TotalClasses"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 214
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v1

    if-eqz v1, :cond_2

    .line 215
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeLayout(Lcom/reandroid/dex/model/DexLayout;)V

    goto :goto_1

    .line 217
    :cond_2
    const-string p0, "EMPTY DEX"

    invoke-virtual {p2, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 218
    invoke-virtual {p2, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 220
    :goto_1
    invoke-virtual {p2}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public writeEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 310
    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeEntries(Ljava/lang/String;Ljava/util/List;)V
    .locals 4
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

    .line 385
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 388
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 389
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v2

    .line 390
    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 391
    const-string p1, "  [ configs = "

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 392
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 393
    const-string p1, ", id="

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 394
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResourceId()I

    move-result p1

    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 395
    const-string p1, ", type="

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 396
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 397
    const-string p1, ", name="

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 398
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 399
    const-string p1, " ]"

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 400
    const-string p1, "\n"

    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 402
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    add-int/lit8 v0, v0, 0x1

    .line 404
    const-string v3, "     "

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 405
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeEntry(Lcom/reandroid/arsc/value/Entry;)V

    .line 406
    invoke-virtual {v2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 407
    rem-int/lit8 v1, v0, 0x3

    if-nez v1, :cond_0

    .line 408
    invoke-virtual {v2}, Ljava/io/Writer;->flush()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public writeEntry(Lcom/reandroid/arsc/value/Entry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 315
    const-string v1, "      ("

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 316
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 317
    const-string v1, ") "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 319
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 320
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeBagEntry(Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 322
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeResEntry(Lcom/reandroid/arsc/value/Entry;)V

    .line 324
    :goto_0
    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    invoke-static {p2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 447
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 448
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 449
    const-string p1, "=\""

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 450
    invoke-virtual {p0, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 451
    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 452
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 453
    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public writePackageNames(Ljava/util/Collection;)V
    .locals 3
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

    if-eqz p1, :cond_0

    .line 365
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 369
    const-string v0, "resource-packages"

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 370
    const-string v0, "  [ count "

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 371
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 372
    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 373
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 374
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 375
    const-string v2, "     "

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 376
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v2

    int-to-byte v2, v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 377
    const-string v2, "  \""

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 378
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 379
    const-string v1, "\""

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 380
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/List;Z)V
    .locals 2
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

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 256
    const-string v1, "Package name="

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 257
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 258
    const-string v1, " id="

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 259
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 260
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 261
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->sortTypes()V

    .line 263
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->listSpecTypePairs()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/container/SpecTypePair;

    .line 264
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->contains(Lcom/reandroid/arsc/container/SpecTypePair;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 267
    invoke-virtual {p0, v0, p3}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeResources(Lcom/reandroid/arsc/container/SpecTypePair;Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/container/SpecTypePair;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 272
    const-string v1, "  type "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 273
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 274
    const-string v1, " id="

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 276
    const-string v1, " entryCount="

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 277
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getHighestEntryCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 278
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 280
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;

    move-result-object p1

    .line 281
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 283
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/model/ResourceEntry;

    .line 284
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeResources(Lcom/reandroid/arsc/model/ResourceEntry;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 292
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object v0

    .line 293
    const-string v1, "    "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 294
    const-string v1, "resource"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 295
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 296
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result v2

    invoke-static {v2}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 297
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 298
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 299
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 300
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 301
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    if-eqz p2, :cond_1

    .line 303
    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeEntries(Lcom/reandroid/arsc/model/ResourceEntry;)V

    .line 305
    :cond_1
    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public writeStringPool(Ljava/lang/String;Lcom/reandroid/arsc/pool/StringPool;)V
    .locals 4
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

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 52
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 53
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 54
    const-string v0, "String pool of "

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 55
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 56
    const-string v0, " unique "

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->isUtf8()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    const-string v0, "UTF-8 "

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 60
    :cond_0
    const-string v0, "UTF-16 "

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 62
    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/StringPoolHeader;

    .line 63
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StringPoolHeader;->isSorted()Z

    move-result v1

    if-nez v1, :cond_1

    .line 64
    const-string v1, "non-"

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 66
    :cond_1
    const-string v1, "sorted strings, "

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 68
    const-string v1, " entries and "

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->countStyles()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 70
    const-string v1, " styles using "

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getChunkSize()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 72
    const-string v0, " bytes:"

    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p2}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_2

    .line 76
    invoke-virtual {p2, v1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v2

    .line 77
    const-string v3, "String #"

    invoke-virtual {p0, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 78
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 79
    const-string v3, ": "

    invoke-virtual {p0, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 80
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public writeXmlDocument(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    const-string v0, "source-path"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 88
    invoke-virtual {p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 89
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 90
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    .line 91
    instance-of v0, p2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_1

    .line 92
    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeElement(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)V

    goto :goto_0

    .line 93
    :cond_1
    instance-of v0, p2, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 94
    check-cast p2, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-direct {p0, v0, p2}, Lcom/reandroid/apkeditor/info/InfoWriterText;->writeTextNode(ILcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)V

    goto :goto_0

    .line 97
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriterText;->getWriter()Ljava/io/Writer;

    move-result-object p0

    .line 98
    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    return-void
.end method
