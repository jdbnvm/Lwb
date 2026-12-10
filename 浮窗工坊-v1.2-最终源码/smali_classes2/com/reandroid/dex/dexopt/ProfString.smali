.class public Lcom/reandroid/dex/dexopt/ProfString;
.super Lcom/reandroid/arsc/item/StringBlock;
.source "ProfString.java"


# instance fields
.field private final lengthReference:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/arsc/item/StringBlock;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfString;->lengthReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method protected decodeString([B)Ljava/lang/String;
    .locals 3

    .line 47
    new-instance p0, Ljava/lang/String;

    array-length v0, p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p0
.end method

.method protected encodeString(Ljava/lang/String;)[B
    .locals 0

    .line 51
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfString;->lengthReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/ProfString;->setBytesLength(IZ)V

    .line 37
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/StringBlock;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onStringChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/item/StringBlock;->onStringChanged(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    iget-object p1, p0, Lcom/reandroid/dex/dexopt/ProfString;->lengthReference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfString;->countBytes()I

    move-result p0

    invoke-interface {p1, p0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method
