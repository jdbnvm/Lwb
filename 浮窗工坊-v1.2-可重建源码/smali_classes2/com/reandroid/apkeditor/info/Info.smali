.class public Lcom/reandroid/apkeditor/info/Info;
.super Lcom/reandroid/apkeditor/CommandExecutor;
.source "Info.java"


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

    .line 48
    const-string v0, "[INFO] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    .line 49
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

    .line 550
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    if-eqz v0, :cond_0

    .line 552
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/info/InfoWriter;->close()V

    const/4 v0, 0x0

    .line 553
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

    .line 532
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object p0

    check-cast p0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 533
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-nez p0, :cond_0

    .line 535
    new-instance p0, Ljava/io/PrintWriter;

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-direct {p0, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    return-object p0

    .line 537
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 538
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 539
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 541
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

    .line 544
    iget-object p0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    if-eqz p0, :cond_0

    .line 546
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

    .line 515
    iget-object v0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    if-eqz v0, :cond_0

    return-object v0

    .line 518
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 519
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->createWriter()Ljava/io/Writer;

    move-result-object v1

    .line 521
    const-string v2, "json"

    iget-object v3, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 522
    new-instance v0, Lcom/reandroid/apkeditor/info/InfoWriterJson;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterJson;-><init>(Ljava/io/Writer;)V

    goto :goto_0

    .line 523
    :cond_1
    const-string v2, "xml"

    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->type:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 524
    new-instance v0, Lcom/reandroid/apkeditor/info/InfoWriterXml;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterXml;-><init>(Ljava/io/Writer;)V

    goto :goto_0

    .line 526
    :cond_2
    new-instance v0, Lcom/reandroid/apkeditor/info/InfoWriterText;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/info/InfoWriterText;-><init>(Ljava/io/Writer;)V

    .line 528
    :goto_0
    iput-object v0, p0, Lcom/reandroid/apkeditor/info/Info;->mInfoWriter:Lcom/reandroid/apkeditor/info/InfoWriter;

    return-object v0
.end method

.method private getValueAsString(Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;
    .locals 1

    .line 500
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-nez p0, :cond_0

    .line 502
    const-string p0, ""

    return-object p0

    .line 504
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p1

    .line 505
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, v0, :cond_1

    .line 506
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 508
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result v0

    invoke-static {p1, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->decode(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    return-object p1

    .line 512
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

    .line 471
    sget p0, Lcom/reandroid/app/AndroidManifest;->ID_name:I

    .line 472
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 476
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$printConfigurations$1(Lcom/reandroid/arsc/value/ResConfig;)Ljava/lang/String;
    .locals 1

    .line 431
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p0

    .line 432
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 433
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method static synthetic lambda$printDex$0(Lcom/reandroid/dex/sections/SectionType;)Z
    .locals 1

    .line 141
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

    .line 397
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 398
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->listFiles:Z

    if-nez v0, :cond_0

    return-void

    .line 401
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object p1

    .line 402
    array-length v0, p1

    .line 403
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 405
    aget-object v3, p1, v2

    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 407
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

    .line 410
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 411
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->listXmlFiles:Z

    if-nez v0, :cond_0

    return-void

    .line 414
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object p1

    .line 415
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 416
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

    .line 417
    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 418
    invoke-virtual {v1}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 421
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

    .line 77
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->printSourceFile()V

    .line 79
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printPackage(Lcom/reandroid/apk/ApkModule;)V

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 81
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printVersionCode(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 82
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printVersionName(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 83
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printMinSdkVersion(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 84
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/info/Info;->printTargetSdkVersion(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V

    .line 86
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppName(Lcom/reandroid/apk/ApkModule;)V

    .line 87
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppIcon(Lcom/reandroid/apk/ApkModule;)V

    .line 88
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppRoundIcon(Lcom/reandroid/apk/ApkModule;)V

    .line 89
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printAppClass(Lcom/reandroid/apk/ApkModule;)V

    .line 90
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printActivities(Lcom/reandroid/apk/ApkModule;)V

    .line 91
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printUsesPermissions(Lcom/reandroid/apk/ApkModule;)V

    .line 93
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printResList(Lcom/reandroid/apk/ApkModule;)V

    .line 95
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printResources(Lcom/reandroid/apk/ApkModule;)V

    .line 96
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printDex(Lcom/reandroid/apk/ApkModule;)V

    .line 97
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printSignatures(Lcom/reandroid/apk/ApkModule;)V

    .line 99
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printXmlTree(Lcom/reandroid/apk/ApkModule;)V

    .line 100
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printXmlStrings(Lcom/reandroid/apk/ApkModule;)V

    .line 101
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printStrings(Lcom/reandroid/apk/ApkModule;)V

    .line 102
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->listFiles(Lcom/reandroid/apk/ApkModule;)V

    .line 103
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->listXmlFiles(Lcom/reandroid/apk/ApkModule;)V

    .line 104
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printConfigurations(Lcom/reandroid/apk/ApkModule;)V

    .line 105
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->printLanguages(Lcom/reandroid/apk/ApkModule;)V

    .line 106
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

    .line 319
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 320
    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->activities:Z

    if-eqz v1, :cond_1

    .line 323
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    .line 327
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getActivities(Z)Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v1

    .line 328
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_1

    .line 331
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getMainActivity()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 333
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->getValueOfName(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p1

    .line 334
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v2

    const-string v3, "activity-main"

    invoke-virtual {v2, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 336
    :cond_0
    iget-boolean p1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-nez p1, :cond_2

    :cond_1
    return-void

    .line 339
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 340
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 341
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 342
    invoke-direct {p0, v2}, Lcom/reandroid/apkeditor/info/Info;->getValueOfName(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 344
    :cond_3
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 345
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

    .line 348
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 349
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appClass:Z

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 356
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 360
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->getValueOfName(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 362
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

    .line 261
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 262
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appIcon:Z

    if-eqz v0, :cond_0

    .line 265
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 266
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    .line 267
    sget v1, Lcom/reandroid/app/AndroidManifest;->ID_icon:I

    .line 268
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    .line 272
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "AppIcon"

    if-ne v1, v2, :cond_2

    .line 273
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 276
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    .line 277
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

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 243
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appName:Z

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 247
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    .line 248
    sget v1, Lcom/reandroid/app/AndroidManifest;->ID_label:I

    .line 249
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    .line 253
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "AppName"

    if-ne v1, v2, :cond_2

    .line 254
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 257
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    .line 258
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

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 281
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->appRoundIcon:Z

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 285
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    const v1, 0x101052c

    .line 288
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    .line 292
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const-string v3, "AppRoundIcon"

    if-ne v1, v2, :cond_2

    .line 293
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 296
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result v0

    .line 297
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

    .line 424
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 425
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->configurations:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 428
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResConfigs()Ljava/util/Iterator;

    move-result-object p1

    .line 429
    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda1;-><init>()V

    .line 430
    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    .line 429
    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toUniqueList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 438
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 440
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

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 136
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->dex:Z

    if-nez v0, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p1

    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p1, v0}, Lcom/reandroid/dex/model/DexDirectory;->fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p1

    .line 144
    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeDexInfo(Lcom/reandroid/dex/model/DexDirectory;)V

    .line 146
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

    .line 479
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    .line 480
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v0

    .line 481
    const-string v1, "@0x"

    if-nez p1, :cond_0

    .line 482
    invoke-static {v1, p3}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 485
    :cond_0
    invoke-virtual {p1, p3}, Lcom/reandroid/arsc/chunk/TableBlock;->resolveReference(I)Ljava/util/List;

    move-result-object p1

    .line 486
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    .line 487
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

    .line 491
    :cond_1
    invoke-static {p1}, Lcom/reandroid/apkeditor/info/Info;->sortEntries(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    .line 492
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object p3

    check-cast p3, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 493
    iget-boolean p3, p3, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-nez p3, :cond_2

    const/4 p3, 0x0

    .line 494
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->getValueAsString(Lcom/reandroid/arsc/value/Entry;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 497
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

    .line 443
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 444
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->languages:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 447
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResConfigs()Ljava/util/Iterator;

    move-result-object p1

    .line 448
    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda0;-><init>()V

    .line 449
    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    .line 448
    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toUniqueList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 451
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 453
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

    .line 456
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 457
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->locales:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 460
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResConfigs()Ljava/util/Iterator;

    move-result-object p1

    .line 461
    new-instance v0, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda2;-><init>()V

    .line 462
    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p1

    .line 461
    invoke-static {p1}, Lcom/reandroid/utils/collection/CollectionUtil;->toUniqueList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 464
    const-string v0, ""

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 466
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 468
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

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 229
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->minSdkVersion:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 232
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

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 199
    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->packageName:Z

    if-eqz v1, :cond_1

    .line 202
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 204
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v2

    const-string v3, "package"

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/reandroid/apkeditor/info/InfoWriter;->writeNameValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 206
    :cond_0
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 209
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    .line 210
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 211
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

    .line 169
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_5

    .line 172
    const-string v0, "@0x"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 173
    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 175
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/value/AttributeDataFormat;->INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    .line 176
    const-string v1, "resource"

    if-eqz v0, :cond_1

    .line 177
    iget p2, v0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-direct {p0, p1, v1, p2}, Lcom/reandroid/apkeditor/info/Info;->printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V

    return-void

    .line 180
    :cond_1
    invoke-static {p2}, Lcom/reandroid/arsc/coder/ReferenceString;->parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;

    move-result-object v0

    if-nez v0, :cond_2

    .line 182
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "WARN: Invalid resource: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/info/Info;->logWarn(Ljava/lang/String;)V

    return-void

    .line 185
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v2

    .line 186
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

    .line 187
    iget-object v4, v0, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    iget-object v5, v0, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    .line 188
    invoke-virtual {v3, v4, v5}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 192
    invoke-virtual {v3}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p2

    invoke-direct {p0, p1, v1, p2}, Lcom/reandroid/apkeditor/info/Info;->printEntries(Lcom/reandroid/apk/ApkModule;Ljava/lang/String;I)V

    return-void

    .line 195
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

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 158
    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->resList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_0

    .line 161
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 164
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

    .line 165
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

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 121
    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->resources:Z

    if-eqz v1, :cond_0

    .line 124
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 127
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    .line 128
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 129
    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    .line 130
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

    .line 131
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

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 150
    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures:Z

    if-nez v1, :cond_0

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->signatures_base64:Z

    if-nez v1, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 154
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

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 110
    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz v1, :cond_0

    .line 113
    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->verbose:Z

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->resources:Z

    if-eqz v1, :cond_1

    :cond_0
    return-void

    .line 114
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 115
    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->inputFile:Ljava/io/File;

    .line 116
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 115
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

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 381
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->strings:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->hasTableBlock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 384
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 385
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

    .line 235
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 236
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->targetSdkVersion:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 239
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

    .line 300
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 301
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->permissions:Z

    if-eqz v0, :cond_0

    .line 304
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getAndroidManifest()Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 308
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getUsesPermissions()Ljava/util/List;

    move-result-object p1

    .line 309
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    .line 312
    :cond_1
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 314
    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_uses_permission:Ljava/lang/String;

    .line 315
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    const/4 v1, 0x0

    .line 316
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

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 215
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionCode:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 218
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

    .line 221
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 222
    iget-boolean v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->versionName:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 225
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

    .line 366
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 367
    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->xmlStrings:Ljava/util/List;

    .line 368
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 371
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object p0

    .line 372
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 373
    invoke-virtual {p1, v1}, Lcom/reandroid/apk/ApkModule;->loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v2

    const/4 v3, 0x0

    .line 374
    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setApkFile(Lcom/reandroid/arsc/ApkFile;)V

    .line 375
    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 376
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

    .line 388
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 389
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->getInfoWriter()Lcom/reandroid/apkeditor/info/InfoWriter;

    move-result-object v1

    .line 390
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

    .line 391
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Writing: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    .line 392
    invoke-virtual {p1, v2}, Lcom/reandroid/apk/ApkModule;->loadResXmlDocument(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v3

    .line 393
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

    .line 559
    instance-of v0, p0, Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 560
    check-cast p0, Ljava/util/ArrayList;

    goto :goto_0

    .line 562
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object p0, v0

    .line 564
    :goto_0
    new-instance v0, Lcom/reandroid/apkeditor/info/Info$1;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/info/Info$1;-><init>()V

    .line 570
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

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/info/Info;->getOptions()Lcom/reandroid/apkeditor/Options;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apkeditor/info/InfoOptions;

    .line 54
    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->setEnableLog(Z)V

    .line 55
    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->delete(Ljava/io/File;)V

    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Loading: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->inputFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    .line 57
    iget-object v1, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->inputFile:Ljava/io/File;

    .line 58
    invoke-virtual {v0}, Lcom/reandroid/apkeditor/info/InfoOptions;->getFrameworks()[Ljava/io/File;

    move-result-object v2

    .line 57
    invoke-static {p0, v1, v2}, Lcom/reandroid/apk/ApkModule;->loadApkFile(Lcom/reandroid/apk/APKLogger;Ljava/io/File;[Ljava/io/File;)Lcom/reandroid/apk/ApkModule;

    move-result-object v1

    .line 59
    invoke-static {v1}, Lcom/reandroid/apkeditor/Util;->isProtected(Lcom/reandroid/apk/ApkModule;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 61
    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/info/Info;->logWarn(Ljava/lang/String;)V

    return-void

    .line 64
    :cond_1
    invoke-virtual {v1, p0}, Lcom/reandroid/apk/ApkModule;->setAPKLogger(Lcom/reandroid/apk/APKLogger;)V

    .line 65
    iget-object v0, v0, Lcom/reandroid/apkeditor/info/InfoOptions;->outputFile:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 67
    const-string v2, "Writing ..."

    invoke-virtual {p0, v2}, Lcom/reandroid/apkeditor/info/Info;->logMessage(Ljava/lang/String;)V

    .line 69
    :cond_2
    invoke-direct {p0, v1}, Lcom/reandroid/apkeditor/info/Info;->print(Lcom/reandroid/apk/ApkModule;)V

    .line 70
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->flush()V

    .line 71
    invoke-direct {p0}, Lcom/reandroid/apkeditor/info/Info;->close()V

    if-eqz v0, :cond_3

    .line 73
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
