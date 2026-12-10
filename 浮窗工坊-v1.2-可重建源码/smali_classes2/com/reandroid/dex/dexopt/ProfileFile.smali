.class public abstract Lcom/reandroid/dex/dexopt/ProfileFile;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "ProfileFile.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final DECODE_DIR_NAME:Ljava/lang/String;

.field public static final JSON_NAME_PROF:Ljava/lang/String;

.field public static final JSON_NAME_PROFM:Ljava/lang/String;

.field public static final NAME_PROF:Ljava/lang/String;

.field public static final NAME_PROFM:Ljava/lang/String;

.field public static final PATH_PROF:Ljava/lang/String;

.field public static final PATH_PROFM:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 143
    const-string v0, "dexopt"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->DECODE_DIR_NAME:Ljava/lang/String;

    .line 145
    const-string v0, "baseline.prof"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->NAME_PROF:Ljava/lang/String;

    .line 146
    const-string v0, "baseline.profm"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->NAME_PROFM:Ljava/lang/String;

    .line 148
    const-string v0, "baseline.prof.json"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROF:Ljava/lang/String;

    .line 149
    const-string v0, "baseline.profm.json"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->JSON_NAME_PROFM:Ljava/lang/String;

    .line 151
    const-string v0, "assets/dexopt/baseline.prof"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROF:Ljava/lang/String;

    .line 152
    const-string v0, "assets/dexopt/baseline.profm"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileFile;->PATH_PROFM:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    return-void
.end method

.method static synthetic lambda$syncApk$0(Lcom/reandroid/archive/ZipEntryMap;Ljava/lang/String;)Z
    .locals 0

    .line 68
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->contains(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$syncApk$1(Ljava/lang/String;)Z
    .locals 0

    .line 70
    invoke-static {p0}, Lcom/reandroid/dex/model/DexFile;->getDexFileNumber(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public abstract body()Lcom/reandroid/dex/dexopt/ProfileBody;
.end method

.method public ensureDex(Lcom/reandroid/dex/model/DexFile;)V
    .locals 2

    .line 77
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 78
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 81
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    .line 85
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    .line 86
    invoke-interface {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    return-void

    .line 79
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unnamed dex: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->magic()Lcom/reandroid/dex/dexopt/ProfileMagic;

    move-result-object v0

    const-string v1, "magic"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileMagic;->set(I)V

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->version()Lcom/reandroid/dex/dexopt/ProfileVersion;

    move-result-object v0

    const-string v1, "version"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->name(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    const-string v0, "body"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    return-object p0
.end method

.method public getBytes()[B
    .locals 1

    .line 121
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    invoke-direct {v0}, Lcom/reandroid/common/BytesOutputStream;-><init>()V

    .line 123
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->writeBytes(Ljava/io/OutputStream;)I

    .line 124
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 1

    .line 50
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object v0

    if-nez v0, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->createNew()Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    .line 53
    invoke-interface {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileData;->setName(Ljava/lang/String;)V

    return-object p0

    :cond_0
    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/dexopt/ProfileData;",
            ">;"
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->link(Lcom/reandroid/dex/model/DexFile;)V

    return-void
.end method

.method public abstract magic()Lcom/reandroid/dex/dexopt/ProfileMagic;
.end method

.method protected onRefreshed()V
    .locals 0

    .line 99
    invoke-super {p0}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onRefreshed()V

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->refresh()V

    return-void
.end method

.method public removeData(Ljava/lang/String;)Z
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->removeData(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public removeIfName(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->removeIfName(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public syncApk(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 1

    .line 68
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileFile$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/archive/ZipEntryMap;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->removeIfName(Ljava/util/function/Predicate;)Z

    .line 69
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileFile$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileFile$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->iteratorWithPath(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 71
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    .line 73
    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileFile;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 105
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->magic()Lcom/reandroid/dex/dexopt/ProfileMagic;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileMagic;->get()I

    move-result v1

    const-string v2, "magic"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->version()Lcom/reandroid/dex/dexopt/ProfileVersion;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/dexopt/ProfileVersion;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "version"

    invoke-virtual {v0, v2, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    const-string v1, "body"

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "magic="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->magic()Lcom/reandroid/dex/dexopt/ProfileMagic;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->version()Lcom/reandroid/dex/dexopt/ProfileVersion;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", body="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileFile;->body()Lcom/reandroid/dex/dexopt/ProfileBody;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->update(Lcom/reandroid/dex/model/DexFile;)V

    return-void
.end method

.method public abstract version()Lcom/reandroid/dex/dexopt/ProfileVersion;
.end method

.method public write(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    invoke-static {p1}, Lcom/reandroid/utils/io/FileUtil;->outputStream(Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object p1

    .line 132
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileFile;->writeBytes(Ljava/io/OutputStream;)I

    .line 133
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method
