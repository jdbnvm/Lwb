.class public Lcom/reandroid/dex/value/BooleanValue;
.super Lcom/reandroid/dex/value/DexValueBlock;
.source "BooleanValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "Lcom/reandroid/arsc/base/Block;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->BOOLEAN:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/value/DexValueBlock;-><init>(Lcom/reandroid/dex/value/DexValueType;)V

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
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->get()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 83
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 86
    check-cast p1, Lcom/reandroid/dex/value/BooleanValue;

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->get()Z

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/value/BooleanValue;->get()Z

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 67
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;

    .line 68
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;->getValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/BooleanValue;->set(Z)V

    return-void
.end method

.method public get()Z
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->getValueSize()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 62
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->get()Z

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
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

    .line 42
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->BOOLEAN:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/value/DexValueType;->getType()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->getValueSize()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public set(Z)V
    .locals 0

    .line 38
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/BooleanValue;->setValueSize(I)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 52
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/BooleanValue;->set(Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/value/BooleanValue;->get()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
