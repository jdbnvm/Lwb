.class public final synthetic Lcom/reandroid/dex/ins/TryItem$Compact$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/ins/TryItem;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/ins/TryItem$Compact$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/ins/TryItem;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem$Compact$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/ins/TryItem;

    check-cast p1, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-static {p0, p1}, Lcom/reandroid/dex/ins/TryItem$Compact;->lambda$getCatchTypedHandlers$0(Lcom/reandroid/dex/ins/TryItem;Lcom/reandroid/dex/ins/CatchTypedHandler;)Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object p0

    return-object p0
.end method
