.class public interface abstract Lcom/reandroid/xml/base/XmlSerializable;
.super Ljava/lang/Object;


# direct methods
.method public static toXmlString(Lcom/reandroid/xml/base/XmlSerializable;Z)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    invoke-static {v0}, Lcom/reandroid/xml/XMLFactory;->newSerializer(Ljava/io/Writer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1

    if-eqz p1, :cond_0

    invoke-static {v1}, Lcom/reandroid/xml/XmlIndentingSerializer;->create(Lorg/xmlpull/v1/XmlSerializer;)Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1

    :cond_0
    invoke-interface {p0, v1}, Lcom/reandroid/xml/base/XmlSerializable;->serialize(Lorg/xmlpull/v1/XmlSerializer;)V

    invoke-static {v1}, Lcom/reandroid/xml/XMLUtil;->close(Lorg/xmlpull/v1/XmlSerializer;)V

    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
