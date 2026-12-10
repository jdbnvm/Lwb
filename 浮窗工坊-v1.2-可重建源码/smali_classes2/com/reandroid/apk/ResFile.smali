.class public Lcom/reandroid/apk/ResFile;
.super Ljava/lang/Object;
.source "ResFile.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# static fields
.field public static EXT_9_PNG:Ljava/lang/String;


# instance fields
.field private final entryList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final inputSource:Lcom/reandroid/archive/InputSource;

.field private mBinXml:Z

.field private mBinXmlChecked:Z

.field private mFileExtension:Ljava/lang/String;

.field private mSelectedEntry:Lcom/reandroid/arsc/value/Entry;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 373
    const-string v0, ".9.png"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/apk/ResFile;->EXT_9_PNG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/archive/InputSource;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/InputSource;",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/reandroid/apk/ResFile;->inputSource:Lcom/reandroid/archive/InputSource;

    .line 49
    iput-object p2, p0, Lcom/reandroid/apk/ResFile;->entryList:Ljava/util/List;

    return-void
.end method

.method private computeFileExtension()Ljava/lang/String;
    .locals 2

    .line 332
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 333
    const-string p0, ".xml"

    return-object p0

    .line 335
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v0

    .line 336
    sget-object v1, Lcom/reandroid/apk/ResFile;->EXT_9_PNG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 337
    sget-object p0, Lcom/reandroid/apk/ResFile;->EXT_9_PNG:Ljava/lang/String;

    return-object p0

    :cond_1
    const/16 v1, 0x2e

    .line 339
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-lez v1, :cond_2

    .line 341
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 345
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/apk/FileMagic;->getExtensionFromMagic(Lcom/reandroid/archive/InputSource;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_3

    .line 349
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    :cond_3
    return-object p0
.end method

.method private getEntries()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object p0, p0, Lcom/reandroid/apk/ResFile;->entryList:Ljava/util/List;

    return-object p0
.end method

.method private getResConfigFromPath()Lcom/reandroid/arsc/value/ResConfig;
    .locals 2

    .line 266
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->splitPath()[Ljava/lang/String;

    move-result-object p0

    .line 268
    array-length v0, p0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    .line 269
    aget-object p0, p0, v0

    const/16 v0, 0x2d

    .line 270
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    .line 272
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 274
    :cond_0
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    .line 276
    :goto_0
    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig;->parse(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$selectMatching$0(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    .line 229
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$selectMatching$1(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    .line 241
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private selectConfigMatching(Ljava/util/List;)Lcom/reandroid/arsc/value/Entry;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Lcom/reandroid/arsc/value/Entry;"
        }
    .end annotation

    .line 248
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    .line 249
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    .line 251
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->getResConfigFromPath()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    .line 253
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 254
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v2

    .line 255
    invoke-virtual {v2, p0}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v1

    :cond_2
    if-eqz v0, :cond_3

    .line 259
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResConfig;->isDefault()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_3
    move-object v0, v1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method private selectMatching()Lcom/reandroid/arsc/value/Entry;
    .locals 4

    .line 220
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 222
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFirst()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    .line 224
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getTypeNameFromPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFirst()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    .line 228
    :cond_1
    new-instance v1, Lcom/reandroid/apk/ResFile$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/reandroid/apk/ResFile$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/reandroid/apk/ResFile;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v0

    .line 230
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFirst()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    .line 233
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    .line 234
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    .line 236
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getEntryNameFromPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    .line 238
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    .line 240
    :cond_4
    new-instance v2, Lcom/reandroid/apk/ResFile$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/reandroid/apk/ResFile$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/reandroid/apk/ResFile;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v1

    .line 242
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 243
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0

    .line 245
    :cond_5
    invoke-direct {p0, v1}, Lcom/reandroid/apk/ResFile;->selectConfigMatching(Ljava/util/List;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method private splitPath()[Ljava/lang/String;
    .locals 2

    .line 321
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;CZ)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public buildOutFile(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    .line 193
    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 194
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public buildPath()Ljava/lang/String;
    .locals 2

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getRootNameFromPath()Ljava/lang/String;

    move-result-object v0

    .line 198
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 199
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    .line 201
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ResFile;->buildPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public buildPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 204
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x2f

    if-eqz p1, :cond_0

    .line 207
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    const-string v3, "/"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 209
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 212
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 215
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFileExtension()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public delete()V
    .locals 1

    const/4 v0, 0x1

    .line 72
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ResFile;->delete(Z)V

    return-void
.end method

.method public delete(Z)V
    .locals 3

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    const/4 v2, 0x1

    .line 76
    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/value/Entry;->setNull(Z)V

    if-nez p1, :cond_0

    .line 78
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v2

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/chunk/TypeBlock;->removeNullEntries(I)Z

    goto :goto_0

    .line 81
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->getEntries()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 358
    :cond_0
    instance-of v0, p1, Lcom/reandroid/apk/ResFile;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 361
    :cond_1
    check-cast p1, Lcom/reandroid/apk/ResFile;

    .line 362
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public get(I)Lcom/reandroid/arsc/value/Entry;
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->getEntries()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public getEntryList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 88
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->getEntries()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getEntryNameFromPath()Ljava/lang/String;
    .locals 3

    .line 293
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->splitPath()[Ljava/lang/String;

    move-result-object p0

    .line 295
    array-length v0, p0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const/4 v0, 0x2

    .line 296
    aget-object p0, p0, v0

    .line 297
    sget-object v0, Lcom/reandroid/apk/ResFile;->EXT_9_PNG:Ljava/lang/String;

    .line 298
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 299
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v0, 0x2e

    .line 301
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_1

    .line 303
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getFileExtension()Ljava/lang/String;
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/reandroid/apk/ResFile;->mFileExtension:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 326
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->computeFileExtension()Ljava/lang/String;

    move-result-object v0

    .line 327
    iput-object v0, p0, Lcom/reandroid/apk/ResFile;->mFileExtension:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 0

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFirst()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ResFile;->get(I)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getInputSource()Lcom/reandroid/archive/InputSource;
    .locals 0

    .line 156
    iget-object p0, p0, Lcom/reandroid/apk/ResFile;->inputSource:Lcom/reandroid/archive/InputSource;

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResXmlDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 2

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->isBinaryXml()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 102
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->readAsXmlDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v1
.end method

.method public getRootNameFromPath()Ljava/lang/String;
    .locals 2

    .line 310
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->splitPath()[Ljava/lang/String;

    move-result-object p0

    .line 311
    array-length v0, p0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    .line 312
    aget-object p0, p0, v0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 1

    .line 317
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->splitPath()[Ljava/lang/String;

    move-result-object p0

    .line 318
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    return-object p0
.end method

.method public getTypeNameFromPath()Ljava/lang/String;
    .locals 2

    .line 281
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->splitPath()[Ljava/lang/String;

    move-result-object p0

    .line 283
    array-length v0, p0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    .line 284
    aget-object p0, p0, v0

    const/16 v0, 0x2d

    .line 285
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 287
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 366
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isBinaryXml()Z
    .locals 3

    .line 159
    iget-boolean v0, p0, Lcom/reandroid/apk/ResFile;->mBinXmlChecked:Z

    if-eqz v0, :cond_0

    .line 160
    iget-boolean p0, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z

    return p0

    :cond_0
    const/4 v0, 0x1

    .line 162
    iput-boolean v0, p0, Lcom/reandroid/apk/ResFile;->mBinXmlChecked:Z

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v1

    .line 164
    instance-of v2, v1, Lcom/reandroid/apk/xmlencoder/XMLEncodeSource;

    if-nez v2, :cond_1

    instance-of v2, v1, Lcom/reandroid/apk/JsonXmlInputSource;

    if-nez v2, :cond_1

    .line 167
    instance-of v2, v1, Lcom/reandroid/archive/BlockInputSource;

    if-eqz v2, :cond_2

    .line 168
    move-object v2, v1

    check-cast v2, Lcom/reandroid/archive/BlockInputSource;

    .line 169
    invoke-virtual {v2}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    .line 170
    instance-of v2, v2, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz v2, :cond_2

    .line 171
    iput-boolean v0, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z

    goto :goto_0

    .line 166
    :cond_1
    iput-boolean v0, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z

    .line 174
    :cond_2
    :goto_0
    iget-boolean v2, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z

    if-nez v2, :cond_3

    const/16 v2, 0x8

    .line 177
    :try_start_0
    invoke-virtual {v1, v2}, Lcom/reandroid/archive/InputSource;->getBytes(I)[B

    move-result-object v1

    .line 176
    invoke-static {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->isResXmlBlock([B)Z

    move-result v1

    iput-boolean v1, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 181
    :catch_0
    iget-boolean v1, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 183
    :try_start_1
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->readAsXmlDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v1

    .line 184
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v0

    iput-boolean v1, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 189
    :catch_1
    :cond_3
    iget-boolean p0, p0, Lcom/reandroid/apk/ResFile;->mBinXml:Z

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->getEntries()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public pickOne()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/reandroid/apk/ResFile;->mSelectedEntry:Lcom/reandroid/arsc/value/Entry;

    if-nez v0, :cond_0

    .line 139
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->selectMatching()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/apk/ResFile;->mSelectedEntry:Lcom/reandroid/arsc/value/Entry;

    :cond_0
    return-object v0
.end method

.method public readAsXmlDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    .line 109
    instance-of v1, v0, Lcom/reandroid/archive/BlockInputSource;

    if-eqz v1, :cond_0

    .line 110
    check-cast v0, Lcom/reandroid/archive/BlockInputSource;

    .line 111
    invoke-virtual {v0}, Lcom/reandroid/archive/BlockInputSource;->getBlock()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    .line 112
    instance-of v1, v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    if-eqz v1, :cond_0

    .line 113
    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    return-object v0

    .line 116
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;-><init>()V

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->readBytes(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public setFilePath(Ljava/lang/String;)V
    .locals 1

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/InputSource;->setAlias(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/Entry;

    .line 149
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ResValue;->setValueAsString(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public size()I
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/reandroid/apk/ResFile;->getEntries()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 370
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getFilePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validateTypeDirectoryName()Ljava/lang/String;
    .locals 2

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getRootNameFromPath()Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 124
    sget-object v0, Lcom/reandroid/arsc/chunk/PackageBlock;->RES_DIRECTORY_NAME:Ljava/lang/String;

    .line 126
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/ResFile;->validateTypeDirectoryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validateTypeDirectoryName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->pickOne()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 133
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 134
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResConfig;->getQualifiers()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-static {p1, v0}, Lcom/reandroid/utils/io/FileUtil;->combineUnixPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/apk/ResFile;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/utils/io/FileUtil;->combineUnixPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
