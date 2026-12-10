.class final Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$7;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.source "ResXmlEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->startDocument(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 154
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-void
.end method


# virtual methods
.method public getLineNumber()I
    .locals 0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$7;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getStartLineNumber()I

    move-result p0

    return p0
.end method
