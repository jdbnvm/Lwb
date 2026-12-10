.class public Lcom/reandroid/xml/source/XMLStringParserSource;
.super Ljava/lang/Object;
.source "XMLStringParserSource.java"

# interfaces
.implements Lcom/reandroid/xml/source/XMLParserSource;


# instance fields
.field private final path:Ljava/lang/String;

.field private final xmlContent:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/reandroid/xml/source/XMLStringParserSource;->path:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lcom/reandroid/xml/source/XMLStringParserSource;->xmlContent:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getParser()Lorg/xmlpull/v1/XmlPullParser;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 31
    iget-object p0, p0, Lcom/reandroid/xml/source/XMLStringParserSource;->xmlContent:Ljava/lang/String;

    invoke-static {p0}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/lang/String;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    return-object p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/xml/source/XMLStringParserSource;->path:Ljava/lang/String;

    return-object p0
.end method

.method public getXmlContent()Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/xml/source/XMLStringParserSource;->xmlContent:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/xml/source/XMLStringParserSource;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
