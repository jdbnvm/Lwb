.class public Lcom/reandroid/dex/smali/model/SmaliValueEnum;
.super Lcom/reandroid/dex/smali/model/SmaliValueSectionData;
.source "SmaliValueEnum.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 51
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;->getValue()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 42
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getValue()Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 32
    invoke-super {p0}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    return-object p0
.end method

.method public bridge synthetic getValue()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;->getValue()Lcom/reandroid/dex/key/FieldKey;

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

    .line 46
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ENUM:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 56
    invoke-static {p1}, Lcom/reandroid/dex/key/FieldKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method
