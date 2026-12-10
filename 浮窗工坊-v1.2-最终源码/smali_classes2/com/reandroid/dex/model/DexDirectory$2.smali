.class Lcom/reandroid/dex/model/DexDirectory$2;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexDirectory;->getDexInstructionsCloned()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/model/DexFile;",
        "Lcom/reandroid/dex/model/DexInstruction;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexDirectory;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexDirectory;Ljava/util/Iterator;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/reandroid/dex/model/DexDirectory$2;->this$0:Lcom/reandroid/dex/model/DexDirectory;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/model/DexFile;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexFile;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexInstruction;",
            ">;"
        }
    .end annotation

    .line 207
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getDexInstructionsCloned()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 204
    check-cast p1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexDirectory$2;->iterator(Lcom/reandroid/dex/model/DexFile;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
