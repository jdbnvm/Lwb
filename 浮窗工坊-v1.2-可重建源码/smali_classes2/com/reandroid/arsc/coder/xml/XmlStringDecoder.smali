.class public interface abstract Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;
.super Ljava/lang/Object;
.source "XmlStringDecoder.java"


# virtual methods
.method public abstract decodeAttributeValue(Lcom/reandroid/arsc/item/StringItem;)Ljava/lang/String;
.end method

.method public abstract serializeText(Lcom/reandroid/arsc/item/StringItem;Lorg/xmlpull/v1/XmlSerializer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
