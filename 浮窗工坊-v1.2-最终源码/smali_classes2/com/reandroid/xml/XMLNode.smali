.class public abstract Lcom/reandroid/xml/XMLNode;
.super Ljava/lang/Object;
.source "XMLNode.java"

# interfaces
.implements Lcom/reandroid/xml/base/Node;


# instance fields
.field private mColumnNumber:I

.field private mLineNumber:I

.field private mParent:Lcom/reandroid/xml/XMLNode;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getColumnNumber()I
    .locals 0

    .line 67
    iget p0, p0, Lcom/reandroid/xml/XMLNode;->mColumnNumber:I

    return p0
.end method

.method public getDebugText()Ljava/lang/String;
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->build(Lcom/reandroid/xml/XMLNode;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getLength()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 73
    iget p0, p0, Lcom/reandroid/xml/XMLNode;->mLineNumber:I

    return p0
.end method

.method public getParentNode()Lcom/reandroid/xml/XMLNode;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/reandroid/xml/XMLNode;->mParent:Lcom/reandroid/xml/XMLNode;

    return-object p0
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNode;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    return-object p0
.end method

.method public getRootParentNode()Lcom/reandroid/xml/XMLNode;
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNode;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {v0}, Lcom/reandroid/xml/XMLNode;->getRootParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method getTextLength()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/XMLNode;",
            ">;"
        }
    .end annotation

    .line 52
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public removeSelf()V
    .locals 2

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNode;->getParentNode()Lcom/reandroid/xml/XMLNode;

    move-result-object v0

    .line 56
    instance-of v1, v0, Lcom/reandroid/xml/XMLNodeTree;

    if-eqz v1, :cond_0

    .line 57
    check-cast v0, Lcom/reandroid/xml/XMLNodeTree;

    invoke-virtual {v0, p0}, Lcom/reandroid/xml/XMLNodeTree;->remove(Lcom/reandroid/xml/XMLNode;)Z

    :cond_0
    return-void
.end method

.method public setColumnNumber(I)V
    .locals 0

    .line 70
    iput p1, p0, Lcom/reandroid/xml/XMLNode;->mColumnNumber:I

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/reandroid/xml/XMLNode;->mLineNumber:I

    return-void
.end method

.method setParentNode(Lcom/reandroid/xml/XMLNode;)V
    .locals 0

    if-eq p1, p0, :cond_0

    .line 62
    iput-object p1, p0, Lcom/reandroid/xml/XMLNode;->mParent:Lcom/reandroid/xml/XMLNode;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLNode;->getDebugText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toText(ZZ)Ljava/lang/String;
    .locals 1

    .line 83
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 85
    :try_start_0
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/xml/XMLNode;->write(Ljava/lang/Appendable;ZZ)V

    .line 86
    invoke-virtual {v0}, Ljava/io/StringWriter;->flush()V

    .line 87
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    :catch_0
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method abstract write(Ljava/lang/Appendable;ZZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
