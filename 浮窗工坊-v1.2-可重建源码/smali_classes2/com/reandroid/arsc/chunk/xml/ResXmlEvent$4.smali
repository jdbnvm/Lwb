.class final Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$4;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.source "ResXmlEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->startTag(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 115
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-void
.end method


# virtual methods
.method public getLineNumber()I
    .locals 0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$4;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getStartLineNumber()I

    move-result p0

    return p0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$4;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getName(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
