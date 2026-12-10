.class final Lcom/reandroid/arsc/chunk/PackageBlock$4;
.super Lcom/reandroid/arsc/chunk/PackageBlock;
.source "PackageBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/PackageBlock;->createEmptyPackage(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 1002
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$4;->val$tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1002
    check-cast p1, Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->compareTo(Lcom/reandroid/arsc/chunk/PackageBlock;)I

    move-result p0

    return p0
.end method

.method public countBytes()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 1002
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-super {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public getBytes()[B
    .locals 0

    const/4 p0, 0x0

    .line 1041
    new-array p0, p0, [B

    return-object p0
.end method

.method public getId()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getMainChunk()Lcom/reandroid/arsc/chunk/MainChunk;
    .locals 0

    .line 1002
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getMainChunk()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 1027
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->EMPTY_PACKAGE_NAME:Ljava/lang/String;

    return-object p0
.end method

.method public bridge synthetic getSpecStringPool()Lcom/reandroid/arsc/pool/StringPool;
    .locals 0

    .line 1002
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getSpecStringPool()Lcom/reandroid/arsc/pool/SpecStringPool;

    move-result-object p0

    return-object p0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 0

    .line 1013
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/PackageBlock$4;->val$tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isNull()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1045
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can\'t read on empty package"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1049
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can\'t write on empty package"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setId(I)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 1022
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can\'t set id to empty package"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1031
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_0

    .line 1032
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can\'t set name to empty package"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 1002
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 1053
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock$4;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
