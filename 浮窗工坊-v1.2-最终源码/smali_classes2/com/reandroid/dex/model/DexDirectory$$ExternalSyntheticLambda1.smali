.class public final synthetic Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexDirectory;

.field public final synthetic f$1:Lcom/reandroid/dex/key/KeyPair;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexDirectory;Lcom/reandroid/dex/key/KeyPair;ZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexDirectory;

    iput-object p2, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/dex/key/KeyPair;

    iput-boolean p3, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$2:Z

    iput-boolean p4, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$3:Z

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexDirectory;

    iget-object v1, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/dex/key/KeyPair;

    iget-boolean v2, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$2:Z

    iget-boolean p0, p0, Lcom/reandroid/dex/model/DexDirectory$$ExternalSyntheticLambda1;->f$3:Z

    check-cast p1, Lcom/reandroid/dex/id/StringId;

    invoke-virtual {v0, v1, v2, p0, p1}, Lcom/reandroid/dex/model/DexDirectory;->lambda$renameTypes$0$com-reandroid-dex-model-DexDirectory(Lcom/reandroid/dex/key/KeyPair;ZZLcom/reandroid/dex/id/StringId;)Z

    move-result p0

    return p0
.end method
