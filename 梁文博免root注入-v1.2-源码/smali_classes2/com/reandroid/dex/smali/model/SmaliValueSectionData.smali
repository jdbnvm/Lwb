.class public Lcom/reandroid/dex/smali/model/SmaliValueSectionData;
.super Lcom/reandroid/dex/smali/model/SmaliValue;


# instance fields
.field private value:Lcom/reandroid/dex/key/Key;


# direct methods
.method public constructor <init>()V
    .locals 0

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

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lcom/reandroid/dex/key/Key;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->value:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_0

    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->STRING:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->TYPE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    :cond_1
    instance-of v0, p0, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_2

    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->METHOD:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    :cond_2
    instance-of v0, p0, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_3

    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->FIELD:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    :cond_3
    instance-of p0, p0, Lcom/reandroid/dex/key/MethodHandleKey;

    if-eqz p0, :cond_4

    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->METHOD_HANDLE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_0
    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result v0

    if-ltz v0, :cond_1

    invoke-static {p1}, Lcom/reandroid/dex/key/FieldKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_1
    const/16 v0, 0x28

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result v0

    if-ltz v0, :cond_2

    invoke-static {p1}, Lcom/reandroid/dex/key/MethodKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_2
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->value:Lcom/reandroid/dex/key/Key;

    return-void
.end method
