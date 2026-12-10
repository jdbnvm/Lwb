.class public Lcom/reandroid/dex/key/DalvikSignatureKey;
.super Lcom/reandroid/dex/key/ArrayKey;
.source "DalvikSignatureKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/key/ArrayKey<",
        "Lcom/reandroid/dex/key/ParameterisedTypeKey;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method private static createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 1

    .line 97
    new-instance v0, Lcom/reandroid/dex/key/DalvikSignatureKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method private static ensurePlainString(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliReader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    const/16 v2, 0x7b

    if-ne v1, v2, :cond_1

    .line 141
    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->stringValuesIterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, ""

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 143
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p0

    return-object p0

    .line 138
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object p0
.end method

.method public static varargs of([Lcom/reandroid/dex/key/ParameterisedTypeKey;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 1

    if-eqz p0, :cond_0

    .line 91
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 94
    invoke-static {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 0

    .line 107
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseAnnotationValue(Lcom/reandroid/dex/key/ArrayValueKey;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 1

    if-eqz p0, :cond_0

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->stringValuesIterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, ""

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-static {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->ensurePlainString(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p0

    const/4 v0, 0x0

    .line 115
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    move-result v1

    if-nez v1, :cond_1

    .line 116
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v1

    if-nez v0, :cond_0

    .line 118
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 120
    :cond_0
    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-nez v0, :cond_3

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 124
    new-instance p0, Ljava/io/IOException;

    const-string v0, "EOF: Invalid signature"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 126
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 127
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Whitespace detected"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    .line 129
    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    new-array p0, p0, [Lcom/reandroid/dex/key/Key;

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getMethodProto()Lcom/reandroid/dex/key/ParameterisedProtoKey;
    .locals 4

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 43
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/DalvikSignatureKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    .line 44
    invoke-virtual {v2}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object v2

    .line 45
    invoke-virtual {v2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isMethod()Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProtoParameter(I)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->getMethodProto()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 36
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 52
    new-instance v0, Lcom/reandroid/dex/key/DalvikSignatureKey$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/key/DalvikSignatureKey$1;-><init>(Lcom/reandroid/dex/key/DalvikSignatureKey;Ljava/util/Iterator;)V

    return-object v0
.end method

.method protected bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/DalvikSignatureKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method

.method protected newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 0

    .line 77
    invoke-static {p1}, Lcom/reandroid/dex/key/DalvikSignatureKey;->createKey([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/DalvikSignatureKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/DalvikSignatureKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;
    .locals 0

    .line 72
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/DalvikSignatureKey;

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/DalvikSignatureKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/DalvikSignatureKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/DalvikSignatureKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    .line 85
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/DalvikSignatureKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    invoke-virtual {v4, v0, v2}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->appendString(Ljava/lang/StringBuilder;Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 87
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toStringValues()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 4

    .line 61
    new-instance v0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;

    invoke-direct {v0}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;-><init>()V

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DalvikSignatureKey;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 64
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/DalvikSignatureKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    invoke-virtual {v3, v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flush()V

    .line 67
    invoke-virtual {v0}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->build()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method
