.class public Lcom/reandroid/arsc/value/LibraryInfo;
.super Lcom/reandroid/arsc/base/Block;

# interfaces
.implements Lcom/reandroid/json/JSONConvert;
.implements Lcom/reandroid/arsc/model/ResourceLibrary;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/base/Block;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;",
        "Lcom/reandroid/arsc/model/ResourceLibrary;"
    }
.end annotation


# instance fields
.field private final mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

.field private final mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    new-instance v1, Lcom/reandroid/arsc/item/FixedLengthString;

    const/16 v2, 0x100

    invoke-direct {v1, v2}, Lcom/reandroid/arsc/item/FixedLengthString;-><init>(I)V

    iput-object v1, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/item/IntegerItem;->setIndex(I)V

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/FixedLengthString;->setIndex(I)V

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/item/FixedLengthString;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->countBytes()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->countBytes()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/LibraryInfo;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 1

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/LibraryInfo;->setId(I)V

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/LibraryInfo;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public getBytes()[B
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerItem;->getBytes()[B

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->getBytes()[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/LibraryInfo;->addBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public getId()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/FixedLengthString;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/model/ResourceLibrary;->toPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/reandroid/arsc/model/ResourceLibrary;->URI_ANDROID:Ljava/lang/String;

    return-object p0

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/model/ResourceLibrary;->URI_RES_AUTO:Ljava/lang/String;

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/value/LibraryInfo;)V
    .locals 3

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/LibraryInfo;->setName(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not add different id libraries: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "!="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_1

    const/4 p0, 0x1

    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    :cond_1
    iget-object v0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->writeBytes(Ljava/io/OutputStream;)I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public packageNameMatches(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/reandroid/arsc/model/ResourceLibrary;->packageNameMatches(Lcom/reandroid/arsc/model/ResourceLibrary;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setId(I)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageId:Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/value/LibraryInfo;->mPackageName:Lcom/reandroid/arsc/item/FixedLengthString;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/FixedLengthString;->set(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    const-string v1, "name"

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LIBRARY{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getId()I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/LibraryInfo;->getName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "NULL"

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
