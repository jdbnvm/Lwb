.class public final synthetic Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/common/DefIndex;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/common/DefIndex;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/common/DefIndex;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/data/DirectoryMap$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/common/DefIndex;

    check-cast p1, Lcom/reandroid/dex/data/DirectoryEntry;

    invoke-static {p0, p1}, Lcom/reandroid/dex/data/DirectoryMap;->lambda$getEntries$4(Lcom/reandroid/dex/common/DefIndex;Lcom/reandroid/dex/data/DirectoryEntry;)Z

    move-result p0

    return p0
.end method
