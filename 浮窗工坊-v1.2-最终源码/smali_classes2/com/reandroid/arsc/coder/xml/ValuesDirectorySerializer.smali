.class public Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;
.super Ljava/lang/Object;
.source "ValuesDirectorySerializer.java"

# interfaces
.implements Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;


# instance fields
.field private final resourcesDir:Ljava/io/File;

.field private final serializerFileMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/xmlpull/v1/XmlSerializer;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;->resourcesDir:Ljava/io/File;

    .line 36
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;->serializerFileMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public createSerializer(Lcom/reandroid/arsc/chunk/TypeBlock;)Lorg/xmlpull/v1/XmlSerializer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;->resourcesDir:Ljava/io/File;

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->buildDecodeDirectoryName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    new-instance v1, Ljava/io/File;

    const-string v2, "res"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 57
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "values"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TypeBlock;->getTypeName()Ljava/lang/String;

    move-result-object p1

    .line 60
    const-string v1, "s"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 63
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".xml"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 64
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    invoke-static {v1}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/File;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object p1

    .line 66
    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;->serializerFileMap:Ljava/util/Map;

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    const-string p0, "utf-8"

    const/4 v0, 0x0

    invoke-interface {p1, p0, v0}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 68
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->rootIndent(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 69
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-object p1
.end method

.method public onFinish(Lorg/xmlpull/v1/XmlSerializer;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-static {p1}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->rootIndent(Lorg/xmlpull/v1/XmlSerializer;)V

    const/4 v0, 0x0

    .line 41
    sget-object v1, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 42
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 43
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 44
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    .line 45
    iget-object p0, p0, Lcom/reandroid/arsc/coder/xml/ValuesDirectorySerializer;->serializerFileMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;

    if-nez p2, :cond_0

    if-eqz p0, :cond_0

    .line 46
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 47
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 48
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 49
    invoke-static {p0}, Lcom/reandroid/utils/io/FileUtil;->deleteEmptyDirectory(Ljava/io/File;)V

    :cond_0
    return-void
.end method
