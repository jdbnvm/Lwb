.class public Lcom/reandroid/xml/CloseableSerializer;
.super Lcom/reandroid/xml/kxml2/KXmlSerializer;

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private outputStream:Ljava/io/OutputStream;

.field private writer:Ljava/io/Writer;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/xml/CloseableSerializer;->writer:Ljava/io/Writer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/CloseableSerializer;->flush()V

    iget-object v0, p0, Lcom/reandroid/xml/CloseableSerializer;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    iput-object v1, p0, Lcom/reandroid/xml/CloseableSerializer;->writer:Ljava/io/Writer;

    :cond_0
    iget-object v0, p0, Lcom/reandroid/xml/CloseableSerializer;->outputStream:Ljava/io/OutputStream;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    iput-object v1, p0, Lcom/reandroid/xml/CloseableSerializer;->outputStream:Ljava/io/OutputStream;

    :cond_1
    return-void
.end method

.method public endDocument()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->endDocument()V

    invoke-virtual {p0}, Lcom/reandroid/xml/CloseableSerializer;->getDepth()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/CloseableSerializer;->close()V

    :cond_0
    return-void
.end method

.method public setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/reandroid/xml/CloseableSerializer;->outputStream:Ljava/io/OutputStream;

    return-void
.end method

.method public setOutput(Ljava/io/Writer;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/reandroid/xml/kxml2/KXmlSerializer;->setOutput(Ljava/io/Writer;)V

    iput-object p1, p0, Lcom/reandroid/xml/CloseableSerializer;->writer:Ljava/io/Writer;

    return-void
.end method
