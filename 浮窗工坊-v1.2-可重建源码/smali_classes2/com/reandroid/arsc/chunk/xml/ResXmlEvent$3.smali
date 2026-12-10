.class final Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$3;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.source "ResXmlEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->comment(Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 103
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-void
.end method


# virtual methods
.method public getLineNumber()I
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$3;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getLineNumber()I

    move-result p0

    return p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$3;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
