.class public Lcom/reandroid/dex/value/EnumValue;
.super Lcom/reandroid/dex/value/SectionIdValue;
.source "EnumValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/SectionIdValue<",
        "Lcom/reandroid/dex/id/FieldId;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 29
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    sget-object v1, Lcom/reandroid/dex/value/DexValueType;->ENUM:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/value/SectionIdValue;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/value/DexValueType;)V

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

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/value/EnumValue;->getKey()Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/EnumKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/EnumKey;
    .locals 0

    .line 34
    invoke-super {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/FieldKey;

    invoke-static {p0}, Lcom/reandroid/dex/key/EnumKey;->create(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/value/EnumValue;->getKey()Lcom/reandroid/dex/key/EnumKey;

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

    .line 39
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ENUM:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/value/EnumValue;->getKey()Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/EnumKey;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
