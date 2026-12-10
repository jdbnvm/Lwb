.class Lcom/reandroid/dex/resource/R$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/resource/R;->getRDeclareStyleables()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/resource/RStyleableType;",
        "Lcom/reandroid/dex/resource/RDeclareStyleable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/resource/R;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/resource/R;Ljava/util/Iterator;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/reandroid/dex/resource/R$1;->this$0:Lcom/reandroid/dex/resource/R;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/resource/RStyleableType;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/resource/RStyleableType;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/resource/RDeclareStyleable;",
            ">;"
        }
    .end annotation

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/resource/RStyleableType;->getRDeclareStyleables()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 53
    check-cast p1, Lcom/reandroid/dex/resource/RStyleableType;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/R$1;->iterator(Lcom/reandroid/dex/resource/RStyleableType;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
