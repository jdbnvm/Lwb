.class public final synthetic Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda5;->f$1:Z

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda5;->f$1:Z

    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->lambda$getPackageClasses$3(Ljava/lang/String;ZLcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method
