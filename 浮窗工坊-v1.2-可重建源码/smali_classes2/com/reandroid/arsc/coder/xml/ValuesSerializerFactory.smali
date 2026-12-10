.class public interface abstract Lcom/reandroid/arsc/coder/xml/ValuesSerializerFactory;
.super Ljava/lang/Object;
.source "ValuesSerializerFactory.java"


# virtual methods
.method public abstract createSerializer(Lcom/reandroid/arsc/chunk/TypeBlock;)Lorg/xmlpull/v1/XmlSerializer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract onFinish(Lorg/xmlpull/v1/XmlSerializer;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
