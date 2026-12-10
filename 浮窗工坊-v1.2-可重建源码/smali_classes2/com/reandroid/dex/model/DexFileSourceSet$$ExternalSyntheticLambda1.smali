.class public final synthetic Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileSourceSet$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    check-cast p1, Lcom/reandroid/archive/InputSource;

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexFileSourceSet;->lambda$addAll$0(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)Z

    move-result p0

    return p0
.end method
