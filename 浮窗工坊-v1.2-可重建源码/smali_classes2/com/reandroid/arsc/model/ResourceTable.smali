.class public Lcom/reandroid/arsc/model/ResourceTable;
.super Ljava/lang/Object;
.source "ResourceTable.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/model/ResourcePackage;",
        ">;"
    }
.end annotation


# instance fields
.field private final tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourceTable;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    return-void
.end method

.method private getApkFile()Lcom/reandroid/arsc/ApkFile;
    .locals 0

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 127
    :cond_0
    instance-of v1, p1, Lcom/reandroid/arsc/model/ResourceTable;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 130
    :cond_1
    check-cast p1, Lcom/reandroid/arsc/model/ResourceTable;

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->size()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceTable;->size()I

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    .line 134
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 135
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceTable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 136
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 137
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/model/ResourcePackage;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/model/ResourcePackage;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    .line 141
    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-nez p0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_5

    return v0

    :cond_5
    return v2
.end method

.method public getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 92
    invoke-virtual {p0, p3, p2, p1}, Lcom/reandroid/arsc/model/ResourceTable;->getResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getLayout(I)Landroid/content/res/XmlResourceParser;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->getParser(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    return-object p0
.end method

.method public getParser(I)Landroid/content/res/XmlResourceParser;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 52
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->getStrings(I)Ljava/util/Iterator;

    move-result-object v1

    .line 53
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 54
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 55
    invoke-interface {v0, v2}, Lcom/reandroid/arsc/ApkFile;->containsFile(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 56
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/model/ResourceTable;->loadXml(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    return-object p0

    .line 59
    :cond_1
    new-instance p0, Ljava/io/FileNotFoundException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No resource found for: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 50
    :cond_2
    new-instance p0, Ljava/io/FileNotFoundException;

    const-string p1, "Missing apk file"

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getParsers(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Landroid/content/res/XmlResourceParser;",
            ">;"
        }
    .end annotation

    .line 62
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->getStrings(I)Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/arsc/model/ResourceTable$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/model/ResourceTable$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/model/ResourceTable;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public getResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 0

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0, p3, p2, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0

    .line 78
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->getStrings(I)Ljava/util/Iterator;

    move-result-object p0

    .line 79
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 80
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getStrings(I)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 85
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getStringValues()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 89
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceTable;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    return-object p0
.end method

.method public getXml(I)Landroid/content/res/XmlResourceParser;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->getParser(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourcePackage;",
            ">;"
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/model/ResourceTable$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/model/ResourceTable$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$getParsers$0$com-reandroid-arsc-model-ResourceTable(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;
    .locals 0

    .line 64
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceTable;->loadXml(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method loadXml(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 72
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/ApkFile;->containsFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/ApkFile;->loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;-><init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0

    .line 73
    :cond_0
    new-instance p0, Ljava/io/FileNotFoundException;

    const-string p1, "Missing apk file"

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public size()I
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "packages = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x5b

    .line 148
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceTable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/model/ResourcePackage;

    if-eqz v1, :cond_0

    .line 152
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    :cond_0
    invoke-virtual {v2}, Lcom/reandroid/arsc/model/ResourcePackage;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x5d

    .line 157
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 158
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
