.class public abstract Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
.super Lcom/reandroid/arsc/container/WrappedBlock;
.source "ResXmlNode.java"

# interfaces
.implements Lcom/reandroid/xml/base/Node;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/WrappedBlock;",
        "Lcom/reandroid/xml/base/Node;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field private static final FEATURE_INDENT_OUTPUT:Ljava/lang/String; = "http://xmlpull.org/v1/doc/features.html#indent-output"

.field public static final JSON_attributes:Ljava/lang/String;

.field public static final JSON_comment:Ljava/lang/String;

.field public static final JSON_encoding:Ljava/lang/String;

.field public static final JSON_id:Ljava/lang/String;

.field public static final JSON_line:Ljava/lang/String;

.field public static final JSON_line_end:Ljava/lang/String;

.field public static final JSON_name:Ljava/lang/String;

.field public static final JSON_namespaces:Ljava/lang/String;

.field public static final JSON_node_type:Ljava/lang/String;

.field public static final JSON_node_type_comment:Ljava/lang/String;

.field public static final JSON_node_type_document:Ljava/lang/String;

.field public static final JSON_node_type_element:Ljava/lang/String;

.field public static final JSON_node_type_text:Ljava/lang/String;

.field public static final JSON_node_type_unknown:Ljava/lang/String;

.field public static final JSON_nodes:Ljava/lang/String;

.field public static final JSON_prefix:Ljava/lang/String;

.field public static final JSON_type:Ljava/lang/String;

.field public static final JSON_uri:Ljava/lang/String;

.field public static final JSON_value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 205
    const-string v0, "encoding"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_encoding:Ljava/lang/String;

    .line 206
    const-string v0, "node_type"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_node_type:Ljava/lang/String;

    .line 207
    const-string v0, "document"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_node_type_document:Ljava/lang/String;

    .line 208
    const-string v0, "element"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_node_type_element:Ljava/lang/String;

    .line 209
    const-string v0, "text"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_node_type_text:Ljava/lang/String;

    .line 210
    const-string v0, "comment"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_node_type_comment:Ljava/lang/String;

    .line 211
    const-string v1, "unknown"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_node_type_unknown:Ljava/lang/String;

    .line 213
    const-string v1, "name"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_name:Ljava/lang/String;

    .line 214
    const-string v1, "id"

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_id:Ljava/lang/String;

    .line 215
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_comment:Ljava/lang/String;

    .line 216
    const-string v0, "namespaces"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_namespaces:Ljava/lang/String;

    .line 217
    const-string v0, "uri"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_uri:Ljava/lang/String;

    .line 218
    const-string v0, "prefix"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_prefix:Ljava/lang/String;

    .line 219
    const-string v0, "line"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_line:Ljava/lang/String;

    .line 220
    const-string v0, "line_end"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_line_end:Ljava/lang/String;

    .line 221
    const-string v0, "attributes"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_attributes:Ljava/lang/String;

    .line 222
    const-string v0, "nodes"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_nodes:Ljava/lang/String;

    .line 223
    const-string v0, "value"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_value:Ljava/lang/String;

    .line 224
    const-string v0, "type"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->JSON_type:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/WrappedBlock;-><init>(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method static isTextEvent(I)Z
    .locals 1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x6

    if-eq p0, v0, :cond_0

    const/4 v0, 0x7

    if-eq p0, v0, :cond_0

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 1

    .line 151
    :try_start_0
    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method abstract autoSetLineNumber(I)I
.end method

.method public autoSetLineNumber()V
    .locals 1

    const/4 v0, 0x1

    .line 96
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->autoSetLineNumber(I)I

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 36
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public abstract fromJson(Lcom/reandroid/json/JSONObject;)V
.end method

.method getChunk()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getBaseBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method

.method public getDepth()I
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNodes()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public getEndLineNumber()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getStartLineNumber()I

    move-result p0

    return p0
.end method

.method public getNext()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v0

    .line 67
    instance-of v1, v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    if-eqz v1, :cond_0

    .line 68
    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 1

    .line 48
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0
.end method

.method public getParentNodes()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation

    .line 51
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public getParser()Lorg/xmlpull/v1/XmlPullParser;
    .locals 1

    .line 120
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParserEvents()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method abstract getParserEvents()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;"
        }
    .end annotation
.end method

.method public getPrevious()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParentNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object v0

    .line 59
    instance-of v1, v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    if-eqz v1, :cond_0

    .line 60
    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getIndex()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeTree;->get(I)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResourceParser()Landroid/content/res/XmlResourceParser;
    .locals 1

    .line 123
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParserEvents()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getStartLineNumber()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isComment()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isDocument()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isElement()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isText()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isUnknown()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method abstract linkStringReferences()V
.end method

.method public abstract merge(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
.end method

.method public abstract mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
.end method

.method newSimilarTo(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    .line 143
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Method not implemented"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method abstract nodeTypeName()Ljava/lang/String;
.end method

.method abstract onPreRemove()V
.end method

.method public abstract parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation
.end method

.method public removeSelf()Z
    .locals 1

    .line 75
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Method not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 109
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void
.end method

.method public abstract serialize(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method serializeComment(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 114
    invoke-interface {p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->comment(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public abstract toJson()Lcom/reandroid/json/JSONObject;
.end method

.method public abstract toXml(Z)Lcom/reandroid/xml/XMLNode;
.end method

.method visitParentNodes(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 54
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;

    invoke-direct {v0, p0, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode$ParentNodeIterator;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;Ljava/lang/Class;)V

    invoke-static {v0, p1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
