.class public Lcom/reandroid/dex/value/StringValue;
.super Lcom/reandroid/dex/value/SectionIdValue;
.source "StringValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/SectionIdValue<",
        "Lcom/reandroid/dex/id/StringId;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    sget-object v1, Lcom/reandroid/dex/value/DexValueType;->STRING:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/value/SectionIdValue;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method


# virtual methods
.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 67
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->STRING:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/dex/value/StringValue;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 33
    invoke-super {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/value/StringValue;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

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

    .line 63
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->STRING:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/StringValue;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method bridge synthetic updateUsageType(Lcom/reandroid/dex/common/SectionItem;)V
    .locals 0

    .line 25
    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/StringValue;->updateUsageType(Lcom/reandroid/dex/id/StringId;)V

    return-void
.end method

.method bridge synthetic updateUsageType(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0

    .line 25
    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/StringValue;->updateUsageType(Lcom/reandroid/dex/id/StringId;)V

    return-void
.end method

.method updateUsageType(Lcom/reandroid/dex/id/StringId;)V
    .locals 1

    .line 48
    invoke-super {p0, p1}, Lcom/reandroid/dex/value/SectionIdValue;->updateUsageType(Lcom/reandroid/dex/id/IdItem;)V

    if-eqz p1, :cond_0

    .line 49
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    .line 50
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/id/StringId;->containsUsage(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SIGNATURE_TYPE:I

    .line 51
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/id/StringId;->containsUsage(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 53
    const-class v0, Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/StringValue;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationItem;

    if-eqz p0, :cond_0

    .line 54
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 56
    sget p0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SIGNATURE_TYPE:I

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/id/StringId;->addUsageType(I)V

    :cond_0
    return-void
.end method
