.class public abstract Lcom/reandroid/arsc/item/StringBlock;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "StringBlock.java"

# interfaces
.implements Lcom/reandroid/arsc/item/StringReference;


# static fields
.field public static final UTF8_DECODER:Ljava/nio/charset/CharsetDecoder;


# instance fields
.field private mCache:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 77
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StringBlock;->UTF8_DECODER:Ljava/nio/charset/CharsetDecoder;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 29
    sget-object v0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    iput-object v0, p0, Lcom/reandroid/arsc/item/StringBlock;->mCache:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/item/StringBlock;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 70
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringBlock;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringBlock;->get()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareStrings(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method protected abstract decodeString([B)Ljava/lang/String;
.end method

.method protected abstract encodeString(Ljava/lang/String;)[B
.end method

.method public get()Ljava/lang/String;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/reandroid/arsc/item/StringBlock;->mCache:Ljava/lang/String;

    return-object p0
.end method

.method protected onBytesChanged()V
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringBlock;->decodeString([B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/item/StringBlock;->mCache:Ljava/lang/String;

    return-void
.end method

.method protected onStringChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public set(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 35
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/StringBlock;->set(Ljava/lang/String;Z)V

    return-void
.end method

.method public set(Ljava/lang/String;Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 38
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 39
    :cond_0
    sget-object p1, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    .line 41
    :cond_1
    iget-object v0, p0, Lcom/reandroid/arsc/item/StringBlock;->mCache:Ljava/lang/String;

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringBlock;->countBytes()I

    move-result v1

    if-nez v1, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    .line 45
    :cond_2
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 48
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringBlock;->writeStringBytes(Ljava/lang/String;)V

    if-eqz p2, :cond_3

    .line 50
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/item/StringBlock;->onStringChanged(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringBlock;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected writeStringBytes(Ljava/lang/String;)V
    .locals 1

    .line 54
    iput-object p1, p0, Lcom/reandroid/arsc/item/StringBlock;->mCache:Ljava/lang/String;

    .line 55
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringBlock;->encodeString(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/StringBlock;->setBytesInternal([BZ)V

    return-void
.end method
