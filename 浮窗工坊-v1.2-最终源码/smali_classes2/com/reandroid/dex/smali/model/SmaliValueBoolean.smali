.class public Lcom/reandroid/dex/smali/model/SmaliValueBoolean;
.super Lcom/reandroid/dex/smali/model/SmaliValue;
.source "SmaliValueBoolean.java"


# instance fields
.field private value:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->getValue()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 58
    const-string p0, "true"

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void

    .line 60
    :cond_0
    const-string p0, "false"

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->getValue()Z

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->value:Z

    return p0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 53
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->BOOLEAN:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/4 v0, 0x5

    .line 66
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    .line 67
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    const/4 p1, 0x0

    .line 69
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->setValue(Z)V

    return-void

    :cond_0
    const/4 v0, 0x4

    .line 71
    new-array v1, v0, [B

    fill-array-data v1, :array_1

    .line 72
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 73
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    const/4 p1, 0x1

    .line 74
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->setValue(Z)V

    return-void

    .line 76
    :cond_1
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Not boolean value"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    nop

    :array_0
    .array-data 1
        0x66t
        0x61t
        0x6ct
        0x73t
        0x65t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x74t
        0x72t
        0x75t
        0x65t
    .end array-data
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 48
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->setValue(Z)V

    return-void
.end method

.method public setValue(Z)V
    .locals 0

    .line 39
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->value:Z

    return-void
.end method
