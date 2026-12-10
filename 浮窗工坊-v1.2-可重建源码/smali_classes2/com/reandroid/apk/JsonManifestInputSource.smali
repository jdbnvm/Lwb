.class public Lcom/reandroid/apk/JsonManifestInputSource;
.super Lcom/reandroid/apk/JsonXmlInputSource;
.source "JsonManifestInputSource.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/InputSource;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/reandroid/apk/JsonXmlInputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public static fromFile(Ljava/io/File;Ljava/io/File;)Lcom/reandroid/apk/JsonManifestInputSource;
    .locals 1

    .line 32
    invoke-static {p0, p1}, Lcom/reandroid/apk/ApkUtil;->jsonToArchiveResourcePath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 33
    new-instance v0, Lcom/reandroid/archive/FileInputSource;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/archive/FileInputSource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 34
    new-instance p0, Lcom/reandroid/apk/JsonManifestInputSource;

    invoke-direct {p0, v0}, Lcom/reandroid/apk/JsonManifestInputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-object p0
.end method


# virtual methods
.method newInstance()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 0

    .line 29
    new-instance p0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;-><init>()V

    return-object p0
.end method

.method bridge synthetic newInstance()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/apk/JsonManifestInputSource;->newInstance()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    return-object p0
.end method
