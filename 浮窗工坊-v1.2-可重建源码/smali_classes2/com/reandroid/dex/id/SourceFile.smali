.class public Lcom/reandroid/dex/id/SourceFile;
.super Lcom/reandroid/dex/reference/IndirectStringReference;
.source "SourceFile.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# static fields
.field public static final SourceFile:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 97
    const-string v0, "SourceFile"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/id/SourceFile;->SourceFile:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/id/ClassId;I)V
    .locals 1

    .line 32
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SOURCE:I

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/reference/IndirectStringReference;-><init>(Lcom/reandroid/dex/common/SectionItem;II)V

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

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/id/SourceFile;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/StringId;

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/id/SourceFile;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 60
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/StringId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public bridge synthetic checkNonNullItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SourceFile;->checkNonNullItem(Lcom/reandroid/dex/id/StringId;)V

    return-void
.end method

.method public bridge synthetic checkNonNullItem(Lcom/reandroid/dex/id/IdItem;I)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/id/SourceFile;->checkNonNullItem(Lcom/reandroid/dex/id/StringId;I)V

    return-void
.end method

.method public checkNonNullItem(Lcom/reandroid/dex/id/StringId;)V
    .locals 0

    return-void
.end method

.method public checkNonNullItem(Lcom/reandroid/dex/id/StringId;I)V
    .locals 0

    return-void
.end method

.method public bridge synthetic getBlockItem()Lcom/reandroid/arsc/item/BlockItem;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/id/SourceFile;->getBlockItem()Lcom/reandroid/dex/id/ClassId;

    move-result-object p0

    return-object p0
.end method

.method public getBlockItem()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 50
    invoke-super {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getBlockItem()Lcom/reandroid/arsc/item/BlockItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    return-object p0
.end method

.method protected bridge synthetic getItemIndex(Lcom/reandroid/dex/id/IdItem;)I
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SourceFile;->getItemIndex(Lcom/reandroid/dex/id/StringId;)I

    move-result p0

    return p0
.end method

.method protected getItemIndex(Lcom/reandroid/dex/id/StringId;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 68
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getIdx()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/id/SourceFile;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 37
    invoke-super {p0}, Lcom/reandroid/dex/reference/IndirectStringReference;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 90
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method protected bridge synthetic pullItem(I)Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SourceFile;->pullItem(I)Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    return-object p0
.end method

.method protected pullItem(I)Lcom/reandroid/dex/id/StringId;
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 76
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->pullItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 42
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/SourceFile;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void

    .line 44
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/dex/reference/IndirectStringReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 94
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
