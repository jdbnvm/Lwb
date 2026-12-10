.class public final synthetic Lcom/reandroid/dex/key/KeyPair$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/Class;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Class;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/key/KeyPair$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/key/KeyPair$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Class;

    check-cast p1, Lcom/reandroid/dex/key/KeyPair;

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/KeyPair;->lambda$instancesOf$0(Ljava/lang/Class;Lcom/reandroid/dex/key/KeyPair;)Z

    move-result p0

    return p0
.end method
