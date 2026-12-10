.class public Lcom/reandroid/arsc/coder/ReferenceString;
.super Ljava/lang/Object;


# instance fields
.field public final name:Ljava/lang/String;

.field public final packageName:Ljava/lang/String;

.field public final prefix:Ljava/lang/String;

.field public final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/coder/ReferenceString;->prefix:Ljava/lang/String;

    iput-object p2, p0, Lcom/reandroid/arsc/coder/ReferenceString;->packageName:Ljava/lang/String;

    iput-object p3, p0, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    iput-object p4, p0, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    return-void
.end method

.method public static encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/reandroid/arsc/coder/ReferenceString;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public static encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknownResourceId(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/coder/ReferenceString;->parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/coder/ReferenceString;->encode(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    if-nez p0, :cond_3

    if-eqz p2, :cond_2

    return-object p2

    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unknown reference: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    return-object p0
.end method

.method private static isValidResourceName(C)Z
    .locals 1

    const/16 v0, 0x22

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x1

    return p0

    :cond_0
    :pswitch_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x3e
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static isValidResourceName(Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-char v3, p0, v2

    invoke-static {v3}, Lcom/reandroid/arsc/coder/ReferenceString;->isValidResourceName(C)Z

    move-result v3

    if-nez v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_5

    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_5

    const/16 v3, 0x20

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gtz v3, :cond_5

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x40

    if-eq v4, v5, :cond_0

    const/16 v5, 0x3f

    if-eq v4, v5, :cond_0

    return-object v0

    :cond_0
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x2b

    if-eq v5, v6, :cond_1

    move v2, v4

    :cond_1
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x3a

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/2addr v2, v4

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    move-object v6, v0

    :goto_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_3

    return-object v0

    :cond_3
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/2addr v1, v4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ReferenceString;->isValidResourceName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    :cond_4
    new-instance v0, Lcom/reandroid/arsc/coder/ReferenceString;

    invoke-direct {v0, v5, v6, v2, p0}, Lcom/reandroid/arsc/coder/ReferenceString;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-object v0
.end method


# virtual methods
.method public encode(Lcom/reandroid/arsc/chunk/PackageBlock;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/coder/ReferenceString;->encode(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encode(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/arsc/coder/ReferenceString;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    iget-object v3, p0, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance p2, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/ReferenceString;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p1

    invoke-direct {p2, p0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_0
    return-object p2
.end method

.method public encode(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/coder/ReferenceString;->encode(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public encode(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    iget-object v0, p0, Lcom/reandroid/arsc/coder/ReferenceString;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    iget-object v2, p0, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance p2, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/ReferenceString;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p1

    invoke-direct {p2, p0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_0
    return-object p2
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    const-string v0, "?"

    iget-object p0, p0, Lcom/reandroid/arsc/coder/ReferenceString;->prefix:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    return-object p0

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/arsc/coder/ReferenceString;->prefix:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v1, p0, Lcom/reandroid/arsc/coder/ReferenceString;->packageName:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    iget-object v1, p0, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    iget-object p0, p0, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
