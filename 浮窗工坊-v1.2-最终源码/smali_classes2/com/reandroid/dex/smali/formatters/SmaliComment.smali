.class public interface abstract Lcom/reandroid/dex/smali/formatters/SmaliComment;
.super Ljava/lang/Object;
.source "SmaliComment.java"


# direct methods
.method public static writeDeclarationComment(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;Ljava/util/Iterator;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliWriter;",
            "Ljava/lang/String;",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/model/DexDeclaration;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    new-instance v0, Lcom/reandroid/dex/smali/formatters/SmaliComment$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/formatters/SmaliComment$$ExternalSyntheticLambda0;-><init>()V

    .line 37
    invoke-static {p2, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p2

    .line 36
    invoke-static {p2}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p2

    .line 39
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 41
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->getWriterSetting()Lcom/reandroid/dex/smali/SmaliWriterSetting;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 45
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->getMaximumCommentLines()I

    move-result v1

    if-ltz v1, :cond_1

    if-ge v1, v0, :cond_1

    if-eqz v1, :cond_0

    sub-int/2addr v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    move v4, v1

    move v1, v0

    move v0, v4

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-ge v2, v0, :cond_2

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 56
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/TypeKey;

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v3}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 63
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " +"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " more"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    :cond_3
    return-void
.end method
