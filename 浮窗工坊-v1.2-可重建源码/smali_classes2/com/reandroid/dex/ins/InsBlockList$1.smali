.class Lcom/reandroid/dex/ins/InsBlockList$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "InsBlockList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/ins/InsBlockList;->getLabels()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/ins/Ins;",
        "Lcom/reandroid/dex/program/InstructionLabel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/ins/InsBlockList;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/InsBlockList;Ljava/util/Iterator;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsBlockList$1;->this$0:Lcom/reandroid/dex/ins/InsBlockList;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/ins/Ins;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Ins;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    .line 120
    instance-of p0, p1, Lcom/reandroid/dex/program/InstructionLabelSet;

    if-eqz p0, :cond_0

    .line 121
    move-object p0, p1

    check-cast p0, Lcom/reandroid/dex/program/InstructionLabelSet;

    invoke-interface {p0}, Lcom/reandroid/dex/program/InstructionLabelSet;->getLabels()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 123
    :goto_0
    instance-of v0, p1, Lcom/reandroid/dex/program/InstructionLabel;

    if-eqz v0, :cond_2

    .line 124
    check-cast p1, Lcom/reandroid/dex/program/InstructionLabel;

    if-nez p0, :cond_1

    .line 126
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    goto :goto_1

    .line 128
    :cond_1
    invoke-static {p1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    if-nez p0, :cond_3

    .line 132
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    :cond_3
    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 116
    check-cast p1, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsBlockList$1;->iterator(Lcom/reandroid/dex/ins/Ins;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
