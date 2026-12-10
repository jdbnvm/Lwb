.class public Lcom/reandroid/apkeditor/smali/SmaliDecompiler;
.super Ljava/lang/Object;
.source "SmaliDecompiler.java"

# interfaces
.implements Lcom/reandroid/apk/DexDecoder;


# instance fields
.field private apkLogger:Lcom/reandroid/apk/APKLogger;

.field private final decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

.field private mComment:Lcom/reandroid/apkeditor/smali/ResourceComment;

.field private mCurrentOpcodes:Lorg/jf/dexlib2/Opcodes;

.field private mDexForCommentLoaded:Z

.field private smaliWriterSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;

.field private final tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/apkeditor/decompile/DecompileOptions;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    .line 60
    iput-object p2, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    return-void
.end method

.method private disassembleWithInternalDexLib(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->noDexDebug:Z

    if-eqz v0, :cond_0

    .line 159
    new-instance v0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda0;-><init>()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 163
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/apk/DexFileInputSource;->openStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/reandroid/dex/model/DexFile;->read(Ljava/io/InputStream;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexFile;

    move-result-object v0

    .line 164
    invoke-virtual {p1}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexFile;->setSimpleName(Ljava/lang/String;)V

    .line 165
    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->logBaksmaliDex(Lcom/reandroid/dex/model/DexFile;)Z

    .line 167
    iget-object v1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v1, v1, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->noDexDebug:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->isDebugRemoved(Lcom/reandroid/dex/model/DexClassRepository;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    .line 170
    :goto_1
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->removeAnnotations(Lcom/reandroid/dex/model/DexClassRepository;)Z

    move-result v4

    if-nez v4, :cond_2

    if-nez v1, :cond_2

    move v2, v3

    .line 172
    :cond_2
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->getSmaliWriterSetting(Lcom/reandroid/dex/model/DexClassRepository;)Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v1

    .line 173
    new-instance v3, Ljava/io/File;

    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->toSmaliRoot(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFile;->buildSmaliDirectoryName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 174
    invoke-virtual {v0, v1, v3}, Lcom/reandroid/dex/model/DexFile;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;)V

    .line 175
    iget-boolean v3, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mDexForCommentLoaded:Z

    if-nez v3, :cond_3

    .line 176
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearClassComments()V

    .line 177
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearMethodComments()V

    .line 179
    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexFile;->close()V

    if-nez v2, :cond_4

    .line 181
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->writeDexCache(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V

    :cond_4
    return-void
.end method

.method private disassembleWithJesusFrekeLib(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Baksmali: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->logMessage(Ljava/lang/String;)V

    .line 144
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->toOutDir(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 145
    new-instance v1, Lorg/jf/baksmali/BaksmaliOptions;

    invoke-direct {v1}, Lorg/jf/baksmali/BaksmaliOptions;-><init>()V

    const/4 v2, 0x1

    .line 146
    iput-boolean v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->localsDirective:Z

    .line 147
    iput-boolean v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->sequentialLabels:Z

    .line 148
    iput-boolean v2, v1, Lorg/jf/baksmali/BaksmaliOptions;->skipDuplicateLineNumbers:Z

    .line 149
    iget-object v3, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v3, v3, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->noDexDebug:Z

    xor-int/2addr v3, v2

    iput-boolean v3, v1, Lorg/jf/baksmali/BaksmaliOptions;->debugInfo:Z

    .line 150
    iget-object v3, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v3, v3, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->dexMarkers:Z

    iput-boolean v3, v1, Lorg/jf/baksmali/BaksmaliOptions;->dumpMarkers:Z

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->getComment()Lcom/reandroid/apkeditor/smali/ResourceComment;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/jf/baksmali/BaksmaliOptions;->setCommentProvider(Lorg/jf/baksmali/CommentProvider;)V

    .line 152
    invoke-direct {p0, p1, v1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->getInputDexFile(Lcom/reandroid/apk/DexFileInputSource;Lorg/jf/baksmali/BaksmaliOptions;)Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object v3

    .line 153
    invoke-static {v3, v0, v2, v1}, Lorg/jf/baksmali/Baksmali;->disassembleDexFile(Lorg/jf/dexlib2/iface/DexFile;Ljava/io/File;ILorg/jf/baksmali/BaksmaliOptions;)Z

    .line 154
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->writeDexCache(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V

    return-void
.end method

.method private getInputDexFile(Lcom/reandroid/apk/DexFileInputSource;Lorg/jf/baksmali/BaksmaliOptions;)Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 216
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 217
    invoke-virtual {p1, v0}, Lcom/reandroid/apk/DexFileInputSource;->write(Ljava/io/OutputStream;)J

    .line 218
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 219
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const/4 v0, 0x0

    .line 220
    invoke-static {p1, v0}, Lorg/jf/dexlib2/dexbacked/raw/HeaderItem;->getVersion([BI)I

    move-result v0

    .line 221
    invoke-static {v0}, Lorg/jf/dexlib2/VersionMap;->mapDexVersionToApi(I)I

    move-result v0

    .line 222
    iput v0, p2, Lorg/jf/baksmali/BaksmaliOptions;->apiLevel:I

    .line 223
    iget-object p2, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mCurrentOpcodes:Lorg/jf/dexlib2/Opcodes;

    if-eqz p2, :cond_0

    .line 224
    iget v1, p2, Lorg/jf/dexlib2/Opcodes;->api:I

    if-eq v0, v1, :cond_1

    .line 225
    :cond_0
    invoke-static {v0}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p2

    .line 226
    iput-object p2, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mCurrentOpcodes:Lorg/jf/dexlib2/Opcodes;

    .line 228
    :cond_1
    new-instance p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0, p2, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    return-object p0
.end method

.method private getSmaliWriterSetting(Lcom/reandroid/dex/model/DexClassRepository;)Lcom/reandroid/dex/smali/SmaliWriterSetting;
    .locals 2

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->getSmaliWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v0

    .line 243
    iget-boolean v1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mDexForCommentLoaded:Z

    if-nez v1, :cond_0

    .line 244
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearClassComments()V

    .line 245
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearMethodComments()V

    .line 246
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    const-string v1, "detail"

    invoke-virtual {p0, v1}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->containsCommentLevel(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 247
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->addClassComments(Lcom/reandroid/dex/model/DexClassRepository;)V

    .line 248
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->addMethodComments(Lcom/reandroid/dex/model/DexClassRepository;)V

    :cond_0
    return-object v0
.end method

.method private initializeSmaliComment(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V
    .locals 3

    .line 267
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    const-string v1, "off"

    invoke-virtual {v0, v1}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->containsCommentLevel(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    .line 268
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setResourceIdComment(Lcom/reandroid/dex/smali/formatters/ResourceIdComment;)V

    .line 269
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearClassComments()V

    .line 270
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearMethodComments()V

    const/4 p0, 0x0

    .line 271
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setEnableComments(Z)V

    return-void

    .line 274
    :cond_0
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    const-string v1, "detail"

    invoke-virtual {v0, v1}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->containsCommentLevel(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 275
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setEnableComments(Z)V

    .line 276
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_1

    .line 277
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment;->of(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Locale;)Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setResourceIdComment(Lcom/reandroid/dex/smali/formatters/ResourceIdComment;)V

    .line 280
    :cond_1
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    const-string v2, "full"

    invoke-virtual {v0, v2}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->containsCommentLevel(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    .line 281
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setMaximumCommentLines(I)V

    .line 282
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setCommentUnicodeStrings(Z)V

    .line 284
    :cond_2
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    const-string v0, "detail2"

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->containsCommentLevel(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 285
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setCommentUnicodeStrings(Z)V

    :cond_3
    return-void
.end method

.method private initializeSmaliWriterSetting(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V
    .locals 0

    .line 263
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->initializeSmaliComment(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V

    .line 264
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean p0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->smaliRegisters:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setLocalRegistersCount(Z)V

    return-void
.end method

.method private static isDebugRemoved(Lcom/reandroid/dex/model/DexClassRepository;)Z
    .locals 4

    .line 289
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;)Ljava/util/Iterator;

    move-result-object v0

    .line 290
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 291
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/MapList;

    .line 292
    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/sections/MapList;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 294
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/model/DexClassRepository;->getCount(Lcom/reandroid/dex/sections/SectionType;)I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v2
.end method

.method static synthetic lambda$decodeDex$0(Lcom/reandroid/dex/sections/SectionType;)Z
    .locals 1

    .line 96
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$disassembleWithInternalDexLib$1(Lcom/reandroid/dex/sections/SectionType;)Z
    .locals 1

    .line 159
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private loadMinimalDexForComment(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/dex/model/DexDirectory;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    const-string v1, "detail"

    invoke-virtual {v0, v1}, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->containsCommentLevel(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 134
    :cond_0
    const-string v0, "Loading basic structures of dex ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->logMessage(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object p1

    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->minimal()Ljava/util/function/Predicate;

    move-result-object v0

    .line 135
    invoke-static {p1, v0}, Lcom/reandroid/dex/model/DexDirectory;->fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p1

    const/4 v0, 0x0

    .line 137
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mDexForCommentLoaded:Z

    .line 138
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->getSmaliWriterSetting(Lcom/reandroid/dex/model/DexClassRepository;)Lcom/reandroid/dex/smali/SmaliWriterSetting;

    const/4 v0, 0x1

    .line 139
    iput-boolean v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mDexForCommentLoaded:Z

    return-object p1
.end method

.method private logMessage(Ljava/lang/String;)V
    .locals 0

    .line 304
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->apkLogger:Lcom/reandroid/apk/APKLogger;

    if-eqz p0, :cond_0

    .line 306
    invoke-interface {p0, p1}, Lcom/reandroid/apk/APKLogger;->logMessage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private removeAnnotations(Lcom/reandroid/dex/model/DexClassRepository;)Z
    .locals 3

    .line 186
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-object p0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->removeAnnotations:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 187
    invoke-static {v2}, Lcom/reandroid/dex/key/TypeKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-interface {p1, v2}, Lcom/reandroid/dex/model/DexClassRepository;->removeAnnotations(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private toOutDir(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 200
    invoke-virtual {p1}, Lcom/reandroid/apk/DexFileInputSource;->getDexNumber()I

    move-result p1

    .line 201
    const-string v0, "classes"

    if-eqz p1, :cond_0

    .line 202
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 204
    :cond_0
    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->toSmaliRoot(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 205
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 206
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    .line 207
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    :cond_1
    return-object p1
.end method

.method private toSmaliRoot(Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 212
    new-instance p0, Ljava/io/File;

    sget-object v0, Lcom/reandroid/apk/DexDecoder;->SMALI_DIRECTORY_NAME:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method private writeDexCache(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean p0, p0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->noCache:Z

    if-nez p0, :cond_0

    .line 193
    new-instance p0, Ljava/io/File;

    const-string v0, ".cache"

    invoke-direct {p0, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 194
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Lcom/reandroid/apk/DexFileInputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 195
    invoke-virtual {p1, p2}, Lcom/reandroid/apk/DexFileInputSource;->write(Ljava/io/File;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public decodeDex(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-object v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->dexLib:Ljava/lang/String;

    const-string v1, "internal"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 74
    invoke-super {p0, p1, p2}, Lcom/reandroid/apk/DexDecoder;->decodeDex(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V

    return-void

    .line 78
    :cond_0
    const-class v0, Lcom/reandroid/dex/model/DexDirectory;

    invoke-virtual {p1, v0}, Lcom/reandroid/apk/ApkModule;->getTag(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/model/DexDirectory;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_4

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 81
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Dex files: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->logMessage(Ljava/lang/String;)V

    .line 82
    iget-object v3, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget v3, v3, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->loadDex:I

    const/4 v4, 0x0

    if-le v0, v3, :cond_2

    .line 84
    iget-object v1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget v1, v1, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->loadDex:I

    mul-int/lit8 v1, v1, 0x5

    if-ge v0, v1, :cond_1

    .line 85
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->loadMinimalDexForComment(Lcom/reandroid/apk/ApkModule;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v4

    .line 87
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/reandroid/apk/DexDecoder;->decodeDex(Lcom/reandroid/apk/ApkModule;Ljava/io/File;)V

    if-eqz v4, :cond_6

    .line 89
    invoke-virtual {v4}, Lcom/reandroid/dex/model/DexDirectory;->close()V

    return-void

    .line 93
    :cond_2
    const-string v0, "Loading full dex files ..."

    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->logMessage(Ljava/lang/String;)V

    .line 95
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->noDexDebug:Z

    if-eqz v0, :cond_3

    .line 96
    new-instance v4, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda1;-><init>()V

    .line 100
    :cond_3
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getZipEntryMap()Lcom/reandroid/archive/ZipEntryMap;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/reandroid/dex/model/DexDirectory;->fromZip(Lcom/reandroid/archive/ZipEntryMap;Ljava/util/function/Predicate;)Lcom/reandroid/dex/model/DexDirectory;

    move-result-object v0

    .line 101
    iget-object v3, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v3, v3, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->noDexDebug:Z

    if-eqz v3, :cond_4

    invoke-static {v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->isDebugRemoved(Lcom/reandroid/dex/model/DexClassRepository;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v3, v1

    goto :goto_0

    :cond_4
    move v3, v2

    .line 106
    :goto_0
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->removeAnnotations(Lcom/reandroid/dex/model/DexClassRepository;)Z

    move-result v4

    if-nez v4, :cond_5

    if-nez v3, :cond_5

    move v1, v2

    .line 108
    :cond_5
    invoke-direct {p0, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->toSmaliRoot(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 109
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->getSmaliWriterSetting(Lcom/reandroid/dex/model/DexClassRepository;)Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v3

    .line 110
    new-instance v4, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/apkeditor/smali/SmaliDecompiler;)V

    invoke-virtual {v0, v3, v2, v4}, Lcom/reandroid/dex/model/DexDirectory;->writeSmali(Lcom/reandroid/dex/smali/SmaliWriterSetting;Ljava/io/File;Ljava/util/function/Predicate;)V

    .line 111
    invoke-virtual {v3}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearClassComments()V

    .line 112
    invoke-virtual {v3}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->clearMethodComments()V

    .line 113
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexDirectory;->close()V

    if-nez v1, :cond_6

    .line 115
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-boolean v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->noCache:Z

    if-nez v0, :cond_6

    .line 116
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listDexFiles()Ljava/util/List;

    move-result-object p1

    .line 117
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apk/DexFileInputSource;

    .line 118
    invoke-direct {p0, v0, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->writeDexCache(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V

    goto :goto_1

    :cond_6
    return-void
.end method

.method public decodeDex(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->decompileOptions:Lcom/reandroid/apkeditor/decompile/DecompileOptions;

    iget-object v0, v0, Lcom/reandroid/apkeditor/decompile/DecompileOptions;->dexLib:Ljava/lang/String;

    const-string v1, "internal"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->disassembleWithInternalDexLib(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V

    return-void

    .line 68
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->disassembleWithJesusFrekeLib(Lcom/reandroid/apk/DexFileInputSource;Ljava/io/File;)V

    return-void
.end method

.method public getComment()Lcom/reandroid/apkeditor/smali/ResourceComment;
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mComment:Lcom/reandroid/apkeditor/smali/ResourceComment;

    if-nez v0, :cond_0

    .line 233
    iget-object v1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v1, :cond_0

    .line 234
    new-instance v0, Lcom/reandroid/apkeditor/smali/ResourceComment;

    iget-object v1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v0, v1}, Lcom/reandroid/apkeditor/smali/ResourceComment;-><init>(Lcom/reandroid/arsc/chunk/TableBlock;)V

    .line 235
    iput-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->mComment:Lcom/reandroid/apkeditor/smali/ResourceComment;

    :cond_0
    return-object v0
.end method

.method public getSmaliWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->smaliWriterSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;

    if-nez v0, :cond_0

    .line 256
    new-instance v0, Lcom/reandroid/dex/smali/SmaliWriterSetting;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;-><init>()V

    .line 257
    iput-object v0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->smaliWriterSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;

    .line 258
    invoke-direct {p0, v0}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->initializeSmaliWriterSetting(Lcom/reandroid/dex/smali/SmaliWriterSetting;)V

    .line 260
    :cond_0
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->smaliWriterSetting:Lcom/reandroid/dex/smali/SmaliWriterSetting;

    return-object p0
.end method

.method logBaksmaliDex(Lcom/reandroid/dex/model/DexFile;)Z
    .locals 4

    .line 123
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 124
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 125
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Baksmali: v0"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getVersion()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "<"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 126
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getDexClassesCount()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 125
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->logMessage(Ljava/lang/String;)V

    return v1
.end method

.method public setApkLogger(Lcom/reandroid/apk/APKLogger;)V
    .locals 0

    .line 301
    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->apkLogger:Lcom/reandroid/apk/APKLogger;

    return-void
.end method
