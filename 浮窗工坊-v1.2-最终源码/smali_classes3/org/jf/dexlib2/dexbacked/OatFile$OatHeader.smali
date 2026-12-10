.class Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;
.super Ljava/lang/Object;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OatHeader"
.end annotation


# instance fields
.field private final headerOffset:I

.field private final keyValueStoreOffset:I

.field final synthetic this$0:Lorg/jf/dexlib2/dexbacked/OatFile;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/OatFile;I)V
    .locals 0

    .line 246
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 247
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    .line 248
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0xaa

    if-lt p1, p2, :cond_0

    const/16 p1, 0x38

    .line 249
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    .line 250
    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0xa6

    if-lt p1, p2, :cond_1

    const/16 p1, 0x40

    .line 251
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    .line 252
    :cond_1
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0xa2

    if-lt p1, p2, :cond_2

    const/16 p1, 0x44

    .line 253
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    .line 254
    :cond_2
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    const/16 p2, 0x7f

    if-lt p1, p2, :cond_3

    const/16 p1, 0x4c

    .line 255
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void

    :cond_3
    const/16 p1, 0x48

    .line 257
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    return-void
.end method

.method static synthetic access$1200(Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;)I
    .locals 0

    .line 242
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    return p0
.end method


# virtual methods
.method public getDexFileCount()I
    .locals 1

    .line 282
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/lit8 p0, p0, 0x14

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/OatFile;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getDexListStart()I
    .locals 3

    .line 335
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result v0

    .line 338
    iget v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    const/16 v2, 0x7f

    if-lt v0, v2, :cond_0

    .line 336
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    add-int/lit8 v0, v1, 0x18

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/dexbacked/OatFile;->readSmallUint(I)I

    move-result p0

    :goto_0
    add-int/2addr v1, p0

    return v1

    .line 338
    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getHeaderSize()I

    move-result p0

    goto :goto_0
.end method

.method public getHeaderSize()I
    .locals 2

    .line 294
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result v0

    const/16 v1, 0x38

    if-lt v0, v1, :cond_0

    .line 297
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getKeyValueStoreSize()I

    move-result p0

    add-int/2addr v0, p0

    return v0

    .line 295
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unsupported oat version"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getKeyValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 302
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getKeyValueStoreSize()I

    move-result v0

    .line 304
    iget v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    iget v2, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    :goto_0
    if-ge v1, v0, :cond_5

    move v2, v1

    .line 309
    :goto_1
    const-string v3, "Oat file contains truncated key value store"

    if-ge v2, v0, :cond_4

    iget-object v4, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget-object v4, v4, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    aget-byte v4, v4, v2

    if-eqz v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 317
    :cond_0
    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget-object v5, v5, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    sub-int v6, v2, v1

    invoke-direct {v4, v5, v1, v6}, Ljava/lang/String;-><init>([BII)V

    .line 318
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    add-int/lit8 v2, v2, 0x1

    move p1, v2

    :goto_2
    if-ge p1, v0, :cond_2

    .line 320
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    aget-byte v1, v1, p1

    if-eqz v1, :cond_1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 327
    :cond_1
    new-instance v0, Ljava/lang/String;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    sub-int/2addr p1, v2

    invoke-direct {v0, p0, v2, p1}, Ljava/lang/String;-><init>([BII)V

    return-object v0

    .line 324
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    invoke-direct {p0, v3}, Lorg/jf/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    add-int/lit8 v1, v2, 0x1

    goto :goto_0

    .line 313
    :cond_4
    new-instance p0, Lorg/jf/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    invoke-direct {p0, v3}, Lorg/jf/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKeyValueStoreSize()I
    .locals 2

    .line 286
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result v0

    const/16 v1, 0x38

    if-lt v0, v1, :cond_0

    .line 289
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->keyValueStoreOffset:I

    add-int/lit8 v0, v0, -0x4

    .line 290
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr p0, v0

    invoke-virtual {v1, p0}, Lorg/jf/dexlib2/dexbacked/OatFile;->readSmallUint(I)I

    move-result p0

    return p0

    .line 287
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unsupported oat version"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getVersion()I
    .locals 3

    .line 278
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/lit8 p0, p0, 0x4

    const/4 v2, 0x3

    invoke-direct {v0, v1, p0, v2}, Ljava/lang/String;-><init>([BII)V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public isValid()Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 262
    :goto_0
    invoke-static {}, Lorg/jf/dexlib2/dexbacked/OatFile;->access$200()[B

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 263
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget-object v2, v2, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    iget v3, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr v3, v1

    aget-byte v2, v2, v3

    invoke-static {}, Lorg/jf/dexlib2/dexbacked/OatFile;->access$200()[B

    move-result-object v3

    aget-byte v3, v3, v1

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    .line 274
    :goto_1
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    const/4 v3, 0x7

    if-ge v1, v3, :cond_3

    .line 269
    iget-object v2, v2, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    iget v3, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr v3, v1

    aget-byte v2, v2, v3

    const/16 v3, 0x30

    if-lt v2, v3, :cond_2

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    iget-object v2, v2, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    iget v3, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr v3, v1

    aget-byte v2, v2, v3

    const/16 v3, 0x39

    if-gt v2, v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return v0

    .line 274
    :cond_3
    iget-object v1, v2, Lorg/jf/dexlib2/dexbacked/OatFile;->buf:[B

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/OatFile$OatHeader;->headerOffset:I

    add-int/2addr p0, v3

    aget-byte p0, v1, p0

    if-nez p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    return v0
.end method
