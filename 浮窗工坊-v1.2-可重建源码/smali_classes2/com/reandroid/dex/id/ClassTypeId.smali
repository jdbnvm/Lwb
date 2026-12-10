.class public Lcom/reandroid/dex/id/ClassTypeId;
.super Lcom/reandroid/dex/reference/IdItemIndirectReference;
.source "ClassTypeId.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
        "Lcom/reandroid/dex/id/TypeId;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/id/ClassId;I)V
    .locals 2

    .line 31
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/reandroid/dex/reference/IdItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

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

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassTypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->onWriteClass(Lcom/reandroid/dex/key/TypeKey;)V

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassTypeId;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassTypeId;->getBlockItem()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/ClassId;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassTypeId;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/TypeId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public bridge synthetic getBlockItem()Lcom/reandroid/arsc/item/BlockItem;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassTypeId;->getBlockItem()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    return-object p0
.end method

.method public getBlockItem()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 41
    invoke-super {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassTypeId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 36
    invoke-super {p0}, Lcom/reandroid/dex/reference/IdItemIndirectReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 55
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 59
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
