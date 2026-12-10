.class public Lcom/reandroid/arsc/value/ResValue;
.super Lcom/reandroid/arsc/value/ValueItem;
.source "ResValue.java"


# static fields
.field private static final OFFSET_SIZE:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 26
    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/value/ValueItem;-><init>(II)V

    return-void
.end method

.method private getHeader()Lcom/reandroid/arsc/value/EntryHeader;
    .locals 1

    .line 77
    const-class v0, Lcom/reandroid/arsc/value/ResTableEntry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValue;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/ResTableEntry;

    if-eqz p0, :cond_0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/EntryHeader;

    return-object p0

    .line 81
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Unreachable"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private updateBytesLength(Z)V
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 74
    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/value/ResValue;->setBytesLength(IZ)V

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValue;->getHeader()Lcom/reandroid/arsc/value/EntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->getData()I

    move-result p0

    return p0

    .line 101
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/value/ValueItem;->getData()I

    move-result p0

    return p0
.end method

.method public getEntry()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 85
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/ResValue;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public getParentChunk()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getParentChunk()Lcom/reandroid/arsc/chunk/ParentChunk;
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getParentChunk()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public getSize()I
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 53
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/value/ValueItem;->getSize()I

    move-result p0

    return p0
.end method

.method public getType()B
    .locals 1

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValue;->getHeader()Lcom/reandroid/arsc/value/EntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->getType()B

    move-result p0

    return p0

    .line 117
    :cond_0
    invoke-super {p0}, Lcom/reandroid/arsc/value/ValueItem;->getType()B

    move-result p0

    return p0
.end method

.method public isCompact()Z
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValue;->getHeader()Lcom/reandroid/arsc/value/EntryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->isCompact()Z

    move-result p0

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    .line 91
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ResValue;->updateBytesLength(Z)V

    if-nez v0, :cond_0

    .line 93
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    return-void
.end method

.method public setCompact(Z)V
    .locals 3

    .line 33
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValue;->getHeader()Lcom/reandroid/arsc/value/EntryHeader;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/EntryHeader;->isCompact()Z

    move-result v1

    if-eq p1, v1, :cond_0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getType()B

    move-result v1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result v2

    .line 39
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->updateBytesLength(Z)V

    .line 40
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/EntryHeader;->setCompact(Z)V

    .line 41
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/value/ResValue;->setType(B)V

    .line 42
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/value/ResValue;->setData(I)V

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 44
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResValue;->setRes0(B)V

    :cond_0
    return-void
.end method

.method public setSize(I)V
    .locals 1

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    if-nez v0, :cond_0

    .line 58
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setSize(I)V

    :cond_0
    return-void
.end method

.method public setType(B)V
    .locals 1

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 123
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValue;->getHeader()Lcom/reandroid/arsc/value/EntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeader;->setType(B)V

    return-void

    .line 125
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->setType(B)V

    return-void
.end method

.method updateSize()V
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    invoke-super {p0}, Lcom/reandroid/arsc/value/ValueItem;->updateSize()V

    :cond_0
    return-void
.end method

.method writeData(I)V
    .locals 1

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->isCompact()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 106
    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValue;->getHeader()Lcom/reandroid/arsc/value/EntryHeader;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/EntryHeader;->setData(I)V

    return-void

    .line 108
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/value/ValueItem;->writeData(I)V

    return-void
.end method
