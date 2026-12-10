.class Lcom/reandroid/dex/ins/InsSparseSwitchData$1;
.super Ljava/lang/Object;
.source "InsSparseSwitchData.java"

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/ins/InsSparseSwitchData;->getLabels()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/ins/SparseSwitchEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/ins/InsSparseSwitchData;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/InsSparseSwitchData;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData$1;->this$0:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData$1;->this$0:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 104
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSparseSwitchData$1;->get(I)Lcom/reandroid/dex/ins/SparseSwitchEntry;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 111
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsSparseSwitchData$1;->this$0:Lcom/reandroid/dex/ins/InsSparseSwitchData;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitchData;->size()I

    move-result p0

    return p0
.end method
