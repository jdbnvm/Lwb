.class public Lcom/reandroid/xml/source/XMLFileParserSource;
.super Ljava/lang/Object;
.source "XMLFileParserSource.java"

# interfaces
.implements Lcom/reandroid/xml/source/XMLParserSource;


# instance fields
.field private final file:Ljava/io/File;

.field private final path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/xml/source/XMLFileParserSource;->path:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lcom/reandroid/xml/source/XMLFileParserSource;->file:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public getFile()Ljava/io/File;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/reandroid/xml/source/XMLFileParserSource;->file:Ljava/io/File;

    return-object p0
.end method

.method public getParser()Lorg/xmlpull/v1/XmlPullParser;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/xml/source/XMLFileParserSource;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLFactory;->newPullParser(Ljava/io/File;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    return-object p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/xml/source/XMLFileParserSource;->path:Ljava/lang/String;

    return-object p0
.end method
