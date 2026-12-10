.class public Lcom/reandroid/apkeditor/protect/TableConfuser;
.super Lcom/reandroid/apkeditor/protect/Confuser;


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/protect/Protector;)V
    .locals 1

    const-string v0, "TableConfuser: "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/protect/Confuser;-><init>(Lcom/reandroid/apkeditor/protect/Protector;Ljava/lang/String;)V

    return-void
.end method

.method private confuseTypeNames()V
    .locals 7

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->isKeepAllTypes()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Skip type names"

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->logMessage(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "Type names ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->logMessage(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->listPackages()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypeStringPool()Lcom/reandroid/arsc/pool/TypeStringPool;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/pool/TypeStringPool;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/TypeString;

    invoke-virtual {v3}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/reandroid/apkeditor/protect/TableConfuser;->getReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v3, v5}, Lcom/reandroid/arsc/item/TypeString;->set(Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\' -> \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcom/reandroid/arsc/item/TypeString;->get()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/apkeditor/protect/TableConfuser;->logVerbose(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-void
.end method

.method private confuseWithUnknownChunk()V
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->getApkModule()Lcom/reandroid/apk/ApkModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/apk/ApkModule;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/chunk/UnknownChunk;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;-><init>()V

    new-instance v1, Lcom/reandroid/arsc/item/FixedLengthString;

    const/16 v2, 0x100

    invoke-direct {v1, v2}, Lcom/reandroid/arsc/item/FixedLengthString;-><init>(I)V

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getRepo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/item/FixedLengthString;->set(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/header/HeaderBlock;->getExtraBytes()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object v2

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/FixedLengthString;->getBytes()[B

    move-result-object v3

    array-length v4, v3

    invoke-virtual {v2, v4}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Lcom/reandroid/arsc/item/ByteArray;->putByteArray(I[B)V

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getRepo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/item/FixedLengthString;->set(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->getBody()Lcom/reandroid/arsc/item/ByteArray;

    move-result-object v2

    invoke-virtual {v1}, Lcom/reandroid/arsc/item/FixedLengthString;->getBytes()[B

    move-result-object v3

    array-length v5, v3

    invoke-virtual {v2, v5}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    invoke-virtual {v2, v4, v3}, Lcom/reandroid/arsc/item/ByteArray;->putByteArray(I[B)V

    invoke-static {}, Lcom/reandroid/arsc/ARSCLib;->getRepo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/item/FixedLengthString;->set(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/UnknownChunk;->refresh()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getFirstPlaceHolder()Lcom/reandroid/arsc/container/SingleBlockContainer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->refresh()V

    return-void
.end method

.method private getReplacement(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/protect/TableConfuser;->isKeepType(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "attr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "style"

    if-eqz v1, :cond_0

    move-object v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "plurals"

    goto :goto_0

    :cond_1
    const-string v1, "id"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v0, "mipmap"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v0, v1

    goto :goto_0

    :cond_2
    move-object v0, p1

    :cond_3
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->isKeepType(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    return-object p1

    :cond_5
    return-object v0
.end method


# virtual methods
.method public confuse()V
    .locals 1

    const-string v0, "Confusing ..."

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->logMessage(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->confuseWithUnknownChunk()V

    invoke-direct {p0}, Lcom/reandroid/apkeditor/protect/TableConfuser;->confuseTypeNames()V

    return-void
.end method
