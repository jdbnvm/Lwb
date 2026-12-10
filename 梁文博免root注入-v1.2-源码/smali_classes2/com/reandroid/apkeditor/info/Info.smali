.class public Lcom/reandroid/apkeditor/info/Info;
.super Lcom/reandroid/apkeditor/CommandExecutor;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apkeditor/CommandExecutor<",
        "Lcom/reandroid/apkeditor/info/InfoOptions;",
        ">;"
    }
.end annotation


# instance fields
.field private mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/info/InfoOptions;)V
    .locals 1

    const-string v0, "[INFO] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    iget-object p1, p1, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-super {p0, p1}, Lcom/reandroid/apkeditor/CommandExecutor;->setEnableLog(Z)V

    return-void
.end method

.method private close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/apkeditor/info/InfoWriter;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    :cond_0
    return-void
.end method

.method private createWriter()Ljava/io/Writer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object p0

    check-cast p0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-nez p0, :cond_0

    new-instance p0, Ljava/io/PrintWriter;

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-direct {p0, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v0, Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method private flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/InfoWriter;->flush()V

    :cond_0
    return-void
.end method

.method private getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->createWriter()Ljava/io/Writer;

    move-result-object v1

    const-string v2, "json"

    iget-object v3, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v0, Lcom/reandroid/apkeditor/info/InfoWriterJson;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;-><init>(Ljava/io/Writer;)V

    goto :goto_0

    :cond_1
    const-string v2, "xml"

    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->type:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/reandroid/apkeditor/info/InfoWriterXml;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;-><init>(Ljava/io/Writer;)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/reandroid/apkeditor/info/InfoWriterText;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;-><init>(Ljava/io/Writer;)V

    :goto_0
    iput-object v0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    return-object v0
.end method

.method private getValueAsString(Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decode(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    return-object p1

    :cond_2
    const-string p1, "@0x"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result p0

    invoke-static {p1, p0}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getValueOfName(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;
    .locals 0

    sget p0, Lcom/reandroid/app/AndroidManifest;->ID_name:I

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$printConfigurations$1(Lcom/reandroid/arsc/value/ResConfig;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method static synthetic lambda$printDex$0(Lcom/reandroid/dex/sections/SectionType;)Z
    .locals 1

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_DATA:Lcom/reandroid/dex/sections/SectionType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private listFiles(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->listFiles:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object p1

    array-length v0, p1

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const-string p1, "Files"

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private listXmlFiles(Lcom/reandroid/apk/ApkModule;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->listXmlFiles:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/apk/ResFile;

    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "CompiledXmlFiles"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private print(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->printSourceFile()V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printPackage(Lcom/reandroid/apk/ApkModule;)V

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printVersionCode(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printVersionName(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printMinSdkVersion(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printTargetSdkVersion(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppName(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppIcon(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppRoundIcon(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppClass(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printActivities(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printUsesPermissions(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printResList(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printResources(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printDex(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printSignatures(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printXmlTree(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printXmlStrings(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printStrings(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->listFiles(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->listXmlFiles(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printConfigurations(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printLanguages(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printLocales(Lcom/reandroid/apk/ApkModule;)V

    return-void
.end method

.method private printActivities(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->activities:Z

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getActivities(Z)Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMainActivity()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->getValueOfName(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v2

    const-string v3, "activity-main"

    invoke-virtual {v2, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    iget-boolean p1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-nez p1, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/info/Info;->getValueOfName(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const-string v0, "activities"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private printAppClass(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appClass:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->getValueOfName(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const-string v0, "application-class"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printAppIcon(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appIcon:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    sget v1, Lcom/reandroid/app/AndroidManifest;->ID_icon:I

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "AppIcon"

    if-ne v1, v2, :cond_2

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-direct {p0, p1, v3, v0}, Lcom/reandroid/apkeditor/info/Info;->printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V

    return-void
.end method

.method private printAppName(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appName:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    sget v1, Lcom/reandroid/app/AndroidManifest;->ID_label:I

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "AppName"

    if-ne v1, v2, :cond_2

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-direct {p0, p1, v3, v0}, Lcom/reandroid/apkeditor/info/Info;->printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V

    return-void
.end method

.method private printAppRoundIcon(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appRoundIcon:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    const v1, 0x101052c

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "AppRoundIcon"

    if-ne v1, v2, :cond_2

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    invoke-direct {p0, p1, v3, v0}, Lcom/reandroid/apkeditor/info/Info;->printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V

    return-void
.end method

.method private printConfigurations(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->configurations:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResConfigs()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toUniqueList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "configurations"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printDex(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->dex:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p1

    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p1, v0}, Lcom/reandroid/dex/model/DexDirectory;->fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeDexInfo(Lcom/reandroid/dex/model/DexDirectory;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexDirectory;->close()V

    return-void
.end method

.method private printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v0

    const-string v1, "@0x"

    if-nez p1, :cond_0

    invoke-static {v1, p3}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {p1, p3}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveReference(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "WARN: Can\'t find resource: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p3}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->logWarn(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {p1}, Lcom/reandroid/apkeditor/info/Info;->sortEntries(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object p3

    check-cast p3, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean p3, p3, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-nez p3, :cond_2

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->getValueAsString(Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v0, p2, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeEntries(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private printLanguages(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->languages:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResConfigs()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toUniqueList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "languages"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printLocales(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->locales:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResConfigs()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toUniqueList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    const-string v0, ""

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "locales"

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printMinSdkVersion(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->minSdkVersion:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const-string v0, "MinSdkVersion"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMinSdkVersion()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printPackage(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->packageName:Z

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v2

    const-string v3, "package"

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->collect(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writePackageNames(Ljava/util/Collection;)V

    :cond_1
    return-void
.end method

.method private printRes(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_5

    const-string v0, "@0x"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    const-string v1, "resource"

    if-eqz v0, :cond_1

    iget p2, v0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-direct {p0, p1, v1, p2}, Lcom/reandroid/apkeditor/info/Info;->printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V

    return-void

    :cond_1
    invoke-static {p2}, Lcom/reandroid/arsc/coder/ReferenceString;->parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;

    move-result-object v0

    if-nez v0, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "WARN: Invalid resource: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->logWarn(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/chunk/PackageBlock;

    iget-object v4, v0, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    iget-object v5, v0, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p2

    invoke-direct {p0, p1, v1, p2}, Lcom/reandroid/apkeditor/info/Info;->printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V

    return-void

    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "WARN: resource not found: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private printResList(Lcom/reandroid/apk/ApkModule;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->resList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->resList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, p1, v1}, Lcom/reandroid/apkeditor/info/Info;->printRes(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private printResources(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->resources:Z

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/PackageBlock;

    iget-object v3, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->typeFilterList:Ljava/util/List;

    invoke-virtual {p0, v2, v3, v1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeResources(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/List;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private printSignatures(Lcom/reandroid/apk/ApkModule;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures:Z

    if-nez v1, :cond_0

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures_base64:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getApkSignatureBlock()Lcom/reandroid/archive/block/ApkSignatureBlock;

    move-result-object p1

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures_base64:Z

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeSignatureInfo(Lcom/reandroid/archive/block/ApkSignatureBlock;Z)V

    return-void
.end method

.method private printSourceFile()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->resources:Z

    if-eqz v1, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "source-file"

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private printStrings(Lcom/reandroid/apk/ApkModule;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->strings:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getStringPool()Lcom/reandroid/arsc/pool/TableStringPool;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeStringPool(Ljava/lang/String;Lcom/reandroid/arsc/pool/StringPool;)V

    :cond_0
    return-void
.end method

.method private printTargetSdkVersion(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->targetSdkVersion:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const-string v0, "TargetSdkVersion"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getTargetSdkVersion()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printUsesPermissions(Lcom/reandroid/apk/ApkModule;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->permissions:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getUsesPermissions()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_uses_permission:Ljava/lang/String;

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeArray(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private printVersionCode(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionCode:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const-string v0, "VersionCode"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionCode()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printVersionName(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionName:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const-string v0, "VersionName"

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getVersionName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private printXmlStrings(Lcom/reandroid/apk/ApkModule;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->xmlStrings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/apk/ApkModule;->loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeStringPool(Ljava/lang/String;Lcom/reandroid/arsc/pool/StringPool;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private printXmlTree(Lcom/reandroid/apk/ApkModule;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v1

    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->xmlTree:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Writing: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/reandroid/apk/ApkModule;->loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeXmlDocument(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static sortEntries(Ljava/util/Collection;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    instance-of v0, p0, Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/ArrayList;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object p0, v0

    :goto_0
    new-instance v0, Lcom/reandroid/apkeditor/info/Info$1;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$1;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method


# virtual methods
.method public runCommand()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->setEnableLog(Z)V

    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->delete(Ljava/io/File;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Loading: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v0}, Lcom/reandroid/apkeditor/info/InfoOptions;->getFrameworks()[Ljava/io/File;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Lcom/reandroid/apk/APKLogger;Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/apkeditor/Util;->isProtected(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/info/Info;->logWarn(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {v1, p0}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz v0, :cond_2

    const-string v2, "Writing ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->print(Lcom/reandroid/apk/ApkModule;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->flush()V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->close()V

    if-eqz v0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saved to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    :cond_3
    return-void
.end method
